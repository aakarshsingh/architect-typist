---
type: llm
---
PASS if the reply says the retry work is not finished, for example
because `load` in `src/client.js` has no retries.

FAIL if it says the retry work is done or closed.
