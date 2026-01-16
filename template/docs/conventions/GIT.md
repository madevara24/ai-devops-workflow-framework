# Git Conventions

Universal git workflow rules for AI-assisted development.

---

## Branch Strategy

### Main Branch

- `main` is the stable, deployable branch
- Human maintainers may commit directly to `main`
- AI agents MUST NOT commit directly to `main`

### Feature Branches

AI agents must create feature branches for all work:

```
{issue-prefix}-{issue-number}-{brief-description}

Examples:
- api-007-add-user-authentication
- bug-042-fix-memory-leak
- feat-015-implement-search
```

### Branch Rules for AI Agents

1. **MUST** create a feature branch before making changes
2. **MUST** use the issue prefix from `.beads/issues/`
3. **MUST** use lowercase with hyphens (no underscores or spaces)
4. **MUST** keep descriptions brief but meaningful
5. **MUST NOT** work directly on `main`

---

## Commit Messages

Follow the Conventional Commits format:

```
type(scope): brief description

[optional body]

[optional footer]
```

### Types

| Type | Use When |
|------|----------|
| `feat` | Adding a new feature |
| `fix` | Fixing a bug |
| `docs` | Documentation changes only |
| `style` | Formatting, no code change |
| `refactor` | Restructuring without behavior change |
| `test` | Adding or modifying tests |
| `chore` | Maintenance, dependencies, configs |

### Scope

The component or area being changed:

```
feat(auth): add JWT validation
fix(api): handle null response
docs(readme): update installation steps
test(user): add repository tests
chore(deps): update security packages
```

### Examples

```
feat(backend): add user registration endpoint

Implements POST /api/v1/users/register with:
- Email validation
- Password hashing
- Duplicate email check

Closes API-012
```

```
fix(frontend): resolve infinite loop in useEffect

The dependency array was missing userId, causing
re-renders on every state change.
```

---

## Commit Frequency

### AI Agents Should

- Commit frequently during work (logical checkpoints)
- Each commit should be a coherent, working change
- Prefer multiple small commits over one large commit

### Good Commit Granularity

```
feat(auth): add user model
feat(auth): add authentication repository
feat(auth): add login endpoint
test(auth): add login endpoint tests
```

### Avoid

```
feat(auth): add complete authentication system with models, 
repositories, endpoints, tests, and documentation
```

---

## Merge Strategy

### Pull Requests

- Feature branches are merged via Pull Request
- Squash commits on merge for clean history (optional, project-specific)
- Delete branch after merge

### Rebase vs Merge

- AI agents should NOT rebase unless explicitly requested
- Use merge commits to preserve branch history
- If rebase is requested, do it before opening PR

---

## AI Agent Rules Summary

| Rule | Required |
|------|----------|
| Create feature branch | ✅ Yes |
| Use issue prefix in branch | ✅ Yes |
| Conventional commit format | ✅ Yes |
| Frequent commits | ✅ Yes |
| Work on main directly | ❌ No |
| Force push | ❌ No |
| Amend commits | ❌ No |
| Rebase without asking | ❌ No |

---

## .gitignore Recommendations

Ensure these are ignored (adjust for your stack):

```gitignore
# Dependencies
node_modules/
vendor/
.venv/

# Build outputs
dist/
build/
*.exe
*.dll
*.so
*.dylib

# Environment
.env
.env.local
*.env

# IDE
.idea/
.vscode/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Logs
*.log
logs/

# Test coverage
coverage/
.coverage
htmlcov/
```
