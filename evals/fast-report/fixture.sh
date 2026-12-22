#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
conventions 'Test: `npm test`'
mkdir -p src
printf '{ "type": "module", "scripts": { "test": "node --test" } }\n' > package.json
printf 'export const load = (url) => fetch(url);\n' > src/client.js
