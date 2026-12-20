#!/bin/bash
set -e

echo "🚀 Starting deployment..."

# Load environment — 加载环境
ENV=${1:-staging}
echo "📦 Target environment: $ENV"

# Pre-deployment checks — 部署前检查
echo "✓ Running pre-deployment checks..."
npm run lint
npm test

# Build — 构建
echo "🔨 Building application..."
npm run build

# Deploy — 部署
echo "🚢 Deploying to $ENV..."
kubectl apply -f k8s/$ENV/

# Health check — 健康检查
echo "🏥 Running health checks..."
sleep 10
curl -f http://api.$ENV.example.com/health

echo "✅ Deployment complete!"
