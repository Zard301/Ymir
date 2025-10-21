#!/bin/bash

# YMIR本地部署目录创建脚本

set -e

# 读取环境变量
source .env.local

echo "创建YMIR工作目录..."

# 创建主工作目录
mkdir -p "${YMIR_PATH}"

# 创建各个子目录
mkdir -p "${YMIR_PATH}/ymir-assets"
mkdir -p "${YMIR_PATH}/ymir-models" 
mkdir -p "${YMIR_PATH}/ymir-data/logs"
mkdir -p "${YMIR_PATH}/ymir-storage"
mkdir -p "${YMIR_PATH}/ymir-sharing"
mkdir -p "${YMIR_PATH}/ymir-tensorboard-logs"
mkdir -p "${YMIR_PATH}/sandbox"

# 创建日志目录
mkdir -p "${YMIR_PATH}/logs"

echo "工作目录创建完成: ${YMIR_PATH}"
echo "目录结构:"
tree "${YMIR_PATH}" || ls -la "${YMIR_PATH}"
