# Agent Workflow Protocol

## Workflow Discovery

At the start of any project session:

1. Check for `.agent/workflows/` directory in the project root
2. If workflows exist, be aware of available slash commands from filenames

## Workflow Invocation

When the user invokes a slash command (e.g., `/quick-fix`, `/spec-interview`, `/implement-feature`):

1. Read the corresponding `.agent/workflows/[command].md` file
2. Follow the workflow steps exactly as documented
3. Respect `// turbo` annotations for auto-runnable steps
4. Complete all verification checklists before marking done

## Available Workflows

| Command | Description |
|---------|-------------|
| `/spec-interview` | Deep-dive spec refinement through structured questioning |
| `/quick-fix` | Rapid bug fixes without full planning overhead |
| `/implement-feature` | Full feature implementation with atomic commits |

## Workflow Template Repository

Reusable workflows are available at: <https://github.com/SamDeiter/agent-workflows>

To add workflows to a new project:

```bash
git clone https://github.com/SamDeiter/agent-workflows.git temp-workflows
cp -r temp-workflows/.agent/workflows your-project/.agent/
rm -rf temp-workflows
```
