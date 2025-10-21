#!/bin/bash

# YMIR完整本地部署脚本

set -e

echo "🚀 开始YMIR本地部署..."

# 检查系统要求
echo "1. 检查系统要求..."

# 检查Python
if ! command -v python3 &> /dev/null; then
    echo "错误: 需要Python 3.8.10+"
    exit 1
fi

python_version=$(python3 --version | cut -d' ' -f2)
echo "✅ Python版本: $python_version"

# 检查Node.js
if ! command -v node &> /dev/null; then
    echo "错误: 需要Node.js 14.x+"
    exit 1
fi

node_version=$(node --version)
echo "✅ Node.js版本: $node_version"

# 检查Go
if ! command -v go &> /dev/null; then
    echo "错误: 需要Go 1.18+"
    exit 1
fi

go_version=$(go version | cut -d' ' -f3)
echo "✅ Go版本: $go_version"

# 检查数据库
if ! command -v mysql &> /dev/null; then
    echo "警告: MySQL未安装，请手动安装"
fi

if ! command -v mongosh &> /dev/null && ! command -v mongo &> /dev/null; then
    echo "警告: MongoDB未安装，请手动安装"
fi

if ! command -v redis-cli &> /dev/null; then
    echo "警告: Redis未安装，请手动安装"
fi

# 2. 创建工作目录
echo "2. 创建工作目录..."
chmod +x setup-directories.sh
./setup-directories.sh

# 创建PID和日志目录
mkdir -p "${YMIR_PATH}/pids"
mkdir -p "${YMIR_PATH}/logs"

# 3. 部署后端
echo "3. 部署后端服务..."
chmod +x deploy-backend.sh
./deploy-backend.sh

# 4. 部署前端
echo "4. 部署前端..."
chmod +x deploy-frontend.sh
./deploy-frontend.sh

# 5. 设置权限
echo "5. 设置脚本权限..."
chmod +x start-services.sh
chmod +x stop-services.sh

echo ""
echo "🎉 YMIR本地部署完成!"
echo ""
echo "下一步操作:"
echo "1. 确保数据库服务已启动:"
echo "   - MySQL (端口: 3306)"
echo "   - MongoDB (端口: 27017)"
echo "   - Redis (端口: 6379)"
echo ""
echo "2. 启动YMIR服务:"
echo "   ./start-services.sh"
echo ""
echo "3. 访问应用:"
echo "   http://localhost:8000"
echo ""
echo "4. 停止服务:"
echo "   ./stop-services.sh"
echo ""
echo "配置文件: .env.local"
echo "工作目录: ${YMIR_PATH}"
