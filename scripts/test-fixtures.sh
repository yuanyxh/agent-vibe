#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
VERIFY="$ROOT/scripts/verify-instantiation.sh"

chmod +x "$ROOT/tests/fixtures/golden/.githooks/pre-commit"
chmod +x "$ROOT/tests/fixtures/golden/.githooks/commit-msg"

if ! "$VERIFY" "$ROOT/tests/fixtures/golden"; then
  echo "FAIL golden fixture did not pass"
  exit 1
fi

if output="$("$VERIFY" "$ROOT/tests/fixtures/broken" 2>&1)"; then
  echo "FAIL broken fixture was accepted"
  echo "$output"
  exit 1
fi

if ! grep -q "missing pre-commit hook" <<<"$output"; then
  echo "FAIL broken fixture did not trigger the missing-hook check"
  echo "$output"
  exit 1
fi

COMMIT_MSG="$ROOT/tests/fixtures/golden/.githooks/commit-msg"
if ! "$COMMIT_MSG" <(printf 'feat(seed): add hook\n'); then
  echo "FAIL commit-msg rejected a valid message"
  exit 1
fi

if "$COMMIT_MSG" <(printf 'update\n') >/dev/null 2>&1; then
  echo "FAIL commit-msg accepted an invalid message"
  exit 1
fi

HOOK="$ROOT/seeds/scaffolds/hooks/agent-maintenance"
chmod +x "$HOOK" "$ROOT/tests/fixtures/golden/.claude/hooks/agent-maintenance.sh"
touch "$ROOT/tests/fixtures/golden/.agent/agent-health.md"

TMP=""
BROKEN_HEALTH=""
BROKEN_LOOP=""
BROKEN_SHARED=""
BROKEN_CONSTRAINTS=""
BROKEN_EXCEPTION=""
BROKEN_RESEARCH=""
BROKEN_UPSTREAM=""
cleanup() {
  for dir in "$TMP" "$BROKEN_HEALTH" "$BROKEN_LOOP" "$BROKEN_SHARED" "$BROKEN_CONSTRAINTS" "$BROKEN_EXCEPTION" "$BROKEN_RESEARCH" "$BROKEN_UPSTREAM"; do
    if [ -n "$dir" ] && [ -d "$dir" ]; then
      mv "$dir" "${dir}.used" 2>/dev/null || true
    fi
  done
}
trap cleanup EXIT

if output="$("$HOOK" --root "$ROOT/tests/fixtures/golden")"; then
  if [ -n "$output" ]; then
    echo "FAIL maintenance hook emitted a reminder for a fresh report"
    exit 1
  fi
else
  echo "FAIL maintenance hook failed on a fresh report"
  exit 1
fi

TMP="$(mktemp -d)"
mkdir -p "$TMP/.agent"
cp "$ROOT/tests/fixtures/golden/.agent/profile.yaml" "$TMP/.agent/profile.yaml"
cp "$ROOT/tests/fixtures/golden/.agent/agent-health.md" "$TMP/.agent/agent-health.md"
touch -t 202001010000 "$TMP/.agent/agent-health.md"

if ! output="$("$HOOK" --root "$TMP")"; then
  echo "FAIL maintenance hook failed on a stale report"
  exit 1
fi
if ! grep -q "older than" <<<"$output"; then
  echo "FAIL maintenance hook did not report a stale report"
  exit 1
fi

mv "$TMP/.agent/agent-health.md" "$TMP/.agent/agent-health.md.moved"
if ! output="$("$HOOK" --root "$TMP")"; then
  echo "FAIL maintenance hook failed on a missing report"
  exit 1
fi
if ! grep -q "missing" <<<"$output"; then
  echo "FAIL maintenance hook did not report a missing report"
  exit 1
fi

BROKEN_HEALTH="$(mktemp -d)"
cp -R "$ROOT/tests/fixtures/golden/." "$BROKEN_HEALTH/"
mv "$BROKEN_HEALTH/.agent/agent-health.md" "$BROKEN_HEALTH/.agent/agent-health.md.moved"
if output="$("$VERIFY" "$BROKEN_HEALTH" 2>&1)"; then
  echo "FAIL missing agent-health.md was accepted"
  exit 1
fi
if ! grep -q "agent-health.md" <<<"$output"; then
  echo "FAIL missing agent-health.md did not trigger the health check"
  exit 1
fi

BROKEN_LOOP="$(mktemp -d)"
cp -R "$ROOT/tests/fixtures/golden/." "$BROKEN_LOOP/"
python3 -I - "$BROKEN_LOOP/.agent/environment.md" <<'PY'
import sys
path = sys.argv[1]
with open(path, encoding="utf-8") as handle:
    text = handle.read()
with open(path, "w", encoding="utf-8") as handle:
    handle.write(text.replace("## Feedback loop", "## Removed loop"))
PY
if output="$("$VERIFY" "$BROKEN_LOOP" 2>&1)"; then
  echo "FAIL missing feedback loop section was accepted"
  exit 1
fi
if ! grep -q "missing feedback loop section" <<<"$output"; then
  echo "FAIL missing feedback loop section did not trigger the loop check"
  exit 1
fi

BROKEN_SHARED="$(mktemp -d)"
cp -R "$ROOT/tests/fixtures/golden/." "$BROKEN_SHARED/"
python3 -I - "$BROKEN_SHARED/.claude/skills/build/SKILL.md" <<'PY'
import sys
path = sys.argv[1]
with open(path, encoding="utf-8") as handle:
    text = handle.read()
with open(path, "w", encoding="utf-8") as handle:
    handle.write(text.replace(".agent/skills/build/SKILL.md", ".agent/skills/missing/SKILL.md"))
PY
if output="$("$VERIFY" "$BROKEN_SHARED" 2>&1)"; then
  echo "FAIL broken shared-authority skill pointer was accepted"
  echo "$output"
  exit 1
fi
if ! grep -q "skill entry does not point to" <<<"$output"; then
  echo "FAIL broken shared-authority pointer did not trigger the shared check"
  exit 1
fi

BROKEN_CONSTRAINTS="$(mktemp -d)"
cp -R "$ROOT/tests/fixtures/golden/." "$BROKEN_CONSTRAINTS/"
python3 -I - "$BROKEN_CONSTRAINTS/.agent/rule-constraints.md" <<'PY'
import sys
path = sys.argv[1]
text = """# Rule Constraints

## Programmatic Constraints

| Rule | Constraint | Quality gate | Verified on |
| --- | --- | --- | --- |
| ENG-01 | script:scripts/missing-check.sh | hook:.githooks/pre-commit | 2026-12-24 |
"""
with open(path, "w", encoding="utf-8") as handle:
    handle.write(text)
PY
if output="$("$VERIFY" "$BROKEN_CONSTRAINTS" 2>&1)"; then
  echo "FAIL missing constraint target was accepted"
  exit 1
fi
if ! grep -q "does not exist" <<<"$output"; then
  echo "FAIL missing constraint target did not trigger the constraint check"
  exit 1
fi

BROKEN_EXCEPTION="$(mktemp -d)"
cp -R "$ROOT/tests/fixtures/golden/." "$BROKEN_EXCEPTION/"
python3 -I - "$BROKEN_EXCEPTION/.agent/rule-constraints.md" <<'PY'
import sys
path = sys.argv[1]
with open(path, encoding="utf-8") as handle:
    text = handle.read()
with open(path, "w", encoding="utf-8") as handle:
    handle.write(text.replace("| 2099-12-31 |", "| 2020-01-01 |"))
PY
if output="$("$VERIFY" "$BROKEN_EXCEPTION" 2>&1)"; then
  echo "FAIL expired text-only exception was accepted"
  exit 1
fi
if ! grep -q "past its Review by date" <<<"$output"; then
  echo "FAIL expired text-only exception did not trigger the exception check"
  exit 1
fi

BROKEN_RESEARCH="$(mktemp -d)"
cp -R "$ROOT/tests/fixtures/golden/." "$BROKEN_RESEARCH/"
python3 -I - "$BROKEN_RESEARCH/.agent/research.md" <<'PY'
import sys
path = sys.argv[1]
with open(path, encoding="utf-8") as handle:
    text = handle.read()
with open(path, "w", encoding="utf-8") as handle:
    handle.write(text.replace("查询日期：2026-12-24", "查询日期：1900-01-01"))
PY
if output="$("$VERIFY" "$BROKEN_RESEARCH" 2>&1)"; then
  echo "FAIL stale research brief was accepted"
  exit 1
fi
if ! grep -q "research brief is stale" <<<"$output"; then
  echo "FAIL stale research brief did not trigger the research check"
  exit 1
fi

BROKEN_UPSTREAM="$(mktemp -d)"
cp -R "$ROOT/tests/fixtures/golden/." "$BROKEN_UPSTREAM/"
python3 -I - "$BROKEN_UPSTREAM/.agent/upstream-sources.md" <<'PY'
import sys
path = sys.argv[1]
with open(path, encoding="utf-8") as handle:
    text = handle.read()
with open(path, "w", encoding="utf-8") as handle:
    handle.write(text.replace("2026-12-24", "1900-01-01"))
PY
if output="$("$VERIFY" "$BROKEN_UPSTREAM" 2>&1)"; then
  echo "FAIL stale upstream source registry was accepted"
  exit 1
fi
if ! grep -q "upstream source check is stale" <<<"$output"; then
  echo "FAIL stale upstream source registry did not trigger the source check"
  exit 1
fi

echo "OK fixtures: golden passes, broken is rejected, shared pointers are checked, commit-msg behaves correctly"
