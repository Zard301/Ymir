# YMIR项目文档中心

欢迎来到YMIR项目文档中心！这里包含了YMIR项目的完整技术文档，帮助您深入了解项目架构、技术栈和开发指南。

## 📚 文档导航

### 🏗️ 架构设计
- **[项目架构与技术栈分析](./ARCHITECTURE.md)** - 详细的系统架构设计和技术栈分析
- **[技术栈选型分析](./TECH_STACK_ANALYSIS.md)** - 技术选型原因和对比分析
- **[项目结构详解](./PROJECT_STRUCTURE.md)** - 完整的项目目录结构和模块说明

### 🚀 部署指南
- **[本地部署指南](../local-deployment/)** - 不使用Docker的本地部署方案
- **[Docker部署指南](../docker-compose.yml)** - 基于Docker的容器化部署

### 📖 开发文档
- **[API文档](http://localhost:80/docs)** - FastAPI自动生成的API文档
- **[前端组件文档](../ymir/web/docs/)** - React组件使用说明
- **[命令行工具文档](../ymir/command/README.md)** - MIR命令行工具使用指南

## 🎯 YMIR项目概述

YMIR (You only Mine once, You only Iterate once, You only Repeat once) 是一个基于微服务架构的AI数据管理平台，专注于计算机视觉模型的训练、部署和管理。

### 核心特性

- 🔄 **数据版本控制**: Git-like的数据版本管理系统
- 🤖 **AI模型管理**: 完整的模型生命周期管理
- 🏷️ **智能标注**: 集成LabelFree自动化标注工具
- 📊 **可视化分析**: 丰富的数据和模型可视化功能
- 🔧 **性能监控**: 实时的系统和模型性能监控
- 🚀 **微服务架构**: 高可扩展的分布式系统设计

### 技术亮点

- **前端**: React + UmiJS + Ant Design 现代化企业级前端
- **后端**: FastAPI + SQLAlchemy 高性能异步API服务
- **数据库**: MySQL + MongoDB + Redis 多数据库架构
- **微服务**: gRPC + Go + Python 混合语言微服务
- **容器化**: Docker + Docker Compose 完整容器化方案

## 🏗️ 系统架构概览

```
┌─────────────────────────────────────────────────────────────┐
│                        前端层                                │
│                   React + UmiJS                            │
└─────────────────────────────────────────────────────────────┘
                                │
┌─────────────────────────────────────────────────────────────┐
│                        网关层                                │
│                      Traefik                               │
└─────────────────────────────────────────────────────────────┘
                                │
┌─────────────────────────────────────────────────────────────┐
│                      应用服务层                              │
│        FastAPI Services (Python)                           │
└─────────────────────────────────────────────────────────────┘
                                │
┌─────────────────────────────────────────────────────────────┐
│                    业务逻辑层                                │
│           gRPC Services (Python + Go)                      │
└─────────────────────────────────────────────────────────────┘
                                │
┌─────────────────────────────────────────────────────────────┐
│                       数据层                                │
│              MySQL + MongoDB + Redis                       │
└─────────────────────────────────────────────────────────────┘
```

## 🛠️ 技术栈总览

### 前端技术栈
| 技术 | 版本 | 用途 |
|------|------|------|
| React | 17.x | 前端框架 |
| UmiJS | 3.5.20 | 应用框架 |
| Ant Design | 4.20.0 | UI组件库 |
| TypeScript | 4.x | 类型系统 |
| ECharts | 5.2.2 | 数据可视化 |
| Socket.IO | 4.4.1 | 实时通信 |

### 后端技术栈
| 技术 | 版本 | 用途 |
|------|------|------|
| FastAPI | 0.65.2 | Web框架 |
| SQLAlchemy | 1.4.20 | ORM |
| gRPC | 1.39.0 | RPC框架 |
| Uvicorn | 0.20.0 | ASGI服务器 |
| Go | 1.18+ | 微服务开发 |
| Gin | 1.8.1 | Go Web框架 |

### 数据库技术栈
| 数据库 | 版本 | 用途 |
|--------|------|------|
| MySQL | 8.0+ | 关系数据库 |
| MongoDB | 4.4+ | 文档数据库 |
| Redis | 6.0+ | 缓存队列 |

## 📊 服务组件

### 核心服务

| 服务名 | 技术栈 | 端口 | 职责 |
|--------|--------|------|------|
| ymir-web | React + UmiJS | 8000 | 前端界面 |
| ymir-app | FastAPI | 80 | 主应用API |
| ymir-auth | FastAPI | 9099 | 认证服务 |
| ymir-controller | Python + gRPC | 50066 | 任务控制 |
| ymir-hel | Go + gRPC | 9542 | 资产管理 |
| ymir-viewer | Go + Gin | 9527 | 资产查看 |
| ymir-monitor | FastAPI | 9098 | 系统监控 |

### 数据服务

| 服务名 | 端口 | 用途 |
|--------|------|------|
| MySQL | 3306 | 主数据库 |
| MongoDB | 27017 | 文档存储 |
| Redis | 6379 | 缓存队列 |

## 🚀 快速开始

### 1. 环境要求

- **Python**: 3.8.10+
- **Node.js**: 14.x+
- **Go**: 1.18+
- **MySQL**: 8.0+
- **MongoDB**: 4.4+
- **Redis**: 6.0+

### 2. Docker部署（推荐）

```bash
# 克隆项目
git clone <repository-url>
cd ymir

# 启动所有服务
bash ymir.sh start

# 访问应用
open http://localhost:12001
```

### 3. 本地开发部署

```bash
# 进入部署目录
cd local-deployment

# 一键部署
chmod +x deploy-all.sh
./deploy-all.sh

# 启动服务
./start-services.sh

# 访问应用
open http://localhost:8000
```

## 📖 详细文档

### 架构文档
- **[系统架构设计](./ARCHITECTURE.md#整体架构)** - 微服务架构设计原理
- **[数据流架构](./ARCHITECTURE.md#数据流架构)** - 数据在系统中的流转过程
- **[安全架构](./ARCHITECTURE.md#安全架构)** - 认证授权和数据安全设计

### 技术文档
- **[技术选型分析](./TECH_STACK_ANALYSIS.md#技术选型原则)** - 为什么选择这些技术
- **[性能优化策略](./TECH_STACK_ANALYSIS.md#性能优化策略)** - 系统性能优化方案
- **[架构模式分析](./TECH_STACK_ANALYSIS.md#架构模式分析)** - 微服务vs单体架构对比

### 开发文档
- **[项目结构说明](./PROJECT_STRUCTURE.md#目录结构)** - 完整的目录结构解析
- **[核心模块介绍](./PROJECT_STRUCTURE.md#核心模块)** - 各个模块的功能和职责
- **[开发规范](./PROJECT_STRUCTURE.md#开发规范)** - 代码组织和命名规范

## 🤝 贡献指南

### 开发流程

1. **Fork项目** - 创建项目副本
2. **创建分支** - 为新功能创建分支
3. **开发测试** - 编写代码和测试用例
4. **提交PR** - 提交Pull Request
5. **代码审查** - 等待代码审查和合并

### 代码规范

- **Python**: 遵循PEP 8规范
- **JavaScript**: 使用ESLint和Prettier
- **Go**: 使用gofmt和golint
- **提交信息**: 使用Conventional Commits规范

### 测试要求

- **单元测试**: 覆盖率不低于80%
- **集成测试**: 关键业务流程测试
- **端到端测试**: 用户场景测试
- **性能测试**: 关键接口性能测试

## 📞 支持与反馈

### 获取帮助

- **GitHub Issues**: 报告Bug和功能请求
- **文档中心**: 查看详细技术文档
- **社区讨论**: 参与技术讨论

### 联系方式

- **项目主页**: [GitHub Repository](https://github.com/IndustryEssentials/ymir)
- **官方网站**: [YMIR官网](https://www.viesc.com/)
- **技术博客**: [技术分享](https://blog.viesc.com/)

---

**YMIR项目** - 让AI数据管理更简单、更高效！
