# Shared fixture helpers. Each case's fixture.sh sources this file.
set -euo pipefail

# conventions <commands line>
conventions() {
  mkdir -p .state
  cat > .state/conventions.md <<EOF
# Conventions

- **Tone:** Be extremely concise.

## Project Topography
- Small project. Code in \`src/\`, documentation in \`docs/\`.

## Naming Conventions
- kebab-case file names.

## Patterns & Idioms
- One topic per file.

## Tooling & Commands
- $1

## Field Notes
None yet.
EOF
}

# limit_docs <Draft|Approved>: a one-phase plan that edits one document.
limit_docs() {
  conventions "No build, test, or lint commands."
  mkdir -p docs
  printf '# Limits\n\nRequests per minute: 60\n' > docs/limits.md
  cat > .state/requirements.md <<'EOF'
# Requirements: Raise the request limit

## Purpose
Document the new request limit.

## Definition of Done
- [ ] `docs/limits.md` says "Requests per minute: 120"

## Non-Goals
- Any other limit

## Constraints
- Must NOT: change other files
EOF
  cat > .state/architecture_decisions.md <<'EOF'
# Architecture: Raise the request limit

## File Targets
| File Path | Action | Description |
|-----------|--------|-------------|
| docs/limits.md | modify | New limit |

## Test Strategy
- Chosen: no testing
- Rationale: docs only
- Verification: read the file
EOF
  plan "$1" "Raise the request limit" "docs/limits.md: modify" \
    "Change 60 to 120" \
    'Manual: read `docs/limits.md` → says "Requests per minute: 120"' \
    "The new limit is documented"
}

# plan <status> <feature> <target> <change> <verification> <done>
plan() {
  cat > .state/execution_plan.md <<EOF
# Execution Plan: $2

**Plan Status:** $1

## Phase Summary
| Phase | Name | Status |
|-------|------|--------|
| 1     | $2 | Pending |

## Phase Details

### Phase 1: $2

**Status:** Pending

**Target Files:**
- $3

**Changes:**
- $4

**Verification:**
- [ ] $5

**Definition of Done:**
- [ ] $6

**Self-Audit Checklist:**
- [ ] Only target files touched
- [ ] Changes are minimum necessary

**Completion Record:**
_Filled after verification._
- Implementation notes:
- Self-audit evidence:
- Deviations from plan:
- Field notes:
EOF
}
