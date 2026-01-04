# 🚀 Agent Workflows

Reusable workflow templates for AI-assisted development with Antigravity/Claude Code.

## Installation

Copy the `.agent/workflows/` folder to any project:

```bash
# From your project root
cp -r /path/to/agent-workflows/.agent/workflows .agent/
```

Or clone and copy:

```bash
git clone https://github.com/SamDeiter/agent-workflows.git
cp -r agent-workflows/.agent/workflows your-project/.agent/
```

## Available Workflows

| Workflow | Invoke With | Purpose |
|----------|-------------|---------|
| **spec-interview** | `/spec-interview` | Deep-dive spec refinement through structured questioning |
| **quick-fix** | `/quick-fix` | Rapid bug fixes (skip planning overhead) |
| **implement-feature** | `/implement-feature` | Full feature lifecycle with atomic commits |

## Usage

Just mention the slash command in your prompt:

- "Use /quick-fix for this bug"
- "/spec-interview this feature idea"
- "/implement-feature from the approved spec"

## Requirements

- Antigravity IDE (or any AI coding assistant that supports workflows)
- Project must have `.agent/workflows/` directory

## Customization

Each workflow is a standalone `.md` file. Edit to match your team's conventions:

- Add `// turbo` annotation for auto-runnable steps
- Adjust checklists and verification criteria
- Add project-specific standards references

## License

MIT - Use freely in any project.
