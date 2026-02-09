---
name: debug_issue
description: Run a strict 5-step debugging protocol (Isolate -> Reproduce -> Log -> Fix -> Verify) for any bug.
---

# Debug Issue

Use this skill to systematically debug any issue using a structured 5-step protocol.

## Inputs
*   **Issue**: Description of the bug or unexpected behavior.
*   **File/Area**: (Optional) Where the issue is suspected.

## Workflow

### Step 1: Isolate
Narrow down the problem area:
*   What file(s) are involved?
*   What changed recently that could have caused this?
*   Use `grep_search` and `view_file` to locate the relevant code.

### Step 2: Reproduce
Confirm the bug exists:
*   Check browser console, terminal output, or test results.
*   Identify the exact steps or inputs that trigger the bug.
*   If it can't be reproduced, check for environment-specific issues.

### Step 3: Log & Analyze
Understand the root cause:
*   Add targeted logging if needed (not shotgun `console.log` everywhere).
*   Read error messages completely — don't skip stack traces.
*   Classify the root cause:
    *   Off-by-one error?
    *   Missing null/undefined check?
    *   Race condition or timing issue?
    *   Typo or wrong variable reference?
    *   State mutation side effect?

### Step 4: Fix
Apply the minimal, targeted fix:
*   Fix only the root cause — don't refactor unrelated code.
*   Follow the project's code style guide.
*   If the fix touches more than 3 files, pause and create a plan first.

### Step 5: Verify
Confirm the fix works and nothing else broke:
*   Reproduce the original steps — bug should be gone.
*   Run tests if they exist (`npm test`, `./gradlew test`, etc.).
*   Check for console errors/warnings.
*   Look for regressions in related functionality.

## Output Format

**Bug**: [1-line description]
**Root Cause**: [Why it happened]
**Fix**: [What was changed]
**Files Modified**: [List]
**Verified**: ✅ / ❌
