# 文档体系说明

## 设计理念

- **模块内聚**：一个功能模块 = 前端 + 后端 + 数据模型 + 阶段计划
- **全栈连续**：AI 进入一个模块目录，就能完成全栈开发
- **持久与临时分离**：局部文档持久保存，阶段计划完成可删

## 文档分类

| 类型 | 位置 | 性质 |
|------|------|------|
| 全局文档 | .claude/ | 持久 |
| 局部文档 | modules/*/INDEX, pages/, api, models | 持久 |
| 阶段计划 | modules/*/phases/phase-N/ | 临时 |
| 打磨清单 | BACKLOG.md | 持久（核心业务知识） |
| 全局组件 | components/ | 持久 |

## 目录结构

```
.claude/
├── README.md             # 本文件
├── CLAUDE.md             # 技术栈 + 项目概览
└── RULES.md              # AI 开发规则

scripts/
└── stats.sh              # 行数统计

docs/
├── ROADMAP.md            # 全局路线图（里程碑）
├── BACKLOG.md            # 打磨清单（细节优化、核心业务知识）
├── modules/
│   ├── INDEX.md          # 模块总览
│   └── [module]/         # 功能模块（全栈内聚）
│       ├── INDEX.md      # 模块说明（持久）
│       ├── phases/       # 阶段计划（临时）
│       │   └── phase-N/
│       │       ├── CONTEXT.md
│       │       └── TASKS.md
│       ├── pages/        # 前端页面文档（持久）
│       │   └── *.md
│       ├── api.md        # 后端接口（持久）
│       └── models.md     # 数据模型（持久）
└── components/           # 全局原子组件
    ├── INDEX.md
    └── *.md
```

## AI 读取顺序

```
CLAUDE.md → RULES.md → modules/[module]/INDEX.md → phases/phase-N/ → 开发
```

## 行数限制

| 文件 | 上限 |
|------|------|
| INDEX.md | 100 |
| CONTEXT.md | 500 |
| TASKS.md | 250 |
| 其他.md | 300 |
| 代码文件 | 500 |
