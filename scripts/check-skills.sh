#!/usr/bin/env bash
# Check skills/*/SKILL.md for frontmatter, shared-block, and style slips.
# Usage: scripts/check-skills.sh   (exit 1 if anything fails)
set -euo pipefail
export LC_ALL=C.UTF-8
cd "$(dirname "$0")/.."

awk '
function err(msg) { print "FAIL " msg; bad = 1 }
function finish() {
  if (slug == "") return
  if (!named) err(file ": name is not " slug)
  if (!described) err(file ": description must be double-quoted and start with its slot")
}
BEGIN {
  # Shared blocks, and the skills that may append a labeled exception.
  extra["Output Style"] = " "
  extra["Git Sync Rule"] = " orient maintain "
  extra["Question Rule"] = " "
  extra["Resume Rule"] = " execute maintain "
  extra["Reference Format"] = " roadmap "
  extra["Catalog Rule"] = " drive "
}
{ sub(/\r$/, "") }
FNR == 1 {
  finish()
  file = FILENAME; split(file, part, "/"); slug = part[2]
  slugs[++count] = slug
  dashes = named = described = code = 0; head = ""
}
/^---$/ && dashes < 2 { dashes++; next }
dashes < 2 {
  if ($0 == "name: " slug) named = 1
  if ($0 ~ /^description: "[PU][0-9]+: [^"\\]+"$/) described = 1
  next
}
/—/ { err(file ":" FNR ": em-dash") }
/^ *```/ { code = !code; next }
!code && !/^\|/ && length($0) > 72 { err(file ":" FNR ": over 72 characters") }
!code && /^## / { head = substr($0, 4); gap = ""; next }
head in extra {
  if ($0 == "") { gap = gap "\n"; next }
  text[head, slug] = text[head, slug] gap $0 "\n"; gap = ""
}
END {
  finish()
  for (h in extra) {
    # The most common copy is the shared text, so the outlier is named.
    split("", votes); best = ""
    for (i = 1; i <= count; i++) {
      s = slugs[i]
      if ((h, s) in text && !index(extra[h], " " s " "))
        if (++votes[text[h, s]] > votes[best]) best = text[h, s]
    }
    if (best == "") { err("no skill has a \"" h "\" block"); continue }
    for (i = 1; i <= count; i++) {
      s = slugs[i]
      if (!((h, s) in text) || text[h, s] == best) continue
      if (index(extra[h], " " s " ") && index(text[h, s], best) == 1) continue
      err("skills/" s "/SKILL.md: \"" h "\" differs from its siblings")
    }
  }
  if (!bad) print "skills OK: " count
  exit bad
}' skills/*/SKILL.md
