#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
conventions "No build, test, or lint commands."
mkdir -p src
printf 'export const DONE = "Recieved your order";\n' > src/messages.js
