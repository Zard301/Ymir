#!/bin/bash

# YMIR服务启动脚本

set -e

# 读取环境变量
source .env.local

echo "启动YMIR服务..."

# 检查数据库服务
echo "1. 检查数据库服务状态..."
if ! mysqladmin ping -h localhost --silent; then
    echo "错误: MySQL服务未启动，请先启动MySQL"
    exit 1
fi

if ! redis-cli ping > /dev/null 2>&1; then
    echo "错误: Redis服务未启动，请先启动Redis"
    exit 1
fi

if ! mongosh --eval "db.runCommand('ping')" > /dev/null 2>&1; then
    echo "错误: MongoDB服务未启动，请先启动MongoDB"
    exit 1
fi

echo "数据库服务检查通过!"

# 启动后端服务
echo "2. 启动后端服务..."

# 激活Python虚拟环境
cd ../ymir/backend
source venv/bin/activate

# 启动各个服务 (在后台运行)
echo "启动Controller服务..."
cd src/ymir_controller
python controller/server.py -f controller/server_local_config.yaml > "${YMIR_PATH}/logs/controller.log" 2>&1 &
CONTROLLER_PID=$!

echo "启动Hel服务..."
cd ../ymir_hel
./hel_server hel > "${YMIR_PATH}/logs/hel.log" 2>&1 &
HEL_PID=$!

echo "启动Viewer服务..."
./hel_server viewer > "${YMIR_PATH}/logs/viewer.log" 2>&1 &
VIEWER_PID=$!

echo "启动Monitor服务..."
cd ../ymir_monitor
gunicorn -w 1 -b 0.0.0.0:9098 -k uvicorn.workers.UvicornWorker monitor.main:app > "${YMIR_PATH}/logs/monitor.log" 2>&1 &
MONITOR_PID=$!

echo "启动Auth服务..."
cd ../ymir_auth
gunicorn -w 1 -b 0.0.0.0:9099 -k uvicorn.workers.UvicornWorker auth.main:app > "${YMIR_PATH}/logs/auth.log" 2>&1 &
AUTH_PID=$!

echo "启动YAPI服务..."
cd ../yapi
gunicorn -w 1 -b 0.0.0.0:8080 -k uvicorn.workers.UvicornWorker yapi.main:app > "${YMIR_PATH}/logs/yapi.log" 2>&1 &
YAPI_PID=$!

echo "启动主应用服务..."
cd ../ymir_app
gunicorn -w 1 -b 0.0.0.0:80 -k uvicorn.workers.UvicornWorker app.main:app > "${YMIR_PATH}/logs/app.log" 2>&1 &
APP_PID=$!

# 保存PID到文件
echo $CONTROLLER_PID > "${YMIR_PATH}/pids/controller.pid"
echo $HEL_PID > "${YMIR_PATH}/pids/hel.pid"
echo $VIEWER_PID > "${YMIR_PATH}/pids/viewer.pid"
echo $MONITOR_PID > "${YMIR_PATH}/pids/monitor.pid"
echo $AUTH_PID > "${YMIR_PATH}/pids/auth.pid"
echo $YAPI_PID > "${YMIR_PATH}/pids/yapi.pid"
echo $APP_PID > "${YMIR_PATH}/pids/app.pid"

echo "3. 启动前端服务..."
cd ../../web
yarn dev > "${YMIR_PATH}/logs/web.log" 2>&1 &
WEB_PID=$!
echo $WEB_PID > "${YMIR_PATH}/pids/web.pid"

echo ""
echo "🎉 YMIR服务启动完成!"
echo ""
echo "服务访问地址:"
echo "- 前端应用: http://localhost:8000"
echo "- API文档: http://localhost:80/docs"
echo "- 认证服务: http://localhost:9099"
echo "- 监控服务: http://localhost:9098"
echo ""
echo "日志文件位置: ${YMIR_PATH}/logs/"
echo "PID文件位置: ${YMIR_PATH}/pids/"
echo ""
echo "使用 './stop-services.sh' 停止所有服务"
