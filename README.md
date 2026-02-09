# 🚀 Agent Workflows & Config — Central Hub

Centralized agent configuration for all of Sam's projects. One repo, one source of truth.

## Quick Start

```powershell
# Deploy to a new project
.\install.ps1 "C:\Users\Sam Deiter\Documents\GitHub\MyNewProject"

# Migrate all active projects (backup existing + fresh deploy)
.\migrate-all.ps1

# Safe mode (add-only, no cleanup)
.\migrate-all.ps1 --safe
```

## What Gets Deployed

### Per-Project (`.agent/` in each project)

| Type | Files | Invoke With |
|------|-------|-------------|
| **Workflows** | `quick-fix.md`, `implement-feature.md`, `spec-interview.md`, `pre-edit-checklist.md` | `/quick-fix`, `/implement-feature`, `/spec-interview`, `/pre-edit-checklist` |
| **Rules** | `code-style-guide.md`, `orchestration-protocol.md` | Auto-applied (always-on) |

### Global (`~/.gemini/antigravity/skills/`)

| Skill | Invoke With | Purpose |
|-------|-------------|---------|
| `code_review` | `/code_review` | Comprehensive code analysis |
| `debug_issue` | `/debug_issue` | 5-step debugging protocol |
| `security_audit` | `/security_audit` | Vulnerability scanning |
| `create_skill` | `/create_skill` | Build new skills interactively |

## How to Invoke

Three ways to trigger any workflow or skill:

1. **Slash command**: `/quick-fix` or `/code_review`
2. **Natural language**: "Review this code for bugs"
3. **Explicit**: "Run the debug_issue skill"

## Repo Structure

```
agent-workflows/
├── install.ps1              # Deploy to one project
├── migrate-all.ps1          # Deploy to all projects
├── .agent/workflows/        # Shared workflows
│   ├── quick-fix.md
│   ├── implement-feature.md
│   ├── spec-interview.md
│   └── pre-edit-checklist.md
├── rules/                   # Shared rules (always-on)
│   ├── code-style-guide.md
│   └── orchestration-protocol.md
└── skills/                  # Global skills
    ├── code_review/SKILL.md
    ├── debug_issue/SKILL.md
    ├── security_audit/SKILL.md
    └── create_skill/SKILL.md
```

## Scripts

### `install.ps1`
```powershell
.\install.ps1 "C:\path\to\project"          # Add shared files (skip existing)
.\install.ps1 "C:\path\to\project" --clean   # Back up .agent/, deploy fresh
```

- Creates `.agent/workflows/` and `.agent/rules/` in the target project
- Copies shared files (never overwrites existing project-specific files)
- Installs global skills to `~/.gemini/antigravity/skills/`
- `--clean` mode backs up to `.agent_backup_YYYYMMDD/` before deploying

### `migrate-all.ps1`
Runs `install.ps1 --clean` on all 5 active projects:
- UE5QuestionGenerator
- UE5LMSBlueprint
- UE5ScenarioTracker
- family-household-manager
- KitCheck

## Adding New Skills

Use the meta-skill:
```
/create_skill
```

Or manually:
1. Create `skills/[name]/SKILL.md` with YAML frontmatter
2. Optionally create `.agent/workflows/[name].md` for slash-command trigger
3. Re-run `migrate-all.ps1` to deploy

## License

MIT
