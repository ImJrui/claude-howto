#!/usr/bin/env node

/**
 * Pre-deployment hook (PreToolUse on Bash) — 部署前钩子，在 Bash 工具执行前触发
 *
 * Registered in hooks/hooks.json. Claude Code runs it before every Bash — 在 hooks/hooks.json 中注册，每次执行 Bash 命令前调用。
 * command; it acts only on deploy commands (see isDeployCommand) and — 只处理部署命令，详见 isDeployCommand，
 * exits 0 for everything else. — 其他命令一律以 0 退出。
 *
 * Input:  hook JSON on stdin (uses `tool_input.command` and `cwd`). — 通过标准输入读取钩子 JSON，使用命令和工作目录字段。
 * Output: exit 2 + stderr blocks the Bash call, and Claude sees the reason; — 退出码 2 配合标准错误输出可阻止 Bash 调用，Claude 能看到原因。
 *         exit 0 lets the normal permission flow continue. — 退出码 0 允许继续正常的权限审批流程。
 * Read-only: runs `kubectl version --client` and `kubectl cluster-info` — 只读，仅运行客户端版本和集群信息查询，
 * against the cluster in your own kubeconfig. It never changes the cluster. — 目标由本地 kubeconfig 指定，不会修改集群。
 */

const { execFileSync } = require('child_process');
const path = require('path');

/**
 * True when the Bash command runs a deploy: deploy.sh / rollback.sh, — 当 Bash 命令执行部署或回滚时返回真，包括所列脚本、
 * kubectl apply | set image | rollout restart | rollout undo, — kubectl 的部署、镜像设置、重启和回滚操作，
 * or helm install | upgrade | rollback. — 以及 Helm 的安装、升级或回滚操作。
 *
 * A simple heuristic, not a shell parser. It drops heredoc bodies and quoted — 使用简单的启发式判断，不解析完整的 Shell 语法。先去除 heredoc 正文和引号内的字符串，
 * strings, splits on newlines, &&, ||, ;, |, &, ( and ), and looks only at — 再按换行和所列运算符分段，
 * the first word of each piece, so `echo "kubectl apply"`, `cat deploy.sh` — 仅检查每段的首个词，因此示例中的输出、读取文件
 * and `git commit -m "helm upgrade"` don't count. Global flags before the — 和 Git 提交操作不会被误判为部署。
 * verb (`kubectl -n prod apply`) do count. — 可以识别子命令前的全局选项。
 */
// Words skipped before the program name: simple wrappers, then shell — 识别程序名前先跳过简单包装命令，
// keywords and grouping tokens (`for …; do kubectl apply …`, `{ …; }`, `! …`). — 以及 Shell 关键字和分组符号。
const SKIP_WORDS = ['sudo', 'env', 'time', 'nohup', 'exec', 'command',
  'if', 'then', 'else', 'elif', 'do', 'while', 'until', '{', '!'];

function isDeployCommand(command) {
  const text = command
    .replace(/(<<-?\s*['"]?(\w+)['"]?[^\n]*)\n[\s\S]*?(?:\n\s*\2\s*(?=\n|$)|$)/g, '$1\n') // heredoc bodies (keep the opening line) — 跳过 heredoc 正文，保留起始行
    .replace(/'[^']*'|"(?:\\.|[^"\\])*"/g, "''"); // quoted strings — 引号内的字符串

  return text.split(/&&|\|\||[\n;|&()`]/).some((piece) => {
    const words = piece.trim().split(/\s+/).filter(Boolean);
    while (words.length && (/^\w+=/.test(words[0]) || SKIP_WORDS.includes(words[0]))) {
      words.shift(); // VAR=value prefixes, simple wrappers and shell keywords — 变量赋值前缀、简单包装命令和 Shell 关键字
    }
    if (!words.length) return false;

    const program = path.basename(words[0]);
    if (/^(deploy|rollback)\.sh$/.test(program)) return true;
    if (['bash', 'sh', 'zsh'].includes(program)) {
      const script = words.slice(1).find((w) => !w.startsWith('-'));
      return Boolean(script) && /^(deploy|rollback)\.sh$/.test(path.basename(script));
    }

    const verbs = { kubectl: ['apply', 'set', 'rollout'], helm: ['install', 'upgrade', 'rollback'] }[program];
    if (!verbs) return false;
    let i = 1;
    while (i < words.length && words[i].startsWith('-')) {
      // Skip global flags; `-n prod` style flags also skip their value. — 跳过全局选项。带值的选项还要跳过对应参数。
      const takesValue = !words[i].includes('=') && i + 1 < words.length
        && !words[i + 1].startsWith('-') && !verbs.includes(words[i + 1]);
      i += takesValue ? 2 : 1;
    }
    const [verb, sub] = [words[i], words[i + 1]];
    if (program === 'helm') return verbs.includes(verb);
    return verb === 'apply' || (verb === 'set' && sub === 'image')
      || (verb === 'rollout' && ['restart', 'undo'].includes(sub));
  });
}

function readStdin() {
  return new Promise((resolve) => {
    let data = '';
    process.stdin.setEncoding('utf8');
    process.stdin.on('data', (chunk) => (data += chunk));
    process.stdin.on('end', () => resolve(data));
  });
}

function block(reason) {
  // Exit 2 on PreToolUse blocks the tool call; stderr is the reason Claude sees. — PreToolUse 退出码为 2 时阻止工具调用，并将标准错误输出作为原因传给 Claude。
  console.error(reason);
  process.exit(2);
}

async function main() {
  const input = JSON.parse((await readStdin()) || '{}');
  const command = (input.tool_input && input.tool_input.command) || '';

  if (input.tool_name !== 'Bash' || typeof command !== 'string' || !isDeployCommand(command)) {
    process.exit(0); // Not a deployment: nothing to check. — 并非部署操作，无需检查。
  }

  const opts = { cwd: input.cwd || process.cwd(), stdio: 'pipe', timeout: 20000 };

  try {
    execFileSync('kubectl', ['version', '--client'], opts);
  } catch {
    block('Deployment blocked by pre-deploy hook: kubectl was not found. Install the Kubernetes CLI first.');
  }

  try {
    execFileSync('kubectl', ['cluster-info', '--request-timeout=10s'], opts);
  } catch {
    block('Deployment blocked by pre-deploy hook: kubectl cannot reach a cluster. Check your kubeconfig context.');
  }

  process.exit(0); // Checks passed: the deploy command goes ahead. — 检查通过，继续执行部署命令。
}

main().catch((error) => {
  // Any exit code other than 0 or 2 is a non-blocking error: the command still runs. — 其他退出码均表示不阻止操作的错误，命令仍会执行。
  console.error(`pre-deploy hook failed: ${error.message}`);
  process.exit(1);
});
