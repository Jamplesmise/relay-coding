# 认证模块

## 职责

用户认证全流程：登录、注册、OAuth、Token管理。

## 源码位置

| 类型 | 路径 |
|------|------|
| 页面 | src/pages/login/, src/pages/register/ |
| API | src/api/auth.ts |
| Store | src/stores/auth.ts |
| 类型 | src/types/auth.ts |

## 文档结构

```
auth/
├── INDEX.md          # 本文件（持久）
├── phases/           # 阶段计划（临时）
│   └── phase-1/
├── pages/            # 页面文档（持久）
│   ├── login.md
│   └── register.md
├── api.md            # 接口文档（持久）
└── models.md         # 数据模型（持久）
```

## 当前阶段

→ phases/phase-1/

## 依赖

- components/button
- components/input

## 被依赖

- modules/user
- modules/dashboard
