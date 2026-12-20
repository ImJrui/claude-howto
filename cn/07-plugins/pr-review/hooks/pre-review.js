#!/usr/bin/env node

/**
 * Pre-review hook (UserPromptExpansion) — 审查前钩子，在展开用户提示词时触发
 *
 * Registered in hooks/hooks.json. Runs when the user types — 在 hooks/hooks.json 中注册，用户输入
 * /pr-review:review-pr, /pr-review:check-security or /pr-review:check-tests, — 列出的三条 PR 审查命令之一时，
 * before the command reaches Claude. — 会在命令发给 Claude 前执行。
 *
 * Input:  hook JSON on stdin (uses `cwd` and `command_name`). — 从标准输入读取钩子 JSON，使用工作目录和命令名。
 * Output: exit 2 + stderr blocks the command (not a git repository); — 不在 Git 仓库内时，以退出码 2 和标准错误输出阻止命令。
 *         exit 0 + JSON adds context for Claude (e.g. uncommitted changes). — 退出码 0 配合 JSON，为 Claude 补充未提交变更等上下文。
 * Read-only: runs `git rev-parse`, `git symbolic-ref` and `git status` only. — 只读，仅运行所列三条 Git 查询命令。
 */

const { execFileSync } = require('child_process');

function readStdin() {
  return new Promise((resolve) => {
    let data = '';
    process.stdin.setEncoding('utf8');
    process.stdin.on('data', (chunk) => (data += chunk));
    process.stdin.on('end', () => resolve(data));
  });
}

function git(args, cwd) {
  return execFileSync('git', args, { cwd, encoding: 'utf8', stdio: 'pipe' });
}

function addContext(text) {
  // Exit 0 with JSON: Claude Code adds additionalContext next to the prompt. — 退出码 0 配合 JSON，Claude Code 会在提示词旁加入 additionalContext。
  console.log(JSON.stringify({
    hookSpecificOutput: {
      hookEventName: 'UserPromptExpansion',
      additionalContext: text,
    },
  }));
}

async function main() {
  const input = JSON.parse((await readStdin()) || '{}');
  const cwd = input.cwd || process.cwd();
  const command = input.command_name || 'pr-review';

  try {
    git(['rev-parse', '--git-dir'], cwd);
  } catch {
    // Exit 2 blocks the expansion; stderr is shown to the user. — 退出码 2 会阻止展开，并向用户显示标准错误输出。
    console.error(`/${command} needs a git repository, and ${cwd} is not one.`);
    process.exit(2);
  }

  if (git(['rev-parse', '--is-inside-work-tree'], cwd).trim() !== 'true') {
    // A bare repository, or cwd is inside .git: there is no working tree to inspect. — 裸仓库或位于 .git 内的目录没有可检查的工作树。
    addContext(`${cwd} is a bare repository or a .git directory, so there is no working tree or branch to review.`);
    process.exit(0);
  }

  const notes = [];
  let hasCommits = true;
  try {
    git(['rev-parse', '--verify', '--quiet', 'HEAD'], cwd);
  } catch {
    hasCommits = false; // A new repository with no commits yet. — 新仓库还没有任何提交。
  }
  let branch = '';
  try {
    branch = git(['symbolic-ref', '--short', '--quiet', 'HEAD'], cwd).trim();
  } catch {
    // Detached HEAD: there is no branch name. — HEAD 处于分离状态，没有分支名。
  }
  if (!hasCommits) {
    notes.push(`The repository has no commits yet${branch ? ` (branch ${branch})` : ''}, so there is no history to compare against.`);
  } else if (branch) {
    notes.push(`The current git branch is ${branch}.`);
  } else {
    const commit = git(['rev-parse', '--short', 'HEAD'], cwd).trim();
    notes.push(`HEAD is detached at commit ${commit}, so there is no current branch.`);
  }

  const status = git(['status', '--porcelain'], cwd);
  if (status.trim()) {
    const count = status.trim().split('\n').length;
    notes.push(`The working tree has ${count} uncommitted change(s), which are not part of any PR yet.`);
  }

  addContext(notes.join(' '));
}

main().catch((error) => {
  // Any exit code other than 0 or 2 is a non-blocking error: the command still runs. — 其他退出码均表示不阻止操作的错误，命令仍会执行。
  console.error(`pre-review hook failed: ${error.message}`);
  process.exit(1);
});
