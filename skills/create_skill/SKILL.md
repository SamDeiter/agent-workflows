---
name: create_skill
description: Interactively build a new Antigravity skill with SKILL.md and optional slash command workflow.
---

# Create Skill

Use this skill to define a new capability for Antigravity.

## Inputs
*   **Skill Name**: The name of the skill (snake_case).
*   **Description**: A short, action-oriented summary of what the skill does.
*   **Instructions**: The core logic or checklist for the skill.

## Workflow

### 1. Design & Strategy
Before creating files, determine:
*   **Trigger**: What should invoke this skill? (This becomes the `description` in frontmatter).
*   **Scope**: Global (available everywhere) or project-specific?
    *   *Global*: Install to `~/.gemini/antigravity/skills/`
    *   *Project*: Install to `<project>/.agent/skills/`

### 2. Create Skill Structure
Create the directory at the chosen location:
*   `[skill_name]/SKILL.md` (required)
*   `[skill_name]/scripts/` (optional — executable code)
*   `[skill_name]/references/` (optional — documentation)

### 3. Write `SKILL.md`
*   **Frontmatter**: `name` (snake_case) and `description` (used by the AI router).
*   **Body**: Keep under 500 words. Use progressive disclosure — move long context into `references/`.

```markdown
---
name: [skill_name]
description: [Short action-oriented description]
---

# [Human Readable Title]

## Workflow
1. [Step 1]
2. [Step 2]
...
```

### 4. Register Slash Command (Optional)
Create a workflow trigger at `.agent/workflows/[skill_name].md`:

```markdown
---
description: [Short description]
---
1. Run the [skill_name] skill.
```

### 5. Confirm
Report to the user:
*   Skill created at `[path]`
*   Slash command `/[skill_name]` registered (if applicable)
