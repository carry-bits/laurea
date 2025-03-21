# Problem

[Describe the issue, bug, or need that this PR addresses. Include links, Slack threads, screenshots, or any helpful context.]

## Solution

[Explain what was done to solve the problem. Highlight key decisions. Link any relevant Slack or other discussions if helpful.]

## Jira Card

[Place the related Jira card.]

## Screenshots (before/after, if applicable)

[Add visual references if there were UI changes.]

## Additional Notes

[Anything else that might help reviewers or future readers.]

<details>
<summary><b>✅ Code Review Checklist</b></summary>

- [ ] Functionality was tested manually and meets requirements
- [ ] Code is clean and readable
- [ ] Variable, method, and class names are descriptive
- [ ] Each method has a single responsibility (SRP)
- [ ] Code avoids unnecessary repetition (DRY)
- [ ] Code is optimized for performance where possible
- [ ] Validations are correct
- [ ] Queries are efficient and avoid N+1 issues (use of `includes`, `joins`, `pluck`, etc.)
- [ ] Indentation, spacing, and formatting are consistent
- [ ] No leftover comments or dead code
- [ ] No `puts`, `print`, `console.log`, or `debugger` left in the code
- [ ] Errors and exceptions are handled gracefully
- [ ] Error messages are clear and helpful
- [ ] Business logic is correctly placed in models
- [ ] No sensitive data (passwords, tokens, API keys) is exposed in code or logs
- [ ] Seeds file updated (if applicable)
</details>
