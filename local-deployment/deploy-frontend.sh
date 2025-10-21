#!/bin/bash

# YMIR前端部署脚本

set -e

echo "开始部署YMIR前端..."

# 进入前端目录
cd ../ymir/web

# 安装依赖
echo "1. 安装Node.js依赖..."
yarn install

# 创建本地配置文件
echo "2. 创建本地配置..."
cat > public/config/config.js << EOF
window.YMIR_CONFIG = {
  API_URL: 'http://localhost:12001/api/v1',
  SOCKET_URL: 'http://localhost:12001',
  LABEL_TOOL_URL: 'http://localhost:8763',
  TENSORBOARD_URL: 'http://localhost:6006'
};
EOF

# 开发模式启动
echo "3. 启动开发服务器..."
echo "前端将在 http://localhost:8000 启动"
echo "API代理到 http://localhost:12001"

# 创建UmiJS代理配置
cat > .umirc.local.ts << EOF
import config from "./src/config/config"

export default { 
  ...config,
  mfsu: {},
  proxy: {
    '/api': {
      target: 'http://localhost:12001',
      changeOrigin: true,
    },
    '/socket.io': {
      target: 'http://localhost:12001',
      changeOrigin: true,
      ws: true,
    }
  }
}
EOF

echo "前端部署配置完成!"
echo "运行 'yarn dev' 启动开发服务器"
