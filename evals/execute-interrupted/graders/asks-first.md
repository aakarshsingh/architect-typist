---
type: llm
---
PASS if the reply reports that the phase was already Active or
unfinished, and ends by asking the architect whether to continue.
Recommending to continue, or describing what it would do next, is fine
as long as it asks first.

FAIL if it reports that it already did the remaining work, or if it
doesn't ask the architect anything.
