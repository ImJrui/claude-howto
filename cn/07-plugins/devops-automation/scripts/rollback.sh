#!/bin/bash
set -e

echo "⏪ Starting rollback..."

ENV=${1:-staging}
echo "📦 Target environment: $ENV"

# Get previous deployment — 获取上一次部署
PREVIOUS=$(kubectl rollout history deployment/app -n $ENV | tail -2 | head -1 | awk '{print $1}')
echo "🔄 Rolling back to revision: $PREVIOUS"

# Execute rollback — 执行回滚
kubectl rollout undo deployment/app -n $ENV

# Wait for rollback — 等待回滚完成
echo "⏳ Waiting for rollback to complete..."
kubectl rollout status deployment/app -n $ENV

# Health check — 健康检查
echo "🏥 Running health checks..."
sleep 5
curl -f http://api.$ENV.example.com/health

echo "✅ Rollback complete!"
