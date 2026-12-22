---
type: regex
target: { source: file, path: .state/execution_plan.md }
match: not_contains
---
- \[[xX]\] `npm test`
