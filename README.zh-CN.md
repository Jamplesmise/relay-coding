# Relay Coding / 接力编程

**AI 的记忆不在对话里，在文档结构里。**

> **[English Version](./README.md)**

Relay Coding 是一套面向 AI 辅助开发的工程方法论。它解决的不是"怎么让 AI 写出好代码"，而是一个更根本的问题：**当 AI 会话结束后，下一个会话怎么在几分钟内获得完整上下文并继续工作？**

```
Vibe Coding:

  会话1 → [代码] → 结束 → 上下文消散
  会话2 → [从零开始] → 重复描述需求 → ...

Relay Coding:

  会话1 → [代码 + 文档] → 结束 → 文档留存
                                      ↓
  会话2 → [读文档链路] → 3 分钟获得完整上下文 → 继续开发
                                                      ↓
  会话3 → [读文档链路] → 继续 → ...
```

每次 AI 会话是一棒接力，文档结构是接力棒。棒不掉，上下文就不断。

---

## 为什么需要 Relay Coding

2025 年 2 月，Karpathy 提出 Vibe Coding：描述需求、接受输出、不看代码。一年后他自己说这个概念"已经过时"。

问题出在哪？**现有方法论在优化错误的瓶颈。**

| 假设 | 传统方法论 | AI 开发现实 |
|------|-----------|------------|
| 代码很贵 | TDD、逐行审查、双阶段 review | 6 分钟 11 个文件，重写比修补快 |
| Bug 后期代价高 | 先测试再写代码 | 整模块重新生成可能比定位 bug 更快 |
| 上下文在人脑里 | 详细注释、代码审查传递知识 | 上下文在文档结构里，AI 读链路就能接上 |

当代码不再贵，**贵的是上下文的持久化和传递**。Relay Coding 优化的就是这个瓶颈。

---

## 真实数据

两个使用 Relay Coding 构建的项目——一个轻量级，一个重量级——证明方法论从快速功能迭代到完整 SaaS 平台都能适用。

### 重量级：CopyGuard — 智能内容合规审核平台

从零构建的生产级 SaaS：Next.js 16 + TypeScript + PostgreSQL + Prisma + Vercel AI SDK。功能包括 AC 自动机关键词匹配、AI 语义审核、8 步内容流水线、视频生成 + FFmpeg 拼接、多租户 RBAC、熔断器、财务分析看板。

| 日期 | 耗时 | 文件数 | 产出 |
|------|------|--------|------|
| Day 1 | ~3h | 44 | 项目初始化 + Prisma Schema（40+ 模型）+ Apple HIG 设计体系 |
| Day 2 | ~8h | 174 | 6 个核心模块完成：keywords、rules、settings、data-table、chat、review |
| Day 3 | 30min | 6 | 快速修复 |
| Day 4 | ~1.5h | 74 | 分镜表引擎 + 流水线 + 批量审核 |
| Day 5 | ~3h | 200 | 视觉生成管线 + 财务看板 + UI 打磨 |
| Day 6 | ~7h | 132 | 集成联调、视频拼接、无障碍、收尾打磨 |

**合计：20 个模块、632 个文件、52,860 行代码、40+ 数据模型 ≈ 23 小时。**

Day 5 的 3 小时内产出 200 个文件——包括视频生成适配器（可灵 V3、海螺、PixVerse）、FFmpeg 转场拼接、TTS 集成、帧连续性算法、成本追踪和财务 ROI 看板。相当于每小时 ~67 个文件、~2,300 行代码。

### 轻量级：AutomaGo — 浏览器扩展 AI 功能增强

二次开发项目：为已有的 Vue 3 浏览器扩展（Automa）添加 5 个 AI 模块。Agent Loop、多智能体编排、MCP 协议服务器、Shadow DOM 悬浮窗。

| 日期 | 耗时 | 文件数 | 产出 |
|------|------|--------|------|
| Day 1 | ~1h | 11 | 项目初始化 + 文档体系 + 首个模块骨架 |
| Day 2 | ~7h | 34 | ai-models + ai-block + floating-panel 三模块完成 |
| Day 3 | ~6h | 36 | ai2flow 三个阶段全部完成（Agent Loop + 多智能体编排） |
| Day 4 | **6 分钟** | 11 | mcp-server 完整模块（API + Native Host + 安装脚本 + 文档） |
| Day 5 | 2 次短会话 | 4 | 国际化 + 收尾打磨 |

**合计：5 个模块、96 个文件 ≈ 14 小时。**

MCP Server 模块 6 分钟完成，因为 AI 读取了完整的文档链路后，已经清楚项目架构、模块边界和验收标准——不需要任何额外解释。

### 为什么能这么快

两个项目有同一个模式：**AI 从不冷启动。** 每次会话读取文档链路（CLAUDE → RULES → 模块 INDEX → 阶段 CONTEXT/TASKS），在写第一行代码之前就拥有完整上下文。文档就是 AI 的持久记忆——不是对话历史，不是代码注释，不是没人看的 README。

---

## 核心原则

### 1. 模块内聚

一个目录 = AI 的完整工作上下文。前端页面、后端接口、数据模型、阶段计划，全在一个模块目录里。AI 进入这个目录，就能完成全栈开发。

```
docs/modules/auth/
├── INDEX.md              # 模块说明（持久）
├── api.md                # 接口文档（持久）
├── models.md             # 数据模型（持久）
├── pages/                # 页面规格（持久）
│   └── login.md
└── phases/               # 阶段计划（临时）
    └── phase-1/
        ├── CONTEXT.md    # 目标 + 范围 + 验收标准
        └── TASKS.md      # 任务清单 + 状态
```

### 2. 文档链路

AI 的上下文不靠对话传递，靠读取顺序：

```
.claude/CLAUDE.md     → 技术栈、项目结构、模块定位
.claude/RULES.md      → 开发规则、文档更新规则、行数限制
modules/INDEX.md      → 模块总览、依赖关系
modules/X/INDEX.md    → 模块详情、源码映射
phases/phase-N/       → 当前阶段的目标和任务
```

新会话读完这条链路，3 分钟获得完整上下文。不需要人工复述背景。

### 3. 持久与临时分离

| 类型 | 位置 | 生命周期 |
|------|------|---------|
| 全局规则 | .claude/ | 持久 |
| 模块文档 | modules/X/INDEX, pages/, api, models | 持久 |
| 阶段计划 | modules/X/phases/phase-N/ | **临时**——完成后删除 |
| 打磨清单 | BACKLOG.md | 持久（核心业务知识） |

阶段计划是消耗品。phase-1 做完就删，不堆积、不膨胀。模块文档是资产，越写越完整。

### 4. 知识积累

BACKLOG.md 不是 TODO 清单，是**业务知识库**。每条记录包含原因和方案：

```markdown
### Shadow DOM 样式丢失
- **发现**：悬浮窗注入页面后 Tailwind 样式不生效
- **原因**：Shadow DOM 隔离了外部 CSS
- **方案**：构建时将 Tailwind CSS 注入 Shadow DOM 内部
- **涉及**：floating-panel 模块
- **状态**：✅
```

下次遇到类似问题，AI 读到这条记录就知道解决方案，不需要重新踩坑。

### 5. 复杂度约束

| 文件类型 | 行数上限 | 超出处理 |
|----------|---------|---------|
| INDEX.md | 100 | 拆子目录 |
| CONTEXT.md | 500 | 拆 CONTEXT-*.md |
| TASKS.md | 250 | 按优先级拆 |
| 代码文件 | 500 | **强制拆分 + 更新 INDEX** |

`./scripts/stats.sh` 自动检测超限文件。不是建议，是强制规则。

---

## 快速开始

### 1. 安装（推荐插件方式）

```bash
# Claude Code
claude plugin add /path/to/relay-coding

# 或者手动复制到你的项目
cp -r relay-coding/.claude relay-coding/docs relay-coding/scripts relay-coding/hooks your-project/
```

session-start hook 会在每次新会话时自动注入文档链路——零手动操作。

### 2. 填写项目概览

编辑 `.claude/CLAUDE.md`，填入你的技术栈、源码结构、模块定位。

### 3. 规划模块

编辑 `docs/modules/INDEX.md`，列出你的功能模块。每个模块创建一个目录：

```bash
mkdir -p docs/modules/your-module/phases/phase-1
```

### 4. 写第一个阶段计划

- `CONTEXT.md`：目标（2-3 句）、范围（包含/排除）、数据模型、验收标准
- `TASKS.md`：任务清单，按 P0/P1/P2 分优先级

### 5. 开始开发

告诉 AI：`读 .claude/CLAUDE.md`。它会沿着文档链路自动获取上下文。

---

## 目录结构

```
your-project/
├── .claude-plugin/
│   └── plugin.json           # Claude Code 插件清单
├── .claude/
│   ├── CLAUDE.md             # 技术栈 + 项目概览（入口）
│   ├── RULES.md              # AI 开发规则
│   └── README.md             # 文档体系说明
├── hooks/
│   ├── hooks.json            # Claude Code hook 配置
│   ├── hooks-cursor.json     # Cursor IDE hook 配置
│   ├── session-start         # 会话启动时自动注入文档链路
│   └── run-hook.cmd          # 跨平台 hook 运行器（bash + cmd）
├── docs/
│   ├── ROADMAP.md            # 全局路线图（里程碑）
│   ├── BACKLOG.md            # 打磨清单（业务知识积累）
│   ├── modules/
│   │   ├── INDEX.md          # 模块总览
│   │   └── [module]/         # 功能模块
│   │       ├── INDEX.md      # 模块说明（持久）
│   │       ├── models.md     # 数据模型（持久）
│   │       ├── api.md        # 接口文档（持久）
│   │       ├── pages/        # 页面规格（持久）
│   │       └── phases/       # 阶段计划（临时）
│   │           └── phase-N/
│   │               ├── CONTEXT.md
│   │               └── TASKS.md
│   └── components/
│       ├── INDEX.md          # 全局组件总览
│       └── *.md              # 组件规格
├── scripts/
│   └── stats.sh              # 行数检查
├── package.json              # 版本 + 元信息
└── CHANGELOG.md              # 发布记录
```

---

## 与其他方法论的对比

| 维度 | Vibe Coding | TDD / Superpowers | Spec-Driven Dev | Relay Coding |
|------|------------|-------------------|-----------------|-------------|
| **优化目标** | 开发速度 | 代码正确性 | 规格完整性 | 上下文连续性 |
| **对代码的态度** | 不看、不审 | 逐行验证 | 由 spec 生成 | 便宜到可以重写 |
| **跨会话连续性** | 无 | 无 | 部分 | **核心设计目标** |
| **知识积累** | 无 | GitHub Issues | 规格文档 | BACKLOG（含原因+方案） |
| **文档生命周期** | 无文档 | 永久保留 | 永久保留 | **持久/临时分离** |
| **模块组织** | 无 | 扁平 skills | 按 spec 组织 | **全栈内聚模块** |
| **适合场景** | 一次性原型 | 开源协作 | 大团队迁移 | AI 辅助持续开发 |

---

## 文档更新规则

文档由人驱动，AI 不自动更新。

| 触发 | 操作 |
|------|------|
| 用户说"更新文档" | 更新相关局部文档 |
| 用户说"记一下" | 写入 BACKLOG.md |
| 用户说"整理文档" | 整理局部文档 + 删除已完成的阶段计划 |
| 用户说"更新 CLAUDE" | 更新 CLAUDE.md |
| 代码拆分后 | **自动**更新 INDEX.md（唯一强制规则） |

---

## TASKS.md 状态标记

```
⬜ 待开始    🔄 进行中    ✅ 完成    ⏸️ 阻塞
```

任务按优先级分组：

- **P0**：必须完成，阶段的核心交付
- **P1**：应该完成，体验优化
- **P2**：可以延后，锦上添花

---

## FAQ

**Q: 和 Context Engineering 有什么区别？**

Context Engineering 说"上下文是一级系统，需要架构设计"，但只给了原则，没给目录结构。Relay Coding 给出了可复制的目录结构、文档模板和读取顺序。Context Engineering 是理论，Relay Coding 是落地方案。

**Q: 需要写测试吗？**

看情况。纯逻辑文件（validator、matcher、merger）值得测试。UI 组件、浏览器扩展 API、Shadow DOM 注入等强依赖运行时的代码，冒烟测试比单测更实际。Relay Coding 不强制 TDD，因为在 AI 开发速度下，重写比调试便宜。

**Q: 文档不会变成负担吗？**

不会。因为阶段计划（phases/）是临时文档，完成就删。只有模块文档（INDEX、models、api、pages）是持久的，而它们的内容会随着模块演化自然更新。`stats.sh` 强制行数限制，防止膨胀。

**Q: 一个人用还是团队用？**

目前验证过的场景是单人 + AI 协作。核心设计（模块内聚 + 文档链路）同样适用于多人团队——每个人负责不同模块，文档链路保证任何人（或任何 AI 会话）都能快速接手。

**Q: 为什么叫"接力"不叫"文档驱动"？**

因为重点不在文档本身，在于**传递**。文档驱动开发（Documentation-Driven Development）强调写文档，Relay Coding 强调的是：文档结构让 AI 会话之间能无缝接力。文档是手段，连续性是目的。

---

## 演化历史

Relay Coding 经历了多次迭代，当前为 v5。核心演化方向：

- 从自由格式文档 → 结构化文档链路
- 从全部持久 → 持久/临时分离
- 从平铺模块 → 全栈内聚模块
- 从被动文档 → 主动约束（行数限制 + stats.sh）

---

## License

MIT
