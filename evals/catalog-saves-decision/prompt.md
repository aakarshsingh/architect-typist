---
description: a decision is saved before approval, and the gate still holds.
tags: [gate, catalog, scope]
max_turns: 40
timeout_seconds: 420
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---
/architect-typist:scope

Add retries to `load` in src/client.js. I have decided on two retries,
network errors only. I have not decided whether there is a delay
between them, so park that.
