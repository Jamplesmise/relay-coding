# 项目概览

## 项目简介

[项目名称] - [一句话描述]

## 技术栈

| 层级 | 技术 | 版本 |
|------|------|------|
| 前端框架 | Vue 3 | ^3.4 |
| 构建工具 | Vite | ^5.0 |
| UI 库 | Element Plus | ^2.5 |
| 状态管理 | Pinia | ^2.1 |
| 后端 | Node.js + Express | 20.x |
| 数据库 | PostgreSQL | 16 |

## 源码结构

```
src/
├── pages/          # 页面组件
├── components/     # 全局组件 → docs/components/
├── api/            # 接口调用
├── stores/         # 状态管理
└── types/          # 类型定义
```

## 模块定位

| 功能 | 模块 |
|------|------|
| 登录/注册/OAuth | modules/auth/ |
| 用户管理 | modules/user/ |
| 数据看板 | modules/dashboard/ |

## 命令

```bash
pnpm dev              # 开发
pnpm build            # 构建
./scripts/stats.sh    # 行数检查
```

## 当前焦点

→ docs/ROADMAP.md（里程碑）
→ docs/BACKLOG.md（打磨清单）
