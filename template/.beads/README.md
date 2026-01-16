# Beads - AI Task Management System

Beads is a lightweight task management system designed for AI-assisted development. Tasks are stored as markdown files in `.beads/issues/`.

---

## Commands

### `/beads:init`

**Purpose:** Initialize the AI workflow framework for this project.

**Flow:**
1. AI reads `BOOTSTRAP.md` for instructions
2. AI analyzes the codebase structure
3. AI proposes initialization tasks (one per detected stack/component)
4. User confirms or modifies scope
5. AI executes tasks sequentially, generating documentation
6. Framework is ready for use

**When to use:** First time setting up AI workflow on a project.

---

### `/beads:prime`

**Purpose:** Load project context and present current task status.

**Flow:**
1. AI scans `.beads/issues/` directory
2. AI parses front matter from each issue
3. AI presents summary:
   - Total issues by status
   - In-progress items (highest priority)
   - High-priority open items
   - Recently completed items
4. AI asks which task to work on

**Expected Output:**
```
📊 Beads Context Loaded

Issues Summary:
- Total: 8 issues
- Open: 3 (1 high, 2 medium priority)
- In-Progress: 1
- Completed: 4

🔄 In Progress:
- API-007: Add user authentication (60% complete)

⚡ High Priority Open:
- API-003: Add rate limiting

Which issue would you like to work on?
```

---

### `/beads:ready`

**Purpose:** Confirm task understanding and begin work.

**Flow:**
1. AI loads the selected issue completely
2. AI reads relevant documentation:
   - Stack conventions (`docs/conventions/`)
   - Related ADRs (`docs/adr/`)
   - Project commands (`CLAUDE.md`)
3. AI updates issue status to `in-progress`
4. AI creates feature branch: `{prefix}-{number}-{description}`
5. AI confirms understanding and begins work

**Expected Output:**
```
✅ Ready to work on API-007: Add user authentication

Understanding:
- Implement JWT-based auth for API endpoints
- Follow patterns in docs/conventions/BACKEND-go.md
- Related: ADR-004-authentication-method.md

Branch created: api-007-add-user-authentication

Starting implementation...
```

---

### `"Land the plane"`

**Purpose:** Summarize session work and update tracking.

**Trigger:** User says "land the plane" (or similar closing phrase).

**Flow:**
1. AI identifies all in-progress issues worked on
2. AI updates issue files:
   - Progress percentage
   - Work log entries with timestamps
   - Status changes (if completed)
3. AI generates session summary

**Expected Output:**
```
✈️ Landing the Plane - Session Summary

Completed:
- API-007: Add user authentication (100%)
  ✅ Implemented JWT middleware
  ✅ Added login/logout endpoints
  ✅ Wrote unit tests

Files Changed:
- internal/auth/middleware.go (new)
- internal/auth/handler.go (new)
- internal/auth/handler_test.go (new)

Commits:
- feat(auth): add JWT middleware
- feat(auth): implement login endpoint
- test(auth): add handler tests

Issues Updated:
- API-007: status → completed
```

---

### `/beads:refresh`

**Purpose:** Re-analyze project and update generated documentation.

**When to use:**
- After significant code changes
- When patterns have evolved
- Adding new services/components

**Flow:**
1. AI re-scans codebase
2. AI compares current code with documented conventions
3. AI identifies discrepancies or new patterns
4. AI proposes documentation updates
5. User approves changes

---

## Issue File Format

Issues are markdown files in `.beads/issues/` with YAML front matter:

```markdown
---
id: API-007
title: Add user authentication
status: open
priority: high
created: 2024-01-15
labels: [backend, security, feature]
---

## Description

Implement JWT-based authentication for all API endpoints.

## Acceptance Criteria

- [ ] JWT middleware validates tokens on protected routes
- [ ] Login endpoint issues tokens
- [ ] Logout endpoint invalidates tokens
- [ ] Unit tests cover auth logic

## Technical Notes

Follow the auth patterns established in ADR-004.
Use the existing user repository for credential validation.

## Work Log

<!-- AI adds entries here during work -->
```

---

## Status Values

| Status | Meaning |
|--------|---------|
| `open` | Not started |
| `in-progress` | Currently being worked on |
| `in-review` | Work complete, pending review |
| `blocked` | Cannot proceed, waiting on something |
| `completed` | Done |
| `cancelled` | No longer needed |

---

## Priority Values

| Priority | Meaning |
|----------|---------|
| `critical` | Must be done immediately |
| `high` | Should be done soon |
| `medium` | Normal priority |
| `low` | Nice to have |

---

## Branch Naming

AI agents create branches following this pattern:

```
{issue-prefix}-{issue-number}-{brief-description}

Examples:
- api-007-add-user-authentication
- init-001-generate-backend-conventions
- bug-042-fix-memory-leak
```

---

## Tips for Effective Use

1. **Keep issues focused** - One clear objective per issue
2. **Write clear acceptance criteria** - AI uses these to know when done
3. **Add technical notes** - Context helps AI make better decisions
4. **Use labels** - Makes filtering and prioritization easier
5. **Review work logs** - See what AI did in previous sessions
