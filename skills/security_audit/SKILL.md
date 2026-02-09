---
name: security_audit
description: Scan codebase for vulnerabilities including leaked secrets, injection risks, and insecure patterns.
---

# Security Audit

Use this skill to perform a comprehensive security scan of the codebase.

## Workflow

### 1. Secret Detection
Scan for leaked API keys, passwords, and tokens:

```bash
grep -rE "(AIza|sk-|api[_-]?key|secret|password|token|PRIVATE_KEY)" --include="*.html" --include="*.js" --include="*.jsx" --include="*.ts" --include="*.tsx" --include="*.json" --include="*.py" --include="*.kt" --include="*.env.example"
```

*   Check `.gitignore` includes `.env`, `.env.local`, and any secret files.
*   Verify `.env.example` contains only placeholders, not real values.

### 2. Injection Risks
*   **SQL Injection**: Search for string concatenation in queries.
*   **XSS**: Search for `innerHTML`, `dangerouslySetInnerHTML`, or unescaped template literals.
*   **eval()**: Search for `eval(`, `Function(`, `setTimeout(string)`.

### 3. Authentication & Authorization
*   Are sensitive routes/endpoints protected?
*   Are Firestore/database security rules in place?
*   Is input validation applied to all user-facing forms?

### 4. Dependency Vulnerabilities
*   Run `npm audit` (JavaScript) or equivalent.
*   Check for outdated packages with known CVEs.

### 5. Data Exposure
*   Are error messages leaking internal details to users?
*   Is sensitive data logged to console in production?
*   Are CORS headers properly configured?

## Output Format

| Category | Status | Findings |
| :--- | :--- | :--- |
| **Secrets** | ✅ / 🔴 | ... |
| **Injection** | ✅ / 🔴 | ... |
| **Auth** | ✅ / ⚠️ | ... |
| **Dependencies** | ✅ / ⚠️ | ... |
| **Data Exposure** | ✅ / ⚠️ | ... |

**Critical Issues**: [List any must-fix items]
**Recommendations**: [List improvements]
