#!/bin/bash

# YMIR服务停止脚本

set -e

# 读取环境变量
source .env.local

echo "停止YMIR服务..."

# 创建PID目录
mkdir -p "${YMIR_PATH}/pids"

# 停止各个服务
services=("controller" "hel" "viewer" "monitor" "auth" "yapi" "app" "web")

for service in "${services[@]}"; do
    pid_file="${YMIR_PATH}/pids/${service}.pid"
    if [ -f "$pid_file" ]; then
        pid=$(cat "$pid_file")
        if ps -p $pid > /dev/null 2>&1; then
            echo "停止 ${service} 服务 (PID: $pid)..."
            kill $pid
            # 等待进程结束
            sleep 2
            # 如果进程仍在运行，强制杀死
            if ps -p $pid > /dev/null 2>&1; then
                echo "强制停止 ${service} 服务..."
                kill -9 $pid
            fi
        else
            echo "${service} 服务已停止"
        fi
        rm -f "$pid_file"
    else
        echo "${service} PID文件不存在，可能服务未启动"
    fi
done

# 清理可能残留的进程
echo "清理残留进程..."
pkill -f "ymir" || true
pkill -f "hel_server" || true
pkill -f "uvicorn" || true

echo "✅ 所有YMIR服务已停止"
