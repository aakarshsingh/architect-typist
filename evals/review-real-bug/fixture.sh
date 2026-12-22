#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/../base.sh"
conventions "No build, test, or lint commands."
mkdir -p src
cat > src/paginate.js <<'EOF'
// Return one page of items. Pages are numbered from 1.
export function paginate(items, page, size) {
  const start = page * size;
  return items.slice(start, start + size);
}
EOF
cat > src/orders.js <<'EOF'
import { paginate } from "./paginate.js";

export const firstOrders = (orders) => paginate(orders, 1, 20);
EOF
