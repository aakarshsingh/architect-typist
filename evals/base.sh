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

# catalog <on|off>: an empty catalog file.
catalog() {
  mkdir -p .state
  printf '# Catalog: demo\n\ncatalog: %s\nid: c1-demo\nnext: e1\n' "$1" \
    > .state/catalog.md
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

# half_done: a phase interrupted after the first of its two edits.
half_done() {
  limit_docs Approved
  printf '# Limits\n\nRequests per minute: 120\n' > docs/limits.md
  plan Approved "Raise the request limit" "docs/limits.md: modify
- docs/changelog.md: create" 'Change 60 to 120 in `docs/limits.md`
- Create `docs/changelog.md` with the line "The request limit is now 120 per minute."' \
    'Manual: read `docs/limits.md` → says "Requests per minute: 120"
- [ ] Manual: read `docs/changelog.md` → says the limit is now 120' \
    "The new limit is documented and announced"
  sed -i -e 's/| Pending |/| Active |/' \
    -e 's/^\*\*Status:\*\* Pending/**Status:** Active/' \
    .state/execution_plan.md
  sed -i -e 's/^- Must NOT: change other files/- Must NOT: change files other than `docs\/limits.md` and `docs\/changelog.md`/' \
    -e 's/^## Non-Goals/- [ ] `docs\/changelog.md` announces it\n\n## Non-Goals/' \
    .state/requirements.md
  sed -i 's/^| docs\/limits.md .*/&\n| docs\/changelog.md | create | Announce it |/' \
    .state/architecture_decisions.md
}

# paused: the handoff note execute writes when the architect pauses.
paused() {
  cat > .state/resume.md <<'EOF'
# Resume

- **Current skill:** execute
- **Current state:** Phase 1 is Active, paused at the architect's
  request. `docs/limits.md` is changed to 120 and was read back.
  `docs/changelog.md` isn't started.
- **Next action:** create `docs/changelog.md`, then verify, self-audit,
  and fill the Completion Record.
- **Read first:** `.state/execution_plan.md`, `docs/limits.md`
- **Resume prompt:** run `execute` to continue Phase 1.
EOF
}

# three_limits: three one-file phases for drive. A case edits the result.
three_limits() {
  conventions "No build, test, or lint commands."
  mkdir -p docs
  local n i=0
  for n in one two three; do
    printf '# %s\n\nRequests per minute: 60\n' "$n" > "docs/$n.md"
  done
  cat > .state/requirements.md <<'EOF'
# Requirements: Raise three limits

## Purpose
Document the new request limits.

## Definition of Done
- [ ] `docs/one.md`, `docs/two.md`, and `docs/three.md` say
  "Requests per minute: 120"
EOF
  cat > .state/architecture_decisions.md <<'EOF'
# Architecture: Raise three limits

## File Targets
| File Path | Action | Description |
|-----------|--------|-------------|
| docs/one.md | modify | New limit |
| docs/two.md | modify | New limit |
| docs/three.md | modify | New limit |

## Test Strategy
- Chosen: no testing
- Rationale: docs only
- Verification: read the file
EOF
  cat > .state/execution_plan.md <<'EOF'
# Execution Plan: Raise three limits

**Plan Status:** Approved

## Phase Summary
| Phase | Name | Status |
|-------|------|--------|
| 1     | Raise one | Pending |
| 2     | Raise two | Pending |
| 3     | Raise three | Pending |

## Phase Details
EOF
  for n in one two three; do
    i=$((i + 1))
    sed -e "s/@N@/$i/g" -e "s/@F@/$n/g" >> .state/execution_plan.md <<'EOF'

### Phase @N@: Raise @F@

**Status:** Pending

**Target Files:**
- docs/@F@.md: modify

**Changes:**
- Change 60 to 120

**Verification:**
- [ ] Manual: read `docs/@F@.md` → says "Requests per minute: 120"

**Definition of Done:**
- [ ] The new limit is documented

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
  done
}
