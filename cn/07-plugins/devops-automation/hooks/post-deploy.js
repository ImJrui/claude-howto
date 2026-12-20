#!/usr/bin/env node

/**
 * Post-deployment hook (PostToolUse on Bash) — 部署后钩子，在 Bash 工具执行后触发
 *
 * Registered in hooks/hooks.json. Claude Code runs it after every Bash — 在 hooks/hooks.json 中注册，Claude Code 会在每次 Bash 命令成功后调用。
 * command that succeeded; it acts only on deploy commands (see — 仅对部署命令执行操作，具体见
 * isDeployCommand) and exits 0 for everything else. — isDeployCommand，其他命令均以 0 退出。
 *
 * Configuration (your own environment, optional): — 在自己的环境中按需配置
 *   DEPLOY_DEPLOYMENT  Deployment name: runs `kubectl rollout status` — 部署名称，指定后检查滚动发布状态
 *   DEPLOY_APP_LABEL   pod label selector, e.g. app=myapp: used when — Pod 标签选择器，例如 app=myapp，
 *                      DEPLOY_DEPLOYMENT isn't set, runs `kubectl wait` — 未设置 DEPLOY_DEPLOYMENT 时调用 kubectl wait。
 *   DEPLOY_NAMESPACE   namespace (default: your kubeconfig context) — 命名空间，默认取自 kubeconfig 当前上下文
 *
 * Output: exit 0 + JSON adds a note for Claude next to the tool result; — 退出码 0 配合 JSON，会在工具结果旁为 Claude 添加备注。
 *         exit 2 + stderr tells Claude the check failed — 退出码 2 配合标准错误输出，通知 Claude 检查失败。
 *         (the deploy already ran, so nothing is blocked). — 部署已执行，此时不会拦截任何操作。
 * Read-only: runs `kubectl rollout status` or `kubectl wait` only. — 只读，仅运行所列的状态检查或等待命令。
 * It never changes the cluster. — 不会修改集群。
 */

const { execFileSync } = require('child_process');
const path = require('path');

/**
 * True when the Bash command runs a deploy. Same heuristic as in — 当 Bash 命令执行部署时返回真。判断方法与
 * pre-deploy.js: it skips heredoc bodies and quoted strings, and looks — pre-deploy.js 相同，跳过 heredoc 正文和引号内的字符串，
 * only at the first word of each simple command. — 只检查每个简单命令的第一个词。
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

function addContext(text) {
  console.log(JSON.stringify({
    hookSpecificOutput: { hookEventName: 'PostToolUse', additionalContext: text },
  }));
  process.exit(0);
}

async function main() {
  const input = JSON.parse((await readStdin()) || '{}');
  const command = (input.tool_input && input.tool_input.command) || '';

  if (input.tool_name !== 'Bash' || typeof command !== 'string' || !isDeployCommand(command)) {
    process.exit(0); // Not a deployment: nothing to do. — 并非部署操作，无需处理。
  }

  const { DEPLOY_DEPLOYMENT: deployment, DEPLOY_APP_LABEL: label, DEPLOY_NAMESPACE: namespace } = process.env;
  let args;
  let what;
  if (deployment) {
    // Waits for the new ReplicaSet to finish rolling out. — 等待新 ReplicaSet 完成滚动发布。
    args = ['rollout', 'status', `deployment/${deployment}`, '--timeout=120s'];
    what = `kubectl rollout status deployment/${deployment}`;
  } else if (label) {
    // Fallback: old pods that are still Ready also pass this check. — 备用检查方式，仍处于 Ready 状态的旧 Pod 也能通过。
    args = ['wait', '--for=condition=ready', 'pod', '-l', label, '--timeout=120s'];
    what = `kubectl wait for pods with label ${label}`;
  } else {
    addContext('The post-deploy hook skipped its check because neither DEPLOY_DEPLOYMENT nor DEPLOY_APP_LABEL is set.');
  }
  if (namespace) args.push('-n', namespace);

  try {
    // 150s cap: above kubectl's own 120s timeout, below the 180s hook timeout. — 上限为 150 秒，长于 kubectl 的 120 秒，短于钩子的 180 秒。
    execFileSync('kubectl', args, { cwd: input.cwd || process.cwd(), stdio: 'pipe', timeout: 150000 });
  } catch (error) {
    if (error.code === 'ENOENT') {
      console.error('Post-deploy check skipped: kubectl was not found, so the rollout could not be checked.');
    } else {
      const detail = error.stderr ? error.stderr.toString().trim() : error.message;
      console.error(`Post-deploy check failed (${what}): ${detail}`);
    }
    process.exit(2);
  }

  // Add your smoke tests here, for example a read-only request to your own health endpoint. — 在此添加冒烟测试，例如对自己的健康检查端点发起只读请求。

  if (deployment) {
    addContext(`The post-deploy hook ran ${what}: the rollout finished.`);
  }
  addContext(`The post-deploy hook ran ${what}: those pods were Ready. This does not prove the new version rolled out; set DEPLOY_DEPLOYMENT for a rollout check.`);
}

main().catch((error) => {
  // Any exit code other than 0 or 2 is a non-blocking error. — 除 0 和 2 以外的退出码均表示不阻止操作的错误。
  console.error(`post-deploy hook failed: ${error.message}`);
  process.exit(1);
});
