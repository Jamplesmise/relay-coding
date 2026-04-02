# Relay Coding

**AI memory lives in document structure, not in conversation.**

> **[中文版 / Chinese Version](./README.zh-CN.md)**

Relay Coding is an engineering methodology for AI-assisted development. It doesn't solve "how to make AI write better code" — it solves a more fundamental problem: **when an AI session ends, how does the next session pick up full context in minutes and keep building?**

```
Vibe Coding:

  Session 1 → [code] → ends → context evaporates
  Session 2 → [starts from scratch] → re-explain everything → ...

Relay Coding:

  Session 1 → [code + docs] → ends → documents persist
                                          ↓
  Session 2 → [reads doc chain] → full context in 3 min → continues building
                                                              ↓
  Session 3 → [reads doc chain] → continues → ...
```

Each AI session is a leg in a relay race. The document structure is the baton. Don't drop the baton, don't lose context.

---

## Why Relay Coding

In February 2025, Karpathy coined Vibe Coding: describe what you want, accept the output, don't look at the code. One year later, he called the concept "already outdated."

The problem? **Existing methodologies optimize for the wrong bottleneck.**

| Assumption | Traditional Methods | AI Development Reality |
|-----------|-------------------|----------------------|
| Code is expensive | TDD, line-by-line review, dual-stage review | 11 files in 6 minutes — rewriting is cheaper than debugging |
| Bugs cost more later | Test before you code | Regenerating a whole module can be faster than finding the bug |
| Context lives in people's heads | Detailed comments, code review for knowledge transfer | Context lives in document structure — AI reads the chain and picks up |

When code is no longer expensive, **the expensive thing is context persistence and transfer.** That's what Relay Coding optimizes.

---

## Real-World Data

Two projects built with Relay Coding — one lightweight, one heavyweight — showing the methodology scales from quick feature additions to full SaaS platforms.

### Heavyweight: CopyGuard — Intelligent Content Compliance Platform

A production-grade SaaS built from scratch: Next.js 16 + TypeScript + PostgreSQL + Prisma + Vercel AI SDK. Features include AC automaton keyword matching, AI semantic review, 8-step content pipeline, video generation + FFmpeg stitching, multi-tenant RBAC, circuit breakers, and financial analytics.

| Day | Hours | Files | What Was Built |
|-----|-------|-------|----------------|
| Day 1 | ~3h | 44 | Project init + Prisma schema (40+ models) + Apple HIG design system |
| Day 2 | ~8h | 174 | 6 core modules complete: keywords, rules, settings, data-table, chat, review |
| Day 3 | 30min | 6 | Quick fixes |
| Day 4 | ~1.5h | 74 | Script engine + pipeline + batch review |
| Day 5 | ~3h | 200 | Visual generation pipeline + finance dashboard + UI polish |
| Day 6 | ~7h | 132 | Integration, stitching, accessibility, final polish |

**Total: 20 modules, 632 files, 52,860 lines of code, 40+ data models ≈ 23 hours.**

On Day 5, 200 files were produced in 3 hours — including video generator adapters (Kling V3, Hailuo, PixVerse), FFmpeg stitching with transitions, TTS integration, frame continuity algorithms, cost tracking, and a financial ROI dashboard. That's ~67 files/hour, ~2,300 lines/hour.

### Lightweight: AutomaGo — Browser Extension AI Features

A secondary project: adding 5 AI modules to an existing Vue 3 browser extension (Automa). Agent Loop, multi-agent orchestration, MCP protocol server, floating panel with Shadow DOM.

| Day | Hours | Files | What Was Built |
|-----|-------|-------|----------------|
| Day 1 | ~1h | 11 | Project init + doc system + first module scaffold |
| Day 2 | ~7h | 34 | ai-models + ai-block + floating-panel — 3 modules complete |
| Day 3 | ~6h | 36 | ai2flow — all 3 phases (Agent Loop + multi-agent orchestration) |
| Day 4 | **6 min** | 11 | mcp-server — full module (API + Native Host + install script + docs) |
| Day 5 | 2 sessions | 4 | i18n + polish |

**Total: 5 modules, 96 files ≈ 14 hours.**

The MCP Server module took 6 minutes because the AI read the full document chain and already knew the project architecture, module boundaries, and acceptance criteria — zero additional explanation needed.

### Why This Speed Is Possible

Both projects share the same pattern: **the AI never starts cold.** Every session reads the document chain (CLAUDE → RULES → MODULE INDEX → PHASE CONTEXT/TASKS) and has full context before writing a single line of code. The documents are the AI's persistent memory — not conversation history, not code comments, not README files that no one reads.

---

## Core Principles

### 1. Module Cohesion

One directory = the AI's complete working context. Frontend pages, backend APIs, data models, phase plans — all in one module directory. An AI enters the directory and can do full-stack development.

```
docs/modules/auth/
├── INDEX.md              # Module description (persistent)
├── api.md                # API documentation (persistent)
├── models.md             # Data models (persistent)
├── pages/                # Page specs (persistent)
│   └── login.md
└── phases/               # Phase plans (ephemeral)
    └── phase-1/
        ├── CONTEXT.md    # Goals + scope + acceptance criteria
        └── TASKS.md      # Task list + status
```

### 2. Document Chain

AI context is transferred through a reading order, not conversation:

```
.claude/CLAUDE.md     → Tech stack, project structure, module map
.claude/RULES.md      → Dev rules, doc update rules, line limits
modules/INDEX.md      → Module overview, dependencies
modules/X/INDEX.md    → Module details, source code mapping
phases/phase-N/       → Current phase goals and tasks
```

A new session reads this chain and has full context in 3 minutes. No need for humans to re-explain background.

### 3. Persistent vs. Ephemeral Separation

| Type | Location | Lifecycle |
|------|----------|-----------|
| Global rules | .claude/ | Persistent |
| Module docs | modules/X/INDEX, pages/, api, models | Persistent |
| Phase plans | modules/X/phases/phase-N/ | **Ephemeral** — deleted when done |
| Refinement log | BACKLOG.md | Persistent (core business knowledge) |

Phase plans are consumables. Delete phase-1 when it's done — no accumulation, no bloat. Module docs are assets that get richer over time.

### 4. Knowledge Accumulation

BACKLOG.md is not a TODO list — it's a **business knowledge base**. Each entry includes the cause and solution:

```markdown
### Shadow DOM styles lost
- **Found**: Floating panel injected into page, Tailwind styles not applied
- **Cause**: Shadow DOM isolates external CSS
- **Solution**: Inject Tailwind CSS into Shadow DOM at build time
- **Affects**: floating-panel module
- **Status**: ✅
```

Next time the AI encounters a similar problem, it reads this entry and knows the fix — no re-discovery needed.

### 5. Complexity Constraints

| File Type | Line Limit | Action When Exceeded |
|-----------|-----------|---------------------|
| INDEX.md | 100 | Split into subdirectories |
| CONTEXT.md | 500 | Split into CONTEXT-*.md |
| TASKS.md | 250 | Split by priority |
| Code files | 500 | **Force split + update INDEX** |

`./scripts/stats.sh` detects violations automatically. Not a suggestion — a mandatory rule.

---

## Quick Start

### 1. Install as plugin (recommended)

```bash
# Claude Code
claude plugin add /path/to/relay-coding

# Or copy into your project
cp -r relay-coding/.claude relay-coding/docs relay-coding/scripts relay-coding/hooks your-project/
```

The session-start hook auto-injects the document chain on every new session — zero manual setup.

### 2. Fill in project overview

Edit `.claude/CLAUDE.md` with your tech stack, source structure, and module map.

### 3. Plan your modules

Edit `docs/modules/INDEX.md` to list your feature modules. Create a directory for each:

```bash
mkdir -p docs/modules/your-module/phases/phase-1
```

### 4. Write your first phase plan

- `CONTEXT.md`: Goals (2-3 sentences), scope (include/exclude), data models, acceptance criteria
- `TASKS.md`: Task list, grouped by P0/P1/P2 priority

### 5. Start developing

Tell the AI: `Read .claude/CLAUDE.md`. It will follow the document chain and pick up context automatically.

---

## Directory Structure

```
your-project/
├── .claude-plugin/
│   └── plugin.json           # Claude Code plugin manifest
├── .claude/
│   ├── CLAUDE.md             # Tech stack + project overview (entry point)
│   ├── RULES.md              # AI development rules
│   └── README.md             # Documentation system design
├── hooks/
│   ├── hooks.json            # Claude Code hook config
│   ├── hooks-cursor.json     # Cursor IDE hook config
│   ├── session-start         # Auto-inject document chain on session start
│   └── run-hook.cmd          # Cross-platform hook runner (bash + cmd)
├── docs/
│   ├── ROADMAP.md            # Global roadmap (milestones)
│   ├── BACKLOG.md            # Refinement log (business knowledge)
│   ├── modules/
│   │   ├── INDEX.md          # Module overview
│   │   └── [module]/         # Feature module
│   │       ├── INDEX.md      # Module description (persistent)
│   │       ├── models.md     # Data models (persistent)
│   │       ├── api.md        # API documentation (persistent)
│   │       ├── pages/        # Page specs (persistent)
│   │       └── phases/       # Phase plans (ephemeral)
│   │           └── phase-N/
│   │               ├── CONTEXT.md
│   │               └── TASKS.md
│   └── components/
│       ├── INDEX.md          # Global component overview
│       └── *.md              # Component specs
├── scripts/
│   └── stats.sh              # Line count validator
├── package.json              # Version + metadata
└── CHANGELOG.md              # Release history
```

---

## Comparison with Other Methodologies

| Dimension | Vibe Coding | TDD / Superpowers | Spec-Driven Dev | Relay Coding |
|-----------|------------|-------------------|-----------------|-------------|
| **Optimizes for** | Speed | Code correctness | Spec completeness | Context continuity |
| **Attitude to code** | Don't read it | Verify every line | Generated from spec | Cheap enough to rewrite |
| **Cross-session continuity** | None | None | Partial | **Core design goal** |
| **Knowledge retention** | None | GitHub Issues | Spec documents | BACKLOG (cause + solution) |
| **Doc lifecycle** | No docs | Kept forever | Kept forever | **Persistent / ephemeral split** |
| **Module organization** | None | Flat skills | Organized by spec | **Full-stack cohesive modules** |
| **Best for** | Throwaway prototypes | Open-source collaboration | Large team migrations | AI-assisted continuous development |

---

## Documentation Update Rules

Documentation is human-driven. AI never updates docs automatically.

| Trigger | Action |
|---------|--------|
| User says "update docs" | Update relevant local docs |
| User says "note this" | Write to BACKLOG.md |
| User says "clean up docs" | Consolidate local docs + delete completed phase plans |
| User says "update CLAUDE" | Update CLAUDE.md |
| After code split | **Automatically** update INDEX.md (the only mandatory rule) |

---

## Task Status Markers

```
⬜ Pending    🔄 In Progress    ✅ Done    ⏸️ Blocked
```

Tasks are grouped by priority:

- **P0**: Must complete — the phase's core deliverable
- **P1**: Should complete — experience improvements
- **P2**: Can defer — nice to have

---

## FAQ

**Q: How is this different from Context Engineering?**

Context Engineering says "context is a first-class system that needs architecture" — but it only provides principles, not a directory structure. Relay Coding provides a copyable directory structure, document templates, and a reading order. Context Engineering is the theory; Relay Coding is the implementation.

**Q: Do I need to write tests?**

It depends. Pure logic files (validators, matchers, mergers) are worth testing. UI components, browser extension APIs, Shadow DOM injection — smoke testing is more practical than unit tests. Relay Coding doesn't mandate TDD because at AI development speed, rewriting is cheaper than debugging.

**Q: Won't documentation become a burden?**

No. Phase plans (phases/) are ephemeral — delete them when done. Only module docs (INDEX, models, api, pages) are persistent, and they naturally evolve with the module. `stats.sh` enforces line limits to prevent bloat.

**Q: Solo or team use?**

Validated in solo + AI collaboration. The core design (module cohesion + document chain) applies equally to teams — each person owns different modules, and the document chain ensures any person (or any AI session) can pick up work quickly.

**Q: Why "Relay" instead of "Document-Driven"?**

Because the point isn't the documents themselves — it's the **handoff**. Document-Driven Development emphasizes writing docs. Relay Coding emphasizes that document structure enables seamless handoffs between AI sessions. Documents are the means; continuity is the purpose.

---

## Evolution

Relay Coding has been through multiple iterations, currently at v5. Key evolution:

- Free-form docs → structured document chain
- All persistent → persistent / ephemeral separation
- Flat modules → full-stack cohesive modules
- Passive docs → active constraints (line limits + stats.sh)

---

## License

MIT
