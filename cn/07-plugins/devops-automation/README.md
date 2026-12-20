<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../../resources/logos/claude-howto-logo.svg">
</picture>

# DevOps 自动化插件

实现完整的 DevOps 自动化，用于部署、监控和事件响应。

## 功能

✅ 自动化部署
✅ 回退流程
✅ 系统健康监控
✅ 事件响应工作流程
✅ Kubernetes 集成

## 安装

```bash
claude --plugin-dir ./07-plugins/devops-automation
```

在加载插件之前先检查它：

```bash
claude plugin validate ./07-plugins/devops-automation
```

## 包含的内容

### 斜杠命令

插件命令以插件 `name` 为前缀，从 `plugin.json` 开始编号：

- `/devops-automation:deploy` - 部署到生产或测试环境
- `/devops-automation:rollback` - 回退到之前的版本
- `/devops-automation:status` - 检查系统状态
- `/devops-automation:incident` - 处理生产事故

### 子代理
- `deployment-specialist` - 部署操作
- `incident-commander` - 事件协调
- `alert-analyzer` - 系统健康分析

### 脚本
- `deploy.sh` - 部署自动化
- `rollback.sh` - 回滚自动化
- `health-check.sh` - 健康检查工具

### 钩子

`hooks/hooks.json` 在 Bash 工具调用中同时注册这两种脚本。它们仅对部署命令（`deploy.sh`、`rollback.sh`、`kubectl apply`、`kubectl set image`、`kubectl rollout restart|undo`、`helm install|upgrade|rollback`）生效，对于其他命令则返回 0：

- `pre-deploy.js` (`PreToolUse`)：当 `kubectl` 缺失或无法形成簇时，会阻塞该命令（退出码为 2），而 Claude 则能解释原因
- `post-deploy.js`（`PostToolUse`）：检查部署是否成功，如果失败则告知 Claude。当 `DEPLOY_DEPLOYMENT` 被设置为真时，它会运行 `kubectl rollout status`（持续最多 120 秒），等待新 Pod 的就绪状态。否则，当 `DEPLOY_APP_LABEL` 被设置为真时，它会转而使用 `kubectl wait` 来判断具有该标签的 Pod 是否就绪；仍然处于就绪状态的旧 Pod 也会通过此检查。当没有设置任何选项时，则跳过此检查。它向 Claude 提供的说明中会指出进行了哪种检查

两个钩子仅读取簇状态（`kubectl version`、`cluster-info`、`rollout status`、`wait`）。

命令如何被识别：脚本会去掉 heredoc 内容以及被引号的字符串，将命令按换行符分割为 `&&`、`||`、`;`、`|` 和 `&` 几个部分，然后查看每个部分的第一个单词（在 `VAR=value` 之后，还有像 `sudo` 或 `env` 这样的包装符，以及像 `do`、`then` 或 `!` 这样的 shell 关键字）。动词之前的全局标志数量，因此 `kubectl -n prod apply` 和 `helm -n prod upgrade` 是已部署的，而 `echo "kubectl apply"`、`cat scripts/deploy.sh` 和 `git commit -m "helm upgrade notes"` 则未部署。这种检测采用启发式规则，无法完整解析 shell 语法。它可能漏掉以下部署操作：隐藏在引号内（`bash -c "kubectl apply …"`），位于其他包装命令（`ssh`、`xargs`、`make deploy`）或其选项（`sudo -E`、`env -i`）之后，通过 `source` 或 `.` 运行，以带引号的脚本路径启动（`"./scripts/deploy.sh"`），位于未配对的引号或 `<<<` here-string 之后，或在其他脚本内执行。它也可以对像 `kubectl -n apply get pods` 这样的异常标志值进行触发。不要将其作为安全边界来依赖。

如果在执行部署命令时按下 `Ctrl+Enter`，从而结束该回合，那么部署后的钩子仍然会在命令执行完成后继续运行。不过，无论 `timeout` 的值是多少，Claude Code 会在 10 秒后终止该钩子的运行，因此检查可能无法完成。

## 用法

### 部署到预发布环境
```text
/devops-automation:deploy staging
```

### 部署到生产环境
```text
/devops-automation:deploy production
```

### 回退
```text
/devops-automation:rollback production
```

### 检查状态
```text
/devops-automation:status
```

### 处理事件
```text
/devops-automation:incident
```

## 要求

- Claude Code 2.1+
- Node.js （运行钩子脚本）
- Kubernetes CLI（kubectl）
- 集群访问已配置

## 配置

钩子和脚本使用你正常的 `kubectl` 配置（`~/.kube/config`，如果你设置的话则使用 `KUBECONFIG`）。

可选，用于部署后的检查（设置 `DEPLOY_DEPLOYMENT`，或对于准备就绪的 Pod 使用 `DEPLOY_APP_LABEL` 作为备用方案）：
```bash
export DEPLOY_DEPLOYMENT="myapp"
export DEPLOY_APP_LABEL="app=myapp"
export DEPLOY_NAMESPACE="staging"
```

## 工作流示例

```text
User: /devops-automation:deploy production

Claude:
1. Delegates to deployment-specialist subagent
2. Runs deploy.sh script; the pre-deploy hook first checks kubectl and the cluster connection
3. post-deploy hook waits for pods to be ready
4. Provides deployment summary

Result:
✅ Deployment complete
📦 Version: v2.1.0
🚀 Pods: 3/3 ready
⏱️  Time: 2m 34s
```

---

**最后更新**：2026 年 10 月 18 日
**Claude Code 版本**：2.1.302
**参考来源**：
- https://code.claude.com/docs/en/plugins
- https://github.com/anthropics/claude-code/releases/tag/v2.1.131
- https://github.com/anthropics/claude-code/releases/tag/v2.1.138
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/plugins/cli-reference
- https://code.claude.com/docs/en/plugins/install
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
