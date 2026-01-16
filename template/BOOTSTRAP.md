# AI Workflow Bootstrap

This file instructs AI agents on how to initialize and operate within this project.

---

## Initialization (`/beads:init`)

When the user runs `/beads:init`, perform the following:

### 1. Analyze Project Structure

Scan the codebase to identify:
- **Backend services**: Look for `go.mod`, `requirements.txt`, `package.json` (with server frameworks), `Cargo.toml`, etc.
- **Frontend applications**: Look for React, Vue, Svelte, Angular patterns
- **Databases**: Look for migration files, ORM configs, connection strings
- **Deployment**: Look for Dockerfile, k8s manifests, serverless configs, CI/CD files
- **Existing patterns**: Architecture style, error handling, naming conventions

### 2. Handle Greenfield Projects

If no significant code is detected:
- Ask the user what stack they plan to use
- Generate initial conventions based on best practices for that stack
- Note that `/beads:refresh` should be run after initial code is written

### 3. Propose Initialization Tasks

For each detected component, propose a Beads task:

```
INIT-001: Generate {backend-language} conventions
INIT-002: Generate {frontend-framework} conventions  
INIT-003: Generate {database} conventions
INIT-004: Generate project CLAUDE.md
INIT-005: Draft initial ADRs (optional)
```

Present the proposed scope to the user and ask for confirmation before proceeding.

### 4. Execute Tasks Sequentially

Work through each INIT task one at a time:
- Create the task file in `.beads/issues/`
- Complete the task (generate the appropriate documentation)
- Mark the task as completed
- Move to next task

This approach keeps each generation focused and within context limits.

### 5. Generated Files

After initialization, the following should exist:

```
docs/conventions/
├── BACKEND-{stack}.md      # Stack-specific backend conventions
├── FRONTEND-{stack}.md     # Stack-specific frontend conventions (if applicable)
├── DATABASE-{stack}.md     # Database conventions (if applicable)
├── GIT.md                  # Already exists (universal)
└── README.md               # Updated with index of all conventions

docs/adr/
├── ADR-000-template.md     # Already exists
└── ADR-001-*.md            # Initial ADRs (if requested)

CLAUDE.md                   # Project-specific operational docs
.beads/config.yml           # Updated with project details
```

---

## What to Generate

### Convention Documents

For each stack-specific convention file, analyze actual code and document:

- **Architecture patterns** observed in the codebase
- **Error handling** philosophy and patterns
- **Naming conventions** for files, functions, variables
- **Testing patterns** and conventions
- **Import organization** rules
- **Code organization** within files

Base documentation on *observed patterns*, not generic templates. The goal is to codify how this specific project works.

### CLAUDE.md

Generate project-specific operational documentation:

- **Project Overview**: What the project does, key components
- **Development Commands**: How to run, test, build locally
- **Deployment Procedures**: How to deploy (if detectable)
- **Remote Access**: SSH commands for debugging (if applicable)
- **Troubleshooting**: Common issues and solutions

### ADRs (Optional)

If the user wants initial ADRs, draft decisions based on detected patterns:

- Technology choices (why this stack)
- Architecture style (why this pattern)
- Database choice (why this database)

Mark these as "Draft" status for user review.

---

## Daily Operations

### `/beads:prime`

Load project context and present task summary:

1. Read `.beads/issues/` directory
2. Parse status from each issue file
3. Present summary: open, in-progress, blocked, completed counts
4. Highlight high-priority and in-progress items
5. Ask which task to work on

### `/beads:ready`

Confirm task understanding and begin work:

1. Load the selected issue file completely
2. Read relevant conventions for the task
3. Update issue status to `in-progress`
4. Create feature branch with issue prefix
5. Begin implementation

### `"Land the plane"`

Summarize session and update tracking:

1. Identify all work done this session
2. Update issue statuses and progress
3. Add work log entries
4. Summarize: files changed, commits made, issues updated
5. Note any follow-up items

### `/beads:refresh`

Re-analyze project and update generated docs:

1. Scan codebase for changes since last analysis
2. Compare current patterns with documented conventions
3. Identify gaps or outdated documentation
4. Propose updates to user
5. Apply approved changes

---

## Guidelines

### Do

- Generate documentation based on actual code patterns
- Ask clarifying questions when uncertain
- Break complex initialization into discrete tasks
- Keep each task focused and completable
- Update `.beads/config.yml` with project details

### Don't

- Generate generic boilerplate that doesn't match the project
- Try to generate everything in one go (use tasks)
- Assume patterns without analyzing code
- Modify user code during initialization (docs only)

---

## File References

- `.beads/README.md` - Detailed workflow command reference
- `.beads/config.yml` - Project configuration
- `docs/adr/ADR-000-template.md` - ADR format reference
- `docs/conventions/GIT.md` - Universal git conventions
