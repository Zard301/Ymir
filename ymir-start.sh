#!/bin/bash

# YMIR启动脚本 - 解决Docker Compose v2兼容性问题
# 这个脚本会自动设置环境，使得ymir.sh能够正确识别Docker Compose版本

# 将当前目录添加到PATH，这样docker-compose包装脚本就能被找到
export PATH="$(pwd):$PATH"

# 检查docker-compose包装脚本是否存在
if [ ! -f "./docker-compose" ]; then
    echo "创建docker-compose包装脚本..."
    cat > docker-compose << 'EOF'
#!/bin/bash
# Wrapper script to make docker-compose v1 commands work with docker compose v2

# Handle version commands specifically to match old format
if [[ "$1" == "version" ]] || [[ "$1" == "--version" ]]; then
    if [[ "$2" == "--short" ]]; then
        # Extract just the version number for --short
        docker compose version --short 2>/dev/null | sed 's/^v//'
    else
        # For regular version command, show in old format
        VERSION=$(docker compose version --short 2>/dev/null | sed 's/^v//')
        echo "docker-compose version $VERSION, build unknown"
        echo "docker-py version: unknown"
        echo "CPython version: unknown"
        echo "OpenSSL version: unknown"
    fi
else
    # For all other commands, pass through to docker compose
    exec docker compose "$@"
fi
EOF
    chmod +x docker-compose
    echo "docker-compose包装脚本已创建"
fi

# 验证docker-compose现在可以工作
echo "验证Docker Compose版本..."
if docker-compose version --short > /dev/null 2>&1; then
    echo "✓ Docker Compose包装脚本工作正常，版本: $(docker-compose version --short)"
else
    echo "✗ Docker Compose包装脚本有问题"
    exit 1
fi

# 现在运行ymir.sh
echo "启动YMIR..."
bash ymir.sh "$@"
