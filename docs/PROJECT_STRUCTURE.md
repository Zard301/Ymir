# YMIR项目结构详解

## 📋 目录

- [项目总览](#项目总览)
- [目录结构](#目录结构)
- [核心模块](#核心模块)
- [配置文件](#配置文件)
- [开发规范](#开发规范)

## 🎯 项目总览

YMIR项目采用模块化设计，主要分为以下几个核心部分：

- **ymir/web**: 前端React应用
- **ymir/backend**: 后端Python服务
- **ymir/command**: 命令行工具
- **ymir/gateway**: API网关配置
- **ymir/updater**: 更新服务

## 📁 目录结构

```
ymir/
├── README.md                    # 项目说明文档
├── LICENSE                      # 开源协议
├── .env                        # 环境变量配置
├── docker-compose.yml          # Docker编排文件
├── docker-compose.*.yml        # 各环境Docker配置
├── ymir.sh                     # 项目启动脚本
│
├── web/                        # 前端应用
│   ├── package.json            # 前端依赖配置
│   ├── .umirc.ts              # UmiJS配置文件
│   ├── src/                    # 源代码目录
│   │   ├── components/         # 公共组件
│   │   ├── pages/             # 页面组件
│   │   ├── services/          # API服务
│   │   ├── models/            # 数据模型
│   │   ├── utils/             # 工具函数
│   │   ├── config/            # 配置文件
│   │   ├── constants/         # 常量定义
│   │   ├── hooks/             # 自定义Hook
│   │   ├── layouts/           # 布局组件
│   │   └── locales/           # 国际化文件
│   ├── public/                # 静态资源
│   ├── mock/                  # Mock数据
│   └── docs/                  # 前端文档
│
├── backend/                    # 后端服务
│   ├── requirements.txt        # Python依赖
│   ├── src/                   # 源代码目录
│   │   ├── common/            # 公共模块
│   │   ├── ymir_app/          # 主应用服务
│   │   │   ├── app/           # FastAPI应用
│   │   │   │   ├── api/       # API路由
│   │   │   │   ├── crud/      # 数据库操作
│   │   │   │   ├── db/        # 数据库配置
│   │   │   │   ├── models/    # 数据模型
│   │   │   │   ├── schemas/   # Pydantic模式
│   │   │   │   ├── utils/     # 工具函数
│   │   │   │   └── main.py    # 应用入口
│   │   │   ├── alembic/       # 数据库迁移
│   │   │   ├── prestart.sh    # 启动前脚本
│   │   │   └── start.sh       # 启动脚本
│   │   ├── ymir_auth/         # 认证服务
│   │   ├── ymir_controller/   # 控制器服务
│   │   ├── ymir_hel/          # Hel服务(Go)
│   │   ├── ymir_monitor/      # 监控服务
│   │   └── yapi/              # 外部API服务
│   └── deploy/                # 部署配置
│       └── supervisor/        # Supervisor配置
│
├── command/                    # 命令行工具
│   ├── setup.py              # 安装配置
│   ├── requirements.txt       # Python依赖
│   ├── mir/                   # MIR核心模块
│   │   ├── commands/          # 命令实现
│   │   ├── tools/             # 工具函数
│   │   ├── protos/            # Protocol Buffers
│   │   └── main.py            # 命令行入口
│   ├── proto/                 # gRPC协议定义
│   ├── tests/                 # 测试用例
│   └── tutorial/              # 使用教程
│
├── gateway/                    # API网关
│   ├── Dockerfile             # Docker构建文件
│   ├── traefik.yml           # Traefik配置
│   └── dynamic-conf.yml      # 动态路由配置
│
├── updater/                   # 更新服务
│   ├── app/                   # 更新应用
│   └── readme.md             # 说明文档
│
└── docs/                      # 项目文档
    ├── ARCHITECTURE.md        # 架构文档
    ├── TECH_STACK_ANALYSIS.md # 技术栈分析
    ├── PROJECT_STRUCTURE.md   # 项目结构
    └── DEPLOYMENT.md          # 部署指南
```

## 🔧 核心模块

### 前端模块 (ymir/web)

#### 页面结构
```
src/pages/
├── index.tsx              # 首页
├── user/                  # 用户管理
│   ├── login/            # 登录页面
│   ├── register/         # 注册页面
│   └── profile/          # 用户资料
├── project/              # 项目管理
│   ├── list/             # 项目列表
│   ├── detail/           # 项目详情
│   └── create/           # 创建项目
├── dataset/              # 数据集管理
│   ├── list/             # 数据集列表
│   ├── detail/           # 数据集详情
│   ├── create/           # 创建数据集
│   └── import/           # 导入数据集
├── model/                # 模型管理
│   ├── list/             # 模型列表
│   ├── detail/           # 模型详情
│   ├── training/         # 模型训练
│   └── inference/        # 模型推理
├── task/                 # 任务管理
│   ├── list/             # 任务列表
│   ├── detail/           # 任务详情
│   └── monitor/          # 任务监控
└── iteration/            # 迭代管理
    ├── list/             # 迭代列表
    └── detail/           # 迭代详情
```

#### 组件结构
```
src/components/
├── common/               # 通用组件
│   ├── Loading/          # 加载组件
│   ├── Empty/            # 空状态组件
│   ├── ErrorBoundary/    # 错误边界
│   └── ConfirmModal/     # 确认对话框
├── chart/                # 图表组件
│   ├── LineChart/        # 折线图
│   ├── BarChart/         # 柱状图
│   └── PieChart/         # 饼图
├── form/                 # 表单组件
│   ├── DatasetForm/      # 数据集表单
│   ├── ModelForm/        # 模型表单
│   └── TaskForm/         # 任务表单
├── table/                # 表格组件
│   ├── DatasetTable/     # 数据集表格
│   ├── ModelTable/       # 模型表格
│   └── TaskTable/        # 任务表格
└── layout/               # 布局组件
    ├── Header/           # 页头
    ├── Sidebar/          # 侧边栏
    └── Footer/           # 页脚
```

### 后端模块 (ymir/backend)

#### 主应用服务 (ymir_app)
```
ymir_app/
├── app/
│   ├── api/              # API路由层
│   │   └── api_v1/
│   │       ├── api.py    # 路由汇总
│   │       └── endpoints/
│   │           ├── users.py      # 用户API
│   │           ├── projects.py   # 项目API
│   │           ├── datasets.py   # 数据集API
│   │           ├── models.py     # 模型API
│   │           ├── tasks.py      # 任务API
│   │           └── assets.py     # 资产API
│   ├── crud/             # 数据访问层
│   │   ├── base.py       # 基础CRUD
│   │   ├── user.py       # 用户CRUD
│   │   ├── project.py    # 项目CRUD
│   │   ├── dataset.py    # 数据集CRUD
│   │   ├── model.py      # 模型CRUD
│   │   └── task.py       # 任务CRUD
│   ├── models/           # 数据模型层
│   │   ├── base.py       # 基础模型
│   │   ├── user.py       # 用户模型
│   │   ├── project.py    # 项目模型
│   │   ├── dataset.py    # 数据集模型
│   │   ├── model.py      # 模型模型
│   │   └── task.py       # 任务模型
│   ├── schemas/          # 数据验证层
│   │   ├── user.py       # 用户Schema
│   │   ├── project.py    # 项目Schema
│   │   ├── dataset.py    # 数据集Schema
│   │   ├── model.py      # 模型Schema
│   │   └── task.py       # 任务Schema
│   ├── utils/            # 工具函数
│   │   ├── security.py   # 安全工具
│   │   ├── deps.py       # 依赖注入
│   │   ├── email.py      # 邮件工具
│   │   └── ymir_controller.py # 控制器客户端
│   ├── db/               # 数据库配置
│   │   ├── base.py       # 基础配置
│   │   ├── session.py    # 会话管理
│   │   └── init_db.py    # 数据库初始化
│   ├── config.py         # 应用配置
│   └── main.py           # 应用入口
└── alembic/              # 数据库迁移
    ├── versions/         # 迁移版本
    ├── env.py           # 迁移环境
    └── alembic.ini      # 迁移配置
```

#### 控制器服务 (ymir_controller)
```
ymir_controller/
├── controller/
│   ├── server.py         # gRPC服务器
│   ├── invoker_mapping.py # 调用映射
│   ├── utils/            # 工具函数
│   │   ├── errors.py     # 错误处理
│   │   ├── metrics.py    # 指标收集
│   │   └── utils.py      # 通用工具
│   ├── invoker/          # 任务调用器
│   │   ├── task_training.py  # 训练任务
│   │   ├── task_mining.py    # 挖掘任务
│   │   ├── task_inference.py # 推理任务
│   │   └── task_import.py    # 导入任务
│   └── config/           # 配置文件
│       ├── common_task.py    # 通用任务配置
│       └── server_config.yaml # 服务器配置
└── tests/                # 测试用例
```

#### Hel服务 (ymir_hel - Go语言)
```
ymir_hel/
├── main.go               # 主入口
├── go.mod               # Go模块定义
├── configs/             # 配置管理
│   ├── config.go        # 配置结构
│   └── config.yml       # 配置文件
├── hel/                 # Hel服务
│   ├── server.go        # gRPC服务器
│   ├── client.go        # gRPC客户端
│   ├── ops/             # 操作实现
│   ├── tasks/           # 任务处理
│   └── worker/          # 工作进程
├── viewer/              # 查看器服务
│   ├── server/          # HTTP服务器
│   ├── handler/         # 请求处理
│   ├── client/          # 客户端
│   └── docs/            # API文档
├── common/              # 公共模块
│   ├── constants/       # 常量定义
│   ├── db/              # 数据库操作
│   ├── loader/          # 数据加载
│   └── tools/           # 工具函数
└── protos/              # Protocol Buffers
    ├── backend.pb.go    # 后端协议
    └── mir_command.pb.go # MIR命令协议
```

### 命令行工具 (ymir/command)

```
command/
├── setup.py             # 安装配置
├── mir/                 # MIR核心
│   ├── __main__.py      # 命令行入口
│   ├── main.py          # 主函数
│   ├── cli.py           # CLI解析
│   ├── version.py       # 版本信息
│   ├── commands/        # 命令实现
│   │   ├── __init__.py
│   │   ├── checkout.py  # 检出命令
│   │   ├── commit.py    # 提交命令
│   │   ├── merge.py     # 合并命令
│   │   ├── filter.py    # 过滤命令
│   │   ├── import.py    # 导入命令
│   │   ├── export.py    # 导出命令
│   │   ├── train.py     # 训练命令
│   │   ├── mining.py    # 挖掘命令
│   │   └── infer.py     # 推理命令
│   ├── tools/           # 工具模块
│   │   ├── mir_storage.py   # 存储工具
│   │   ├── mir_repo.py      # 仓库工具
│   │   ├── class_ids.py     # 类别ID工具
│   │   └── annotations.py   # 标注工具
│   ├── protos/          # 协议文件
│   │   └── mir_command_pb2.py
│   └── scm/             # 版本控制
│       ├── cmd.py       # 命令基类
│       └── mir_repo_utils.py # 仓库工具
├── proto/               # 协议定义
│   └── mir_command.proto
├── tests/               # 测试用例
│   ├── unit/            # 单元测试
│   └── assets/          # 测试资源
└── tutorial/            # 使用教程
    ├── demo-main.sh     # 主要演示
    └── demo-cycle.sh    # 循环演示
```

## ⚙️ 配置文件

### 环境配置 (.env)
```bash
# 路径配置
YMIR_PATH=${PWD}/ymir-workplace
BACKEND_SANDBOX_ROOT=${YMIR_PATH}/sandbox

# 端口配置
NGINX_PORT=12001
LABEL_TOOL_HOST_PORT=8763

# 数据库配置
MYSQL_ROOT_PASSWORD=ymir_db_passwd
MYSQL_DATABASE=ymir
MYSQL_INITIAL_USER=mysql_initial_user
MYSQL_INITIAL_PASSWORD=mysql_initial_passwd

# API配置
APP_SECRET_KEY=replace_with_your_secret_key
FIRST_ADMIN=admin@example.com
FIRST_ADMIN_PASSWORD=12345678
```

### Docker编排 (docker-compose.yml)
- 主服务编排配置
- 网络和存储卷定义
- 环境变量传递
- 服务依赖关系

### 前端配置 (.umirc.ts)
- UmiJS框架配置
- 路由配置
- 构建配置
- 插件配置

### 后端配置 (config.py)
- FastAPI应用配置
- 数据库连接配置
- Redis配置
- 安全配置

## 📝 开发规范

### 代码组织原则

1. **模块化**: 按功能模块组织代码
2. **分层架构**: 清晰的分层结构
3. **单一职责**: 每个模块职责单一
4. **依赖注入**: 使用依赖注入管理依赖
5. **配置外置**: 配置与代码分离

### 命名规范

- **文件命名**: 使用小写字母和下划线
- **类命名**: 使用PascalCase
- **函数命名**: 使用snake_case
- **常量命名**: 使用UPPER_CASE
- **变量命名**: 使用snake_case

### 目录组织规范

- **按功能分组**: 相关功能放在同一目录
- **公共模块**: 提取公共代码到common目录
- **测试代码**: 测试代码与源码分离
- **配置文件**: 集中管理配置文件
- **文档资料**: 统一放在docs目录

这个项目结构文档详细说明了YMIR项目的组织方式和开发规范，为开发者提供了清晰的项目导航。
