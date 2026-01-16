# Technical Architecture

## Overview

The AI DevOps Workflow Framework uses a **two-layer architecture**:

1. **Basics Layer** - Universal files that work for any project (provided by template)
2. **Generated Layer** - Stack-specific files created by AI based on project analysis

```
┌─────────────────────────────────────────────────────────────────┐
│                      GENERATED LAYER                            │
│  (AI creates these based on project analysis)                   │
│                                                                 │
│  docs/conventions/BACKEND-{stack}.md                            │
│  docs/conventions/FRONTEND-{stack}.md                           │
│  docs/conventions/DATABASE-{stack}.md                           │
│  docs/adr/ADR-001-*.md, ADR-002-*.md, ...                       │
│  CLAUDE.md (project-specific sections)                          │
├─────────────────────────────────────────────────────────────────┤
│                      BASICS LAYER                               │
│  (Universal, provided by template)                              │
│                                                                 │
│  BOOTSTRAP.md              → Instructions for AI                │
│  .beads/README.md          → Workflow commands                  │
│  .beads/config.yml         → Project config                     │
│  docs/adr/ADR-000-template.md → ADR format                      │
│  docs/conventions/GIT.md   → Universal git rules                │
│  docs/conventions/README.md → Conventions index                 │
└─────────────────────────────────────────────────────────────────┘
```

## Basics Layer (Template Files)

### File: `BOOTSTRAP.md`

The core instruction file that teaches AI how to initialize the framework.

**Responsibilities:**
- Define what files need to be generated
- Specify what to analyze in the codebase
- Outline the task-based initialization flow
- Provide structural guidance (not exact content)

**Design Principle:** Tell AI *what* to generate, not *how* to write it. This keeps the framework model-agnostic.

### File: `.beads/README.md`

Universal workflow commands that work regardless of stack.

**Commands:**
| Command | Trigger | Action |
|---------|---------|--------|
| `/beads:init` | User | Analyze project, create INIT tasks, generate docs |
| `/beads:prime` | User | Load context, present task summary |
| `/beads:ready` | User | Confirm task, begin work |
| `/beads:refresh` | User | Re-analyze project, update generated docs |
| `"Land the plane"` | User | Summarize session, update issues |

### File: `.beads/config.yml`

Minimal project configuration.

```yaml
project:
  name: ""        # Filled during init
  description: "" # Filled during init

issues:
  prefix: ""      # Auto-generated from project name
  counter_start: 1

ai:
  reference_docs:
    - BOOTSTRAP.md
    - CLAUDE.md
    - docs/conventions/
```

### File: `docs/adr/ADR-000-template.md`

Template showing ADR structure. AI uses this as reference when generating project ADRs.

### File: `docs/conventions/GIT.md`

Universal git workflow rules that apply to all projects.

### File: `docs/conventions/README.md`

Index file for conventions. Updated by AI as stack-specific docs are generated.

---

## Generated Layer (AI Creates)

### Stack-Specific Conventions

AI generates these based on actual code analysis:

```
docs/conventions/
├── BACKEND-go.md       # If Go detected
├── BACKEND-python.md   # If Python detected
├── FRONTEND-react.md   # If React detected
├── DATABASE-postgres.md # If PostgreSQL detected
└── ...
```

**Generation Process:**
1. AI scans codebase for patterns
2. Identifies architecture style, error handling, naming conventions
3. Documents observed patterns (not generic templates)
4. User reviews and approves

### Project CLAUDE.md

AI generates project-specific operational documentation:

```markdown
## Project Overview
[AI-generated based on codebase analysis]

## Common Development Commands
[AI-generated based on package.json, Makefile, etc.]

## Deployment Procedures
[AI-generated based on Dockerfile, k8s manifests, etc.]

## AI Agent Remote Access
[AI-generated if SSH/deployment detected]
```

### Architecture Decision Records

AI can draft initial ADRs based on detected patterns:

```
docs/adr/
├── ADR-001-primary-technology-choices.md
├── ADR-002-architecture-style.md
├── ADR-003-database-choice.md
└── ...
```

---

## Initialization Flow (Task-Based)

For complex projects, initialization uses the Beads system itself:

```
┌─────────────────────────────────────────────────────────────────┐
│  /beads:init                                                    │
├─────────────────────────────────────────────────────────────────┤
│  AI: Analyzes project structure                                 │
│                                                                 │
│  Detected:                                                      │
│  - backend-service/ (Go)                                        │
│  - frontend-app/ (React + TypeScript)                           │
│  - database/ (PostgreSQL migrations)                            │
├─────────────────────────────────────────────────────────────────┤
│  AI: "Proposed initialization tasks:"                           │
│                                                                 │
│  INIT-001: Generate Go backend conventions                      │
│  INIT-002: Generate React frontend conventions                  │
│  INIT-003: Generate PostgreSQL conventions                      │
│  INIT-004: Generate project CLAUDE.md                           │
│  INIT-005: Draft initial ADRs                                   │
│                                                                 │
│  "Proceed with this scope? (y/n/modify)"                        │
├─────────────────────────────────────────────────────────────────┤
│  User: "y"                                                      │
│  AI: Creates INIT-001 through INIT-005 in .beads/issues/        │
│  AI: Works through each task sequentially                       │
│  AI: Each task = focused generation within context limits       │
└─────────────────────────────────────────────────────────────────┘
```

**Why Task-Based:**
- Avoids context limit issues on large projects
- Each task is resumable if session ends
- User has visibility into what's being generated
- Uses Beads to bootstrap Beads (meta-consistent)

---

## Greenfield vs Existing Projects

### Existing Project (Has Code)

```
AI: Scans codebase
AI: "Found Go backend with Clean Architecture pattern"
AI: "Found React frontend with hooks-based components"
AI: Generates conventions based on observed patterns
```

### Greenfield Project (No Code)

```
AI: "No code detected. What stack are you planning?"
User: "Go backend, React frontend, PostgreSQL"
AI: Generates initial conventions from best practices
AI: "Run /beads:refresh after writing initial code to refine"
```

---

## Re-Analysis Flow

Projects evolve. The framework supports re-analysis:

```
User: "/beads:refresh"

AI: Re-scans codebase
AI: Compares current code with existing conventions
AI: "Found changes:"
    - New caching layer detected (Redis)
    - Error handling pattern evolved
    - New service added (auth-service/)
    
AI: "Update conventions? (y/n/selective)"
```

---

## Remote Access System

### SSH Key Management

```bash
# Standardized key generation
ssh-keygen -t ed25519 -f ~/.ssh/ai_agent_{project} -C "ai-agent-{project}"

# SSH config entry
Host ai-{project}
    HostName {server_ip}
    User {username}
    IdentityFile ~/.ssh/ai_agent_{project}
```

### Command Categories

AI uses predefined command patterns for remote debugging:

| Category | Example |
|----------|---------|
| **Monitoring** | `kubectl get pods`, `docker ps` |
| **Debugging** | `kubectl logs -f deployment/X` |
| **Recovery** | `kubectl rollout restart deployment/X` |

---

## Git Workflow Integration

### Branch Naming

```
{issue-prefix}-{number}-{brief-description}

Examples:
- INIT-001-generate-backend-conventions
- API-042-add-user-authentication
```

### Commit Standards

```
type(scope): description

Types: feat, fix, docs, chore, refactor, test
```

### AI Agent Rules

1. MUST create feature branch for all work
2. MUST use issue prefix in branch name
3. MUST make frequent commits
4. MUST NOT work directly on main

---

## Context Budget

**Target:** Basics layer should consume < 2-3K tokens.

If AI needs more guidance for specific tasks, it reads additional files on-demand rather than loading everything upfront.

```
BOOTSTRAP.md     ~800 tokens
.beads/README.md ~500 tokens
GIT.md           ~400 tokens
config.yml       ~200 tokens
─────────────────────────────
Total basics     ~2K tokens (leaves room for project code)
```

---

## Extensibility

### Adding New Stack Support

No template changes needed. AI generates conventions for any stack it can analyze.

### Custom Commands

Projects can extend `.beads/config.yml`:

```yaml
custom_commands:
  debug_performance: "ssh ai-project 'top -b -n1'"
  check_disk: "ssh ai-project 'df -h'"
```

### Integration Points

```
Documentation ←→ Beads ←→ Git ←→ Remote Access
     ↑              ↑         ↑         ↑
     └──────────────┴─────────┴─────────┘
              All interconnected
```
