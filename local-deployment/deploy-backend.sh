#!/bin/bash

# YMIR后端服务部署脚本

set -e

# 读取环境变量
source .env.local

echo "开始部署YMIR后端服务..."

# 1. 安装Python依赖
echo "1. 安装Python依赖..."
cd ../ymir/backend

# 创建虚拟环境
python3 -m venv venv
source venv/bin/activate

# 安装依赖
pip install -r requirements.txt

# 2. 安装命令行工具
echo "2. 安装命令行工具..."
cd ../command
pip install -e .

# 3. 编译Go服务
echo "3. 编译Go服务..."
cd ../backend/src/ymir_hel
go mod tidy
go build -o hel_server main.go

# 4. 数据库初始化
echo "4. 初始化数据库..."
cd ../ymir_app

# 运行数据库迁移
export DATABASE_URI="${DATABASE_URI}"
alembic upgrade head

# 创建初始数据
python app/initial_data.py

echo "后端服务部署完成!"
echo "请确保以下服务正在运行:"
echo "- MySQL (端口: 3306)"
echo "- MongoDB (端口: 27017)" 
echo "- Redis (端口: 6379)"
