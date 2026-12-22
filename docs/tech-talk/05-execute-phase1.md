# P5 execute: Phase 1 (Discount System)

> New session. Agent reads `.state/`, confirms `Plan Status: Approved`,
> finds Phase 1 Pending.

## Pre-Flight

Baseline check first: `npm start` builds clean, both servers up.

Agent reads all 5 target files silently. Confirms:

- Split.jsx: 15 lines, basic per-person cards with share bars
- Output.jsx: summary table, WhatsApp copy, image export
- App.jsx: sessionData with splitData passed via onConfirm
- Money is paise throughout (confirmed from calcLib.js import)

No assumption violations. Phase marked **Active** in the phase and
the Phase Summary table.

Then it says what it's about to do, and carries on without waiting:

> Running Phase 1, Discount System. I'll change Split.jsx, Output.jsx,
> their CSS files, and App.jsx, then verify with `npm start` and your
> manual checks.

## Implementation

### Split.jsx (+245 lines)

Three discount inputs with mutual exclusion:

```jsx
// User types in one field -> other two clear
const handleDiscountChange = (field, value) => {
  if (field === 'pct') {
    setDiscountPct(value);
    setDiscountFlat('');
    setFinalAmount('');
  } else if (field === 'flat') {
    setDiscountFlat(value);
    setDiscountPct('');
    setFinalAmount('');
  } else {
    setFinalAmount(value);
    setDiscountPct('');
    setDiscountFlat('');
  }
  setApplied(false);  // Reset applied state
};
```

Apply button locks the active field, computes the other two:

```jsx
const handleApply = () => {
  let discountPaise;
  if (discountPct) {
    discountPaise = Math.round(preTotalPaise * parseFloat(discountPct) / 100);
  } else if (discountFlat) {
    discountPaise = Math.round(parseFloat(discountFlat) * 100);
  } else if (finalAmount) {
    discountPaise = preTotalPaise - Math.round(parseFloat(finalAmount) * 100);
  }
  discountPaise = Math.max(0, Math.min(discountPaise, preTotalPaise));
  setComputedDiscount(discountPaise);
  setApplied(true);
};
```

Proportional distribution using largest-remainder:

```javascript
const distributeDiscount = (people, discountPaise, preTotalPaise) => {
  if (preTotalPaise <= 0) return people.map(() => 0);
  const raw = people.map(p => (p.totalPaise / preTotalPaise) * discountPaise);
  const floored = raw.map(Math.floor);
  let remainder = discountPaise - floored.reduce((a, b) => a + b, 0);
  const indexed = raw.map((r, i) => ({ i, frac: r - floored[i] }));
  indexed.sort((a, b) => b.frac - a.frac);
  for (let j = 0; j < remainder; j++) floored[indexed[j].i]++;
  return floored;
};
```

### Output.jsx (+133 lines)

Discount display with strikethrough:

```jsx
{discount && discount.amount > 0 && (
  <>
    <span className={styles.originalAmount}>
      Rs {Math.round(person.totalPaise / 100)}
    </span>
    <span className={styles.discountedAmount}>
      Rs {Math.round((person.totalPaise - person.discountPaise) / 100)}
    </span>
  </>
)}
```

Export JSON button:

```jsx
const handleExportJSON = () => {
  const blob = new Blob([JSON.stringify(sessionPayload, null, 2)],
    { type: 'application/json' });
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = `${establishment}-${date}.json`;
  a.click();
  URL.revokeObjectURL(url);
};
```

### App.jsx (+19 lines)

Load session reconstructs discount:

```jsx
const loadSession = (session) => {
  // ... existing restore logic ...
  if (session.discount) {
    setSessionData(prev => ({
      ...prev,
      splitDiscount: {
        amount: session.discount.amount,
        pct: session.discount.pct || null,
        applied: true
      }
    }));
  }
};
```

## Verify

The automated check runs first:

```text
$ npm start
client: compiled successfully on :3000
server: listening on :3001
```

Then the `Manual:` checks. One can be confirmed from the code, so the
agent checks it directly:

```text
Manual: clear discount, verify all fields reset
  → handleClear sets amount, pct, and final to null, Split.jsx:74
```

The other seven need a browser. The agent hands them over and stops:

```text
7 manual checks need you in the browser:
1. Enter 10% discount, Apply → flat amount computed
2. Enter flat discount, Apply → percentage computed
3. Enter final amount, Apply → discount computed
4. Proceed to Output → strikethrough and discount row shown
5. Copy WhatsApp text → discount line present
6. Export JSON → file downloads with the discount object
7. Save, reload from history → discount restored

Reply "passed", or name the ones that failed.
```

Architect: "All passed." The agent ticks all 9 Verification items
and the 5 phase Definition of Done items, each with its evidence.

## Near-Divergence

During self-audit, the agent discovered the PDF preview width issue:

```
NEAR-DIVERGENCE in Phase 1.

The PDF preview iframe on Review takes 50% width via CSS grid.
With the existing Effective column, the table's rightmost columns
(remove button) are pushed off-screen on viewports under 1200px.

This existed before our changes but becomes more visible with
discount amounts flowing through. The Effective column matters
more now.

This is a Review.jsx issue. Review.jsx is NOT in Phase 1's target
files.

Assessment: cosmetic, does not block discount functionality.
Recommendation: defer to Phase 3 which already touches Review.jsx.
Do not fix here.
```

Architect response: "Good catch. Fix it in Phase 3."

## Self-Audit

```
- [x] Only target files touched: git diff --name-only lists 5 of 5
- [x] No public-facing changes beyond the plan
- [x] Matches conventions.md: paise integers, camelCase, CSS Modules
- [x] No hardcoded secrets: diff contains no keys or tokens
- [x] No sensitive data in logs: no new console output
- [x] Input validated: discount >= 0, clamped to total, Split.jsx:61
- [x] Division by zero guarded in distribution, Split.jsx:88
- [x] pdf-lib not added, that's Phase 2: package.json unchanged
- [x] Build passes clean: npm start, both servers up
- [x] Changes are minimum necessary: no edits beyond the plan
```

## Completion Record

```
Phase 1 COMPLETED: Discount System

Implementation notes:
- Three discount modes with mutual exclusion on keystroke
- Apply/Clear model with computed read-only grey fields
- Largest-remainder for exact paise allocation
- Export JSON reuses save payload structure

Self-audit evidence: recorded inline in the checklist

Deviations from plan: none

Field notes:
- PDF preview iframe on Review squeezes table (deferred to Phase 3)
```

Conventions updated:

```
## Field Notes
- Review: PDF preview iframe takes 50% width, squeezes table on
  narrow viewports. Image preview does not have this issue.
```

## Completion Report

```
Phase 1 COMPLETED: Discount System
Files staged: Split.jsx, Split.module.css, Output.jsx,
              Output.module.css, App.jsx
Tests: skipped, test strategy is no testing
Field notes: 1
Next phase: Phase 2 (PDF Page Selection)
```
