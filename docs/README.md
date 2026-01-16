# AI DevOps Workflow Framework

## Vision

A **minimal, AI-bootstrapped framework** that enables AI agents to work autonomously on any software project. Instead of heavy templates, the framework provides lightweight "basics" that teach AI agents how to analyze a project and generate tailored documentation.

## Core Principle

> **"What, not How"** - The basics tell AI agents what needs to be done, not specifically how to do it. Each AI model generates documentation in its own style, tailored to the actual project.

## How It Works

```
┌─────────────────────────────────────────────────────────────────┐
│  STEP 1: User initializes project                               │
│  $ npx ai-workflow init   (or download basics manually)         │
│                    ↓                                            │
│  User gets: Universal "basics" files (~5 files)                 │
├─────────────────────────────────────────────────────────────────┤
│  STEP 2: User starts AI session                                 │
│  User: "/beads:init"                                            │
│                    ↓                                            │
│  AI: Reads basics → Analyzes project → Proposes init tasks      │
│  AI: "I found 3 services. Create conventions for each? (y/n)"   │
│  User: "y"                                                      │
├─────────────────────────────────────────────────────────────────┤
│  STEP 3: AI generates stack-specific docs                       │
│  AI works through INIT tasks one by one                         │
│  Each task = one focused generation (stays within context)      │
├─────────────────────────────────────────────────────────────────┤
│  STEP 4: Framework ready                                        │
│  User: "/beads:prime" → AI loads context, ready to work         │
└─────────────────────────────────────────────────────────────────┘
```

## Framework Components

### 1. Documentation System (ADR/SEC/TED)

| Component | Location | Purpose |
|-----------|----------|---------|
| **ADR** (Architecture Decision Records) | `docs/adr/` | Document *why* decisions were made |
| **SEC** (Standards, Examples, Conventions) | `docs/conventions/` | Document *how* code should be written |
| **TED** (Technical Examples & Docs) | `CLAUDE.md` | Document *what* commands to run |

### 2. Task Management System (Beads)

```
.beads/
├── README.md      # AI workflow instructions
├── config.yml     # Project configuration
└── issues/        # Individual tasks in markdown
```

**Workflow Commands:**
- `/beads:init` - Initialize framework, generate stack-specific docs
- `/beads:prime` - Load context, show task summary
- `/beads:ready` - Confirm task understanding, begin work
- `"Land the plane"` - Summarize work, update issues

### 3. Remote Access System

Standardized SSH setup for AI agents to debug production environments.

### 4. Git Workflow Standards

Branch naming, commit conventions, and AI-specific rules.

## What Makes This Different

| Traditional Approach | This Framework |
|---------------------|----------------|
| Heavy templates for each stack | Minimal basics, AI generates the rest |
| Generic boilerplate | Tailored to actual project patterns |
| Manual customization | AI analyzes and adapts |
| One-time setup | Living docs that evolve with project |

## Project Lifecycle Support

```
GREENFIELD (Day 0)
├── AI asks: "What stack are you planning?"
├── Generates initial conventions from best practices
│
ACTIVE DEVELOPMENT (Ongoing)
├── /beads:prime → /beads:ready → work → "Land the plane"
│
RE-ANALYSIS (When needed)
├── /beads:refresh
├── AI: "Found new patterns. Update conventions?"
└── Docs evolve with the codebase
```

## Success Metrics

The framework succeeds when:
- ✅ AI agents become productive within 5 minutes on any enabled project
- ✅ Code quality stays consistent across AI sessions
- ✅ AI can debug production issues remotely without human intervention
- ✅ 80%+ reduction in human intervention for routine tasks

## Repository Structure

```
/docs/          # Framework documentation (you are here)
/template/      # The "basics" files - ready to use
```

## Getting Started

1. Copy `/template/` contents into your project
2. Start an AI session
3. Run `/beads:init`
4. AI will analyze your project and generate stack-specific docs
5. Use `/beads:prime` to start working

---

*This framework enables AI-native development workflows where humans focus on design and AI handles implementation, testing, and operations.*
