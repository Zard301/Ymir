# YMIR项目架构与技术栈分析

## 📋 目录

- [项目概述](#项目概述)
- [整体架构](#整体架构)
- [技术栈详解](#技术栈详解)
- [服务组件](#服务组件)
- [数据流架构](#数据流架构)
- [部署架构](#部署架构)

## 🎯 项目概述

YMIR (You only Mine once, You only Iterate once, You only Repeat once) 是一个基于微服务架构的AI数据管理平台，专注于计算机视觉模型的训练、部署和管理。该平台采用现代化的前后端分离设计，支持数据版本控制、模型生命周期管理、自动化标注等功能。

### 核心特性
- 🔄 数据版本控制与管理
- 🤖 AI模型训练与部署
- 🏷️ 自动化数据标注
- 📊 可视化数据分析
- 🔧 模型性能监控
- 🚀 微服务架构设计

## 🏗️ 整体架构

YMIR采用分层微服务架构，主要分为以下几层：

```
┌─────────────────────────────────────────────────────────────┐
│                        前端层 (Frontend)                      │
│                   React + UmiJS + Ant Design                │
└─────────────────────────────────────────────────────────────┘
                                │
┌─────────────────────────────────────────────────────────────┐
│                        网关层 (Gateway)                      │
│                      Traefik API Gateway                    │
└─────────────────────────────────────────────────────────────┘
                                │
┌─────────────────────────────────────────────────────────────┐
│                      应用服务层 (Application)                 │
│        ymir-app │ ymir-auth │ yapi │ ymir-monitor           │
│                      FastAPI Services                       │
└─────────────────────────────────────────────────────────────┘
                                │
┌─────────────────────────────────────────────────────────────┐
│                    业务逻辑层 (Business Logic)                │
│           ymir-controller │ ymir-hel │ ymir-viewer           │
│                    gRPC + Go Services                       │
└─────────────────────────────────────────────────────────────┘
                                │
┌─────────────────────────────────────────────────────────────┐
│                       数据层 (Data Layer)                    │
│              MySQL │ MongoDB │ Redis │ File Storage         │
└─────────────────────────────────────────────────────────────┘
```

### 架构设计原则

1. **微服务架构**: 每个服务职责单一，独立部署
2. **前后端分离**: 前端SPA应用，后端RESTful API
3. **异步处理**: 使用消息队列处理长时间任务
4. **数据分离**: 不同类型数据使用不同存储方案
5. **可扩展性**: 支持水平扩展和负载均衡

## 🛠️ 技术栈详解

### 前端技术栈

| 技术 | 版本 | 用途 | 说明 |
|------|------|------|------|
| React | 17.x | 前端框架 | 组件化UI开发 |
| UmiJS | 3.5.20 | 应用框架 | 企业级React应用框架 |
| Ant Design | 4.20.0 | UI组件库 | 企业级UI设计语言 |
| TypeScript | 4.x | 类型系统 | 静态类型检查 |
| Redux Saga | - | 状态管理 | 异步状态管理 |
| ECharts | 5.2.2 | 数据可视化 | 图表展示 |
| Socket.IO | 4.4.1 | 实时通信 | WebSocket连接 |
| Axios | - | HTTP客户端 | API请求 |

### 后端技术栈

#### Python服务栈

| 技术 | 版本 | 用途 | 说明 |
|------|------|------|------|
| FastAPI | 0.65.2 | Web框架 | 高性能异步API框架 |
| SQLAlchemy | 1.4.20 | ORM | 数据库对象关系映射 |
| Alembic | 1.6.5 | 数据库迁移 | 版本化数据库迁移 |
| Uvicorn | 0.20.0 | ASGI服务器 | 异步Web服务器 |
| Gunicorn | 20.1.0 | WSGI服务器 | 进程管理器 |
| gRPC | 1.39.0 | RPC框架 | 微服务间通信 |
| Redis | 4.3.4 | 缓存/队列 | 内存数据库 |
| Pydantic | - | 数据验证 | 数据模型验证 |
| Celery | - | 任务队列 | 异步任务处理 |

#### Go服务栈

| 技术 | 版本 | 用途 | 说明 |
|------|------|------|------|
| Gin | 1.8.1 | Web框架 | 高性能HTTP框架 |
| gRPC | 1.50.1 | RPC框架 | 微服务通信 |
| MongoDB Driver | 1.10.1 | 数据库驱动 | MongoDB连接 |
| Machinery | 1.10.6 | 任务队列 | 分布式任务队列 |
| Viper | 1.12.0 | 配置管理 | 配置文件解析 |
| Swagger | - | API文档 | 自动生成API文档 |

### 数据库技术栈

| 数据库 | 版本 | 用途 | 说明 |
|--------|------|------|------|
| MySQL | 8.0+ | 关系数据库 | 用户、项目、任务等结构化数据 |
| MongoDB | 4.4+ | 文档数据库 | 资产元数据、指标数据 |
| Redis | 6.0+ | 内存数据库 | 缓存、会话、消息队列 |

### 基础设施技术栈

| 技术 | 用途 | 说明 |
|------|------|------|
| Docker | 容器化 | 应用打包和部署 |
| Docker Compose | 容器编排 | 多容器应用管理 |
| Traefik | API网关 | 反向代理和负载均衡 |
| Nginx | Web服务器 | 静态文件服务 |
| Supervisor | 进程管理 | 服务进程监控 |
| Prometheus | 监控 | 指标收集和监控 |
| Grafana | 可视化 | 监控数据可视化 |

## 🔧 服务组件

### 前端服务 (ymir-web)

**技术栈**: React + UmiJS + Ant Design  
**端口**: 8000 (开发) / 80 (生产)  
**职责**:
- 用户界面展示
- 用户交互处理
- 数据可视化
- 实时状态更新

**核心模块**:
- 项目管理
- 数据集管理
- 模型管理
- 任务监控
- 用户权限

### API网关 (gateway)

**技术栈**: Traefik  
**端口**: 80  
**职责**:
- 请求路由
- 负载均衡
- SSL终止
- 访问控制

### 主应用服务 (ymir-app)

**技术栈**: FastAPI + SQLAlchemy  
**端口**: 80  
**职责**:
- 核心业务逻辑
- RESTful API
- 用户认证授权
- 数据库操作

**API模块**:
- `/api/v1/users` - 用户管理
- `/api/v1/projects` - 项目管理
- `/api/v1/datasets` - 数据集管理
- `/api/v1/models` - 模型管理
- `/api/v1/tasks` - 任务管理

### 认证服务 (ymir-auth)

**技术栈**: FastAPI + JWT  
**端口**: 9099  
**职责**:
- 用户认证
- JWT令牌管理
- 权限验证
- 会话管理

### 控制器服务 (ymir-controller)

**技术栈**: Python + gRPC  
**端口**: 50066  
**职责**:
- 任务调度
- 数据管理
- 模型训练控制
- 资源分配

### Hel服务 (ymir-hel)

**技术栈**: Go + Gin + gRPC  
**端口**: 9542  
**职责**:
- 资产管理
- 元数据处理
- 任务执行
- 文件操作

### 查看器服务 (ymir-viewer)

**技术栈**: Go + Gin  
**端口**: 9527  
**职责**:
- 资产可视化
- 图像预览
- 标注展示
- 数据浏览

### 监控服务 (ymir-monitor)

**技术栈**: FastAPI + Prometheus  
**端口**: 9098  
**职责**:
- 系统监控
- 性能指标
- 健康检查
- 告警通知

### 外部API服务 (yapi)

**技术栈**: FastAPI  
**端口**: 8080  
**职责**:
- 第三方集成
- 外部API代理
- 数据同步
- 接口适配

## 📊 数据流架构

### 用户请求流程

```
用户浏览器 → Traefik网关 → FastAPI服务 → 业务逻辑 → 数据库
    ↓
WebSocket连接 ← Socket.IO ← 实时更新 ← 任务状态变更
```

### 任务执行流程

```
前端提交任务 → ymir-app → ymir-controller → ymir-hel → 任务执行
                    ↓
              Redis队列 → 异步处理 → 状态更新 → 前端通知
```

### 数据存储策略

1. **MySQL**: 结构化数据
   - 用户信息
   - 项目配置
   - 任务记录
   - 权限关系

2. **MongoDB**: 半结构化数据
   - 资产元数据
   - 模型指标
   - 日志数据
   - 配置信息

3. **Redis**: 临时数据
   - 会话缓存
   - 任务队列
   - 实时状态
   - 计数器

4. **文件系统**: 二进制数据
   - 图像文件
   - 模型文件
   - 日志文件
   - 配置文件

## 🚀 部署架构

### Docker容器化部署

```
┌─────────────────────────────────────────────────────────────┐
│                        Docker Host                          │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │   Gateway   │ │  Frontend   │ │   Backend   │           │
│  │  (Traefik)  │ │   (Nginx)   │ │ (FastAPI)   │           │
│  └─────────────┘ └─────────────┘ └─────────────┘           │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │   MySQL     │ │  MongoDB    │ │    Redis    │           │
│  │ (Database)  │ │ (Document)  │ │  (Cache)    │           │
│  └─────────────┘ └─────────────┘ └─────────────┘           │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │                 Shared Volumes                          │ │
│  │  ymir-assets/ │ ymir-models/ │ ymir-workplace/         │ │
│  └─────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
```

### 本地开发部署

```
┌─────────────────────────────────────────────────────────────┐
│                      Development Host                       │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │   React     │ │   FastAPI   │ │  Go Services│           │
│  │ Dev Server  │ │   Services  │ │   (Hel)     │           │
│  │  :8000      │ │   :80       │ │   :9542     │           │
│  └─────────────┘ └─────────────┘ └─────────────┘           │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │   MySQL     │ │  MongoDB    │ │    Redis    │           │
│  │  :3306      │ │   :27017    │ │   :6379     │           │
│  └─────────────┘ └─────────────┘ └─────────────┘           │
└─────────────────────────────────────────────────────────────┘
```

### 生产环境部署

```
┌─────────────────────────────────────────────────────────────┐
│                       Load Balancer                         │
│                        (Nginx/HAProxy)                      │
└─────────────────────────────────────────────────────────────┘
                                │
┌─────────────────────────────────────────────────────────────┐
│                      Application Cluster                    │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │   Node 1    │ │   Node 2    │ │   Node 3    │           │
│  │ (Services)  │ │ (Services)  │ │ (Services)  │           │
│  └─────────────┘ └─────────────┘ └─────────────┘           │
└─────────────────────────────────────────────────────────────┘
                                │
┌─────────────────────────────────────────────────────────────┐
│                      Database Cluster                       │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐           │
│  │MySQL Master │ │MongoDB Shard│ │Redis Cluster│           │
│  │MySQL Slave  │ │MongoDB Shard│ │Redis Cluster│           │
│  └─────────────┘ └─────────────┘ └─────────────┘           │
└─────────────────────────────────────────────────────────────┘
```

## 📈 性能特性

### 并发处理能力
- **前端**: 支持数千并发用户
- **后端**: 异步处理，支持高并发API请求
- **数据库**: 读写分离，支持水平扩展

### 可扩展性设计
- **水平扩展**: 微服务架构支持独立扩展
- **负载均衡**: 多实例部署和请求分发
- **缓存策略**: 多层缓存提升响应速度

### 容错机制
- **服务隔离**: 单个服务故障不影响整体
- **重试机制**: 自动重试失败的操作
- **降级策略**: 核心功能优先保障

## 🔍 核心模块详解

### 数据版本控制 (MIR)

YMIR的核心是MIR (Machine Intelligence Repository) 数据版本控制系统：

**技术实现**:
- **存储格式**: Protocol Buffers序列化
- **版本管理**: Git-like分支和合并机制
- **元数据索引**: 高效的数据检索和过滤
- **增量更新**: 只存储变更部分，节省存储空间

**核心功能**:
```python
# 数据集创建和版本管理
mir create --dataset-name "training_v1" --src-path "/data/images"
mir merge --src-revs "dataset_a@main" "dataset_b@main" --dst-rev "merged@main"
mir filter --src-rev "dataset@main" --dst-rev "filtered@main" --query "person;car"
```

### 模型生命周期管理

**训练流程**:
1. 数据准备 → 2. 模型配置 → 3. 训练执行 → 4. 模型评估 → 5. 模型部署

**技术特性**:
- **多框架支持**: YOLOv5/v7, MMDetection, Detectron2
- **分布式训练**: 支持多GPU和多节点训练
- **实验跟踪**: TensorBoard集成，记录训练过程
- **模型版本化**: 自动版本管理和回滚

### 自动化标注系统

**LabelFree集成**:
- **智能标注**: AI辅助的半自动标注
- **质量控制**: 标注质量评估和校验
- **协作标注**: 多人协作标注工作流
- **格式转换**: 支持COCO、YOLO、Pascal VOC等格式

## 📊 数据库设计

### MySQL数据库结构

**核心表设计**:

```sql
-- 用户表
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) UNIQUE NOT NULL,
    username VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 项目表
CREATE TABLE projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    user_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- 数据集表
CREATE TABLE datasets (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    project_id INT NOT NULL,
    asset_count INT DEFAULT 0,
    keywords JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

-- 模型表
CREATE TABLE models (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    project_id INT NOT NULL,
    model_hash VARCHAR(64),
    map_value FLOAT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id)
);

-- 任务表
CREATE TABLE tasks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    type ENUM('training', 'mining', 'inference') NOT NULL,
    state ENUM('pending', 'running', 'done', 'error') NOT NULL,
    project_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id)
);
```

### MongoDB集合设计

**资产元数据集合**:
```javascript
// assets collection
{
  "_id": ObjectId("..."),
  "asset_id": "abc123",
  "project_id": 1,
  "dataset_id": 2,
  "filename": "image001.jpg",
  "size": 1024000,
  "width": 1920,
  "height": 1080,
  "annotations": [
    {
      "class_id": 1,
      "class_name": "person",
      "bbox": [100, 100, 200, 300],
      "confidence": 0.95
    }
  ],
  "metadata": {
    "camera": "Canon EOS R5",
    "timestamp": "2023-01-01T10:00:00Z"
  }
}
```

**模型指标集合**:
```javascript
// model_metrics collection
{
  "_id": ObjectId("..."),
  "model_id": 123,
  "stage_id": 456,
  "metrics": {
    "mAP": 0.85,
    "precision": 0.88,
    "recall": 0.82,
    "f1_score": 0.85
  },
  "class_metrics": {
    "person": {"ap": 0.90, "precision": 0.92, "recall": 0.88},
    "car": {"ap": 0.80, "precision": 0.84, "recall": 0.76}
  },
  "created_at": ISODate("2023-01-01T10:00:00Z")
}
```

## 🔄 API设计规范

### RESTful API设计

**URL设计规范**:
```
GET    /api/v1/projects              # 获取项目列表
POST   /api/v1/projects              # 创建新项目
GET    /api/v1/projects/{id}         # 获取项目详情
PUT    /api/v1/projects/{id}         # 更新项目
DELETE /api/v1/projects/{id}         # 删除项目

GET    /api/v1/projects/{id}/datasets    # 获取项目下的数据集
POST   /api/v1/projects/{id}/datasets    # 创建数据集
```

**响应格式标准**:
```json
{
  "code": 0,
  "message": "success",
  "result": {
    "total": 100,
    "items": [...],
    "pagination": {
      "page": 1,
      "per_page": 20,
      "total_pages": 5
    }
  }
}
```

### gRPC服务定义

**控制器服务接口**:
```protobuf
service MirControllerService {
  rpc DataManageRequest(GeneralReq) returns (GeneralResp);
  rpc GetTaskInfo(ReqGetTaskInfo) returns (RespGetTaskInfo);
  rpc TerminateTask(ReqTerminateTask) returns (RespTerminateTask);
}

message GeneralReq {
  string user_id = 1;
  string repo_id = 2;
  string task_id = 3;
  TaskType req_type = 4;
  string task_parameters = 5;
  string merge_strategy = 6;
}
```

## 🛡️ 安全架构

### 认证授权机制

**JWT令牌设计**:
```json
{
  "header": {
    "alg": "HS256",
    "typ": "JWT"
  },
  "payload": {
    "user_id": 123,
    "username": "admin",
    "email": "admin@example.com",
    "roles": ["admin", "user"],
    "exp": 1640995200,
    "iat": 1640908800
  }
}
```

**权限控制模型**:
- **RBAC**: 基于角色的访问控制
- **资源级权限**: 项目、数据集、模型级别的权限控制
- **API级权限**: 接口级别的访问控制

### 数据安全

**敏感数据保护**:
- 密码使用BCrypt加密存储
- API密钥使用环境变量管理
- 数据库连接使用SSL加密
- 文件上传安全检查

**审计日志**:
```python
# 操作日志记录
{
  "user_id": 123,
  "action": "dataset.create",
  "resource_id": "dataset_456",
  "timestamp": "2023-01-01T10:00:00Z",
  "ip_address": "192.168.1.100",
  "user_agent": "Mozilla/5.0..."
}
```

## 📈 监控与运维

### 应用监控

**Prometheus指标收集**:
```python
# FastAPI应用指标
http_requests_total = Counter('http_requests_total', 'Total HTTP requests', ['method', 'endpoint'])
http_request_duration = Histogram('http_request_duration_seconds', 'HTTP request duration')
active_users = Gauge('active_users_total', 'Number of active users')
```

**健康检查端点**:
```python
@app.get("/health")
async def health_check():
    return {
        "status": "healthy",
        "timestamp": datetime.utcnow(),
        "version": "2.5.0",
        "services": {
            "database": await check_database(),
            "redis": await check_redis(),
            "storage": await check_storage()
        }
    }
```

### 日志管理

**结构化日志格式**:
```json
{
  "timestamp": "2023-01-01T10:00:00Z",
  "level": "INFO",
  "service": "ymir-app",
  "module": "api.datasets",
  "message": "Dataset created successfully",
  "user_id": 123,
  "dataset_id": 456,
  "execution_time": 0.125
}
```

**日志聚合策略**:
- **应用日志**: 业务操作和错误日志
- **访问日志**: HTTP请求和响应日志
- **系统日志**: 系统资源和性能日志
- **审计日志**: 安全相关操作日志

这个架构文档详细描述了YMIR项目的技术栈和架构设计，为开发者提供了全面的技术参考。
