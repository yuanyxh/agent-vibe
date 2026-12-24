#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
exec python3 -I - "$ROOT" "$@" <<'PY'
import datetime
import glob
import os
import re
import sys

if len(sys.argv) < 3:
    print("usage: verify-instantiation.sh <project-dir>")
    sys.exit(2)

REPO = os.path.abspath(sys.argv[1])
ROOT = os.path.abspath(sys.argv[2])
fails, warns = [], []


def fail(path, msg):
    fails.append(f"{path}: {msg}")


def warn(path, msg):
    warns.append(f"{path}: {msg}")


def read(path):
    with open(path, encoding="utf-8") as handle:
        return handle.read()


def rel(path):
    return os.path.relpath(path, ROOT)


def nonempty(path):
    return os.path.isfile(path) and os.path.getsize(path) > 0


def front_matter(text):
    if not text.startswith("---"):
        return ""
    parts = text.split("---", 2)
    return parts[1] if len(parts) > 2 else ""


def check_contract():
    candidates = ["CLAUDE.md", "AGENTS.md", ".cursor/rules/core.mdc"]
    found = [c for c in candidates if os.path.isfile(os.path.join(ROOT, c))]
    if not found:
        fail(".", "missing startup contract (CLAUDE.md / AGENTS.md / .cursor/rules/core.mdc)")
        return
    for name in found:
        path = os.path.join(ROOT, name)
        text = read(path)
        if not text.strip():
            fail(name, "contract is empty")
        lines = text.count("\n") + (0 if text.endswith("\n") else 1)
        if lines > 200:
            fail(name, f"contract is {lines} lines, over the 200-line budget")
        if not any(k in text for k in ("加载", "Loading")) or not any(
            k in text for k in ("验证", "Verification")
        ):
            warn(name, "contract has no Loading or Verification section")
        start = text.find("<!-- core:start -->")
        end = text.find("<!-- core:end -->")
        if start == -1 and end == -1:
            warn(name, "missing core markers; cannot check the 60-line core budget")
        elif start == -1 or end == -1 or end < start:
            fail(name, "core markers are not paired")
        elif text[start:end].count("\n") > 60:
            fail(name, "inline core block exceeds the 60-line budget")


def check_profile():
    path = os.path.join(ROOT, ".agent/profile.yaml")
    if not nonempty(path):
        fail(".agent/profile.yaml", "missing or empty")
        return None
    text = read(path)
    for field in ("name:", "type:", "agent:"):
        if not re.search(rf"(?m)^\s*{re.escape(field)}", text):
            fail(".agent/profile.yaml", f"missing field {field}")
    match = re.search(r"(?m)^seed_version:\s*(\S+)\s*$", text)
    version_file = os.path.join(REPO, "SEEDS_VERSION")
    expected = read(version_file).strip() if os.path.isfile(version_file) else ""
    if not match:
        warn(".agent/profile.yaml", "missing seed_version; cannot upgrade by version")
    elif expected and match.group(1) != expected:
        warn(".agent/profile.yaml", f"seed_version={match.group(1)} is older than {expected}; upgrade required")
    return text


def check_states(profile):
    required = [
        ".agent/status.md",
        ".agent/backlog.md",
        ".agent/upgrades.md",
        ".agent/plans/_template.md",
        ".agent/decisions.md",
        ".agent/lessons.md",
        ".agent/environment.md",
        ".agent/research.md",
        ".agent/memory/README.md",
    ]
    for name in required:
        if not nonempty(os.path.join(ROOT, name)):
            fail(name, "missing or empty")
    if not os.path.isfile(os.path.join(ROOT, ".agent/memory/INDEX.md")):
        warn(".agent/memory/INDEX.md", "missing; long-term memory cannot be indexed by number")
    health = os.path.join(ROOT, ".agent/agent-health.md")
    version = ""
    if profile:
        match = re.search(r"(?m)^seed_version:\s*(\S+)\s*$", profile)
        version = match.group(1) if match else ""
    older = False
    if re.fullmatch(r"\d+\.\d+\.\d+", version):
        older = tuple(int(part) for part in version.split(".")) < (1, 5, 0)
    if not nonempty(health):
        if older:
            warn(".agent/agent-health.md", "missing; upgrade to 1.5.0 adds the health baseline")
        else:
            fail(".agent/agent-health.md", "missing or empty")
    if not os.path.isfile(os.path.join(ROOT, ".agent/.maintenance-state")):
        warn(".agent/.maintenance-state", "missing; maintenance throttling cannot be verified")
    if not nonempty(os.path.join(ROOT, ".agent/rule-constraints.md")):
        if version_at_least(version, (1, 11, 0)):
            fail(".agent/rule-constraints.md", "missing or empty")
        else:
            warn(".agent/rule-constraints.md", "missing; upgrade to 1.11.0 adds the rule constraint registry")


def check_interaction_loop(profile):
    if not profile:
        return
    version = ""
    match = re.search(r"(?m)^seed_version:\s*(\S+)\s*$", profile)
    if match:
        version = match.group(1)
    older = False
    if re.fullmatch(r"\d+\.\d+\.\d+", version):
        older = tuple(int(part) for part in version.split(".")) < (1, 6, 0)
    path = os.path.join(ROOT, ".agent/environment.md")
    if not nonempty(path):
        return
    text = read(path)
    if "## Feedback loop" in text or "## 反馈回路" in text:
        return
    if older:
        warn(".agent/environment.md", "missing feedback loop section; upgrade to 1.6.0 adds it")
    else:
        fail(".agent/environment.md", "missing feedback loop section")


def check_profile_domain(profile):
    if not profile:
        return
    if not re.search(r"(?m)^\s*domain:", profile):
        return
    domains = glob.glob(os.path.join(ROOT, ".agent/domains/*.md"))
    if not domains:
        fail(".agent/domains/", "the profile declares a domain but there is no domain definition file")
    for path in domains:
        if not nonempty(path):
            fail(rel(path), "domain definition is empty")


def check_rules():
    for path in glob.glob(os.path.join(ROOT, ".claude/rules/*.md")):
        text = read(path)
        if "paths:" not in front_matter(text):
            fail(rel(path), "path rule is missing paths")
        if len(text.splitlines()) > 120:
            fail(rel(path), "path rule exceeds the 120-line budget")
    for path in glob.glob(os.path.join(ROOT, ".cursor/rules/*.mdc")):
        text = read(path)
        meta = front_matter(text)
        is_core = os.path.basename(path) == "core.mdc"
        if not is_core and "alwaysApply: true" in meta:
            fail(rel(path), "non-core rule must not use alwaysApply: true")
        if not is_core and "globs:" not in meta and "description:" not in meta:
            fail(rel(path), "path rule is missing globs or description")
    for path in glob.glob(os.path.join(ROOT, ".agent/rules/*.md")):
        if len(read(path).splitlines()) > 120:
            fail(rel(path), "on-demand rule exceeds the 120-line budget")


def check_skills():
    patterns = [
        ".claude/skills/*/SKILL.md",
        ".agents/skills/*/SKILL.md",
        ".agent/skills/*/SKILL.md",
        ".cursor/commands/*.md",
    ]
    found = []
    for pattern in patterns:
        found += glob.glob(os.path.join(ROOT, pattern))
    if not found:
        fail(".", "no triggerable skill files found")
        return
    for path in found:
        text = read(path)
        meta = front_matter(text)
        body = text.split("---", 2)[-1].strip() if meta else text.strip()
        if not body:
            fail(rel(path), "skill body is empty")
        if path.endswith("SKILL.md"):
            for field in ("name:", "description:"):
                if field not in meta:
                    fail(rel(path), f"skill front matter is missing {field}")


def agent_platforms(profile):
    if not profile:
        return []
    match = re.search(r"(?m)^\s+platforms:\s*\[(.*?)\]\s*$", profile)
    if match:
        items = [item.strip().strip("'\"") for item in match.group(1).split(",") if item.strip()]
        if items:
            return items
    block = []
    inside = False
    for line in profile.splitlines():
        if re.match(r"^\s+platforms:\s*$", line):
            inside = True
            continue
        if not inside:
            continue
        item = re.match(r"^\s+-\s+(.+?)\s*$", line)
        if item:
            block.append(item.group(1).strip("'\""))
        elif line.strip():
            break
    if block:
        return block
    agent = parse_section(profile, "agent")
    return [agent["platform"]] if agent.get("platform") else ["claude-code"]


def version_at_least(version, minimum):
    if not re.fullmatch(r"\d+\.\d+\.\d+", version or ""):
        return False
    return tuple(int(part) for part in version.split(".")) >= minimum


def check_shared_authority(profile):
    if not profile:
        return
    match = re.search(r"(?m)^seed_version:\s*(\S+)\s*$", profile)
    if not version_at_least(match.group(1) if match else "", (1, 8, 0)):
        return
    platforms = agent_platforms(profile)
    canonical = sorted(glob.glob(os.path.join(ROOT, ".agent/skills/*/SKILL.md")))
    if not canonical:
        fail(".agent/skills/", "no canonical skill found for shared authority")
    for path in canonical:
        name = os.path.basename(os.path.dirname(path))
        ref = f".agent/skills/{name}/SKILL.md"
        entries = {
            "claude-code": f".claude/skills/{name}/SKILL.md",
            "cursor": f".cursor/commands/{name}.md",
            "codex": f".agents/skills/{name}/SKILL.md",
        }
        for platform in platforms:
            entry_rel = entries.get(platform)
            if not entry_rel:
                continue
            entry = os.path.join(ROOT, entry_rel)
            if not os.path.isfile(entry):
                fail(entry_rel, f"missing thin {platform} skill entry")
            elif ref not in read(entry):
                fail(entry_rel, f"skill entry does not point to {ref}")
    for base, pattern in ((".claude/rules", "*.md"), (".cursor/rules", "*.mdc")):
        for path in glob.glob(os.path.join(ROOT, base, pattern)):
            name = os.path.splitext(os.path.basename(path))[0]
            if name == "core":
                continue
            canonical_rule = os.path.join(ROOT, f".agent/rules/{name}.md")
            ref = f".agent/rules/{name}.md"
            if not os.path.isfile(canonical_rule):
                fail(rel(path), f"path rule has no canonical source {ref}")
            elif ref not in read(path):
                fail(rel(path), f"path entry does not point to {ref}")
    if len(platforms) > 1 or "generic" in platforms:
        if not nonempty(os.path.join(ROOT, "AGENTS.md")):
            fail("AGENTS.md", "multi-platform projects require a shared AGENTS.md baseline")


def check_metadata():
    files = [os.path.join(ROOT, "CLAUDE.md"), os.path.join(ROOT, "AGENTS.md")]
    files += glob.glob(os.path.join(ROOT, ".claude/skills/*/SKILL.md"))
    files += glob.glob(os.path.join(ROOT, ".agents/skills/*/SKILL.md"))
    files += glob.glob(os.path.join(ROOT, ".agent/skills/*/SKILL.md"))
    files += glob.glob(os.path.join(ROOT, ".agent/rules/*.md"))
    files += glob.glob(os.path.join(ROOT, ".claude/rules/*.md"))
    pattern = re.compile(r"(?m)^(id:\s*seed/|load_via:|grow:|emits:|applies_when:)")
    for path in files:
        if not os.path.isfile(path):
            continue
        if pattern.search(read(path)):
            fail(rel(path), "seed metadata leaked into the target")
    for name in ("CLAUDE.md", "AGENTS.md"):
        path = os.path.join(ROOT, name)
        if not os.path.isfile(path):
            continue
        text = read(path)
        for token in ("{{", "<待填>"):
            if token in text:
                fail(name, f"unresolved placeholder {token}")


def parse_section(text, name):
    values = {}
    inside = False
    for line in text.splitlines():
        if re.match(rf"^{re.escape(name)}:\s*$", line):
            inside = True
            continue
        if not inside:
            continue
        if line and not line.startswith((" ", "\t")):
            break
        match = re.match(r"^\s+([a-z_]+):\s*(.*?)\s*$", line)
        if match:
            values[match.group(1)] = match.group(2).strip().strip("'\"")
    return values


def find_hook(name):
    for base in (".githooks", ".husky", ".git/hooks"):
        path = os.path.join(ROOT, base, name)
        if os.path.isfile(path):
            return path
    return None


def check_dependencies(profile):
    if not profile:
        return
    stack = parse_section(profile, "stack")
    verify = parse_section(profile, "verify")
    manager = stack.get("package_manager", "")
    if manager and manager != "none":
        for key in ("outdated", "audit"):
            if not verify.get(key):
                warn(".agent/profile.yaml", f"package manager declared but verify.{key} is missing")
        lockfile = stack.get("lockfile", "")
        if not lockfile or lockfile == "none":
            warn(".agent/profile.yaml", "stack.lockfile is not declared")
        elif not os.path.isfile(os.path.join(ROOT, lockfile)):
            fail(lockfile, "declared lock file is missing")
    if not verify.get("audit"):
        warn(".agent/profile.yaml", "verify.audit is missing; dependency checks are incomplete")


def check_hooks(profile):
    if not profile:
        return
    delivery = parse_section(profile, "delivery")
    if delivery.get("vcs", "git") == "none":
        return
    hooks = []
    for name in ("pre-commit", "commit-msg"):
        path = find_hook(name)
        if not path:
            fail(f".githooks/{name}", f"missing {name} hook")
            continue
        hooks.append(path)
        if not os.access(path, os.X_OK):
            fail(rel(path), "hook is not executable")
        text = read(path)
        if not text.strip():
            fail(rel(path), "hook is empty")
        if "{{" in text:
            fail(rel(path), "hook contains an unresolved placeholder")
    hook_label = rel(hooks[0]) if hooks else ".githooks/pre-commit"
    enforced = [read(path) for path in hooks]
    for pattern in (
        ".github/workflows/*.yml",
        ".github/workflows/*.yaml",
        ".gitlab-ci.yml",
        "Jenkinsfile",
        "azure-pipelines.yml",
    ):
        for path in glob.glob(os.path.join(ROOT, pattern)):
            enforced.append(read(path))
    haystack = "\n".join(enforced).lower()
    verify = parse_section(profile, "verify")
    quality = parse_section(profile, "quality")
    for key in ("format", "lint"):
        command = verify.get(key, "")
        if not command or command == "none":
            continue
        candidates = [command]
        tool = quality.get(key, "")
        if tool and tool != "none":
            candidates.append(tool)
        if not any(candidate.lower() in haystack for candidate in candidates):
            fail(hook_label, f"hook or CI does not run verify.{key}: {command}")
    git_config = os.path.join(ROOT, ".git/config")
    if hooks and os.path.isfile(git_config):
        config = read(git_config)
        installed = "hooksPath" in config or os.path.isfile(os.path.join(ROOT, ".git/hooks/pre-commit"))
        if not installed:
            warn(hook_label, "hooks exist but core.hooksPath is not confirmed")
    if delivery.get("repo_host") == "github":
        templates = (".github/PULL_REQUEST_TEMPLATE.md", ".github/pull_request_template.md")
        if not any(os.path.isfile(os.path.join(ROOT, name)) for name in templates):
            warn(".github/PULL_REQUEST_TEMPLATE.md", "GitHub project is missing a PR template")


def check_maintenance(profile):
    if not profile:
        return
    agent = parse_section(profile, "agent")
    if agent.get("maintenance_mode", "") != "hook":
        return
    candidates = (
        ".claude/settings.json",
        ".codex/config.toml",
        ".cursor/automations.json",
        ".cursor/settings.json",
    )
    found = [name for name in candidates if os.path.isfile(os.path.join(ROOT, name))]
    if not found:
        warn(".agent/profile.yaml", "maintenance_mode=hook but no platform hook configuration was found")
        return
    for name in found:
        text = read(os.path.join(ROOT, name))
        if "hook" in text.lower() or "maintenance" in text.lower():
            return
    warn(".agent/profile.yaml", "maintenance_mode=hook but the hook configuration does not mention hooks or maintenance")


def table_rows(text, headers):
    lines = text.splitlines()
    rows = []
    i = 0
    while i < len(lines):
        line = lines[i].strip()
        if line.startswith("|"):
            cells = [cell.strip() for cell in line.strip("|").split("|")]
            if cells in headers:
                j = i + 2
                while j < len(lines) and lines[j].strip().startswith("|"):
                    row = [cell.strip() for cell in lines[j].strip().strip("|").split("|")]
                    if len(row) == len(cells):
                        rows.append(row)
                    j += 1
                i = j
                continue
        i += 1
    return rows


CONSTRAINT_HEADERS = (
    ["Rule", "Constraint", "Quality gate", "Verified on"],
    ["规则", "约束", "质量门", "最近验证"],
)
EXCEPTION_HEADERS = (
    ["Rule", "Reason", "Owner", "Review by", "Backlog"],
    ["规则", "理由", "负责人", "复核日期", "待办"],
)
BACKLOG_HEADERS = (
    ["ID", "Item", "Priority and status", "Source and notes"],
    ["编号", "事项", "优先级与状态", "来源与备注"],
)
WATCHLIST_HEADERS = (
    ["Source", "Scope", "Cadence", "Last checked"],
    ["来源", "范围", "检查频率", "上次核对"],
)


def placeholder(cell):
    value = cell.strip()
    return not value or value.startswith("<") or "{{" in value or value in ("YYYY-MM-DD", "YYYYMMDD-NNN")


def valid_date(value):
    if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", value):
        return None
    try:
        return datetime.date.fromisoformat(value)
    except ValueError:
        return None


def check_rule_constraints(profile):
    path = os.path.join(ROOT, ".agent/rule-constraints.md")
    if not nonempty(path) or not profile:
        return
    text = read(path)
    verify = parse_section(profile, "verify")
    today = datetime.date.today()

    def file_at(value):
        if not value or value.startswith("/") or ".." in value.split("/"):
            return None
        return os.path.join(ROOT, value)

    def gate_content(label, rule):
        kind, sep, value = label.partition(":")
        if not sep or kind not in ("verify", "hook", "ci") or not value:
            fail(".agent/rule-constraints.md", f"constraint for {rule} has invalid quality gate: {label}")
            return None
        if kind == "verify":
            command = verify.get(value, "")
            if not command or command == "none":
                fail(".agent/rule-constraints.md", f"constraint for {rule} references missing verify.{value}")
                return None
            return command
        target = file_at(value)
        if not target or not os.path.isfile(target):
            fail(".agent/rule-constraints.md", f"quality gate for {rule} does not exist: {label}")
            return None
        if kind == "hook" and not os.access(target, os.X_OK):
            fail(".agent/rule-constraints.md", f"quality gate hook for {rule} is not executable: {label}")
            return None
        return read(target)

    def constraint_token(label, rule):
        if label.startswith("verify."):
            kind, value = "verify", label.split(".", 1)[1]
        else:
            kind, sep, value = label.partition(":")
            if not sep:
                kind, value = "", ""
        if kind not in ("verify", "script", "hook", "ci") or not value:
            fail(".agent/rule-constraints.md", f"constraint for {rule} uses an unknown format: {label}")
            return None
        if kind == "verify":
            command = verify.get(value, "")
            if not command or command == "none":
                fail(".agent/rule-constraints.md", f"constraint for {rule} references missing verify.{value}")
                return None
            return command
        target = file_at(value)
        if not target or not os.path.isfile(target):
            fail(".agent/rule-constraints.md", f"constraint for {rule} does not exist: {label}")
            return None
        if kind in ("script", "hook") and not os.access(target, os.X_OK):
            fail(".agent/rule-constraints.md", f"constraint for {rule} is not executable: {label}")
            return None
        return os.path.basename(value)

    backlog = {}
    backlog_path = os.path.join(ROOT, ".agent/backlog.md")
    if os.path.isfile(backlog_path):
        for row in table_rows(read(backlog_path), BACKLOG_HEADERS):
            if re.fullmatch(r"todo-\d{8}-\d+", row[0]):
                backlog[row[0]] = row[2].lower()

    constrained, excepted = set(), set()
    for row in table_rows(text, CONSTRAINT_HEADERS):
        rule = row[0]
        if placeholder(rule):
            continue
        constrained.add(rule)
        if any(placeholder(cell) for cell in row):
            fail(".agent/rule-constraints.md", f"constraint entry for {rule} has an empty or placeholder field")
            continue
        token = constraint_token(row[1], rule)
        if token is None:
            continue
        gate = gate_content(row[2], rule)
        if gate is not None and token.lower() not in gate.lower():
            fail(".agent/rule-constraints.md", f"quality gate {row[2]} does not run the constraint for {rule}: {row[1]}")
        verified = valid_date(row[3])
        if not verified:
            fail(".agent/rule-constraints.md", f"constraint for {rule} has invalid Verified on date: {row[3]}")
        elif verified > today:
            fail(".agent/rule-constraints.md", f"constraint for {rule} has a future Verified on date: {row[3]}")

    for row in table_rows(text, EXCEPTION_HEADERS):
        rule = row[0]
        if placeholder(rule):
            continue
        excepted.add(rule)
        if any(placeholder(cell) for cell in row[1:]):
            fail(".agent/rule-constraints.md", f"text-only exception for {rule} has an empty or placeholder field")
            continue
        review = valid_date(row[3])
        if not review:
            fail(".agent/rule-constraints.md", f"text-only exception for {rule} has invalid Review by date: {row[3]}")
        elif review < today:
            fail(".agent/rule-constraints.md", f"text-only exception for {rule} is past its Review by date: {row[3]}")
        item = row[4]
        if item not in backlog:
            fail(".agent/rule-constraints.md", f"text-only exception for {rule} references a missing backlog item: {item}")
        elif any(word in backlog[item] for word in ("done", "dropped", "完成", "放弃")):
            fail(".agent/rule-constraints.md", f"text-only exception for {rule} references a closed backlog item: {item}")

    for rule in sorted(constrained & excepted):
        fail(".agent/rule-constraints.md", f"rule {rule} is listed as both a constraint and a text-only exception")


def check_research(profile):
    if not profile:
        return
    path = os.path.join(ROOT, ".agent/research.md")
    if not nonempty(path):
        return
    version = ""
    match = re.search(r"(?m)^seed_version:\s*(\S+)\s*$", profile)
    if match:
        version = match.group(1)
    agent = parse_section(profile, "agent")
    raw_days = agent.get("research_review_days", "90")
    try:
        days = int(raw_days)
    except ValueError:
        days = 90
        fail(".agent/profile.yaml", f"agent.research_review_days must be an integer: {raw_days}")
    if days <= 0:
        fail(".agent/profile.yaml", f"agent.research_review_days must be positive: {days}")
        days = 90
    dates = []
    for value in re.findall(r"(?:Query date|查询日期)\s*[:：]\s*(\d{4}-\d{2}-\d{2})", read(path), re.I):
        parsed = valid_date(value)
        if parsed:
            dates.append(parsed)
    label = ".agent/research.md"
    if not dates:
        if version_at_least(version, (1, 12, 0)):
            fail(label, "missing query date (Query date or 查询日期: YYYY-MM-DD)")
        else:
            warn(label, "missing machine-readable query date; upgrade to 1.12.0 requires it")
        return
    today = datetime.date.today()
    earliest = min(dates)
    if earliest > today:
        fail(label, f"research query date is in the future: {earliest.isoformat()}")
        return
    age = (today - earliest).days
    if age > days:
        message = f"research brief is stale: query date {earliest.isoformat()} is {age} days old, exceeds {days} days"
        if version_at_least(version, (1, 12, 0)):
            fail(label, message)
        else:
            warn(label, message)


def check_upstream_sources(profile):
    if not profile:
        return
    label = ".agent/upstream-sources.md"
    path = os.path.join(ROOT, label)
    version = ""
    match = re.search(r"(?m)^seed_version:\s*(\S+)\s*$", profile)
    if match:
        version = match.group(1)
    if not nonempty(path):
        if version_at_least(version, (1, 12, 0)):
            fail(label, "missing or empty")
        else:
            warn(label, "missing; upgrade to 1.12.0 adds the upstream source registry")
        return
    text = read(path)
    today = datetime.date.today()
    seen = 0
    for row in table_rows(text, WATCHLIST_HEADERS):
        if placeholder(row[0]):
            continue
        seen += 1
        if any(placeholder(cell) for cell in row):
            fail(label, f"upstream source {row[0]} has an empty or placeholder field")
            continue
        cadence = re.fullmatch(r"(\d+)d", row[2])
        if not cadence or int(cadence.group(1)) <= 0:
            fail(label, f"upstream source {row[0]} has invalid cadence: {row[2]}")
            continue
        checked = valid_date(row[3])
        if not checked:
            fail(label, f"upstream source {row[0]} has invalid Last checked date: {row[3]}")
            continue
        if checked > today:
            fail(label, f"upstream source {row[0]} has a future Last checked date: {row[3]}")
            continue
        next_check = checked + datetime.timedelta(days=int(cadence.group(1)))
        remaining = (next_check - today).days
        if remaining < 0:
            fail(label, f"upstream source check is stale: {row[0]} last checked {row[3]}")
        elif remaining <= 14:
            warn(label, f"upstream source check is due within 14 days: {row[0]}")
    if seen == 0:
        fail(label, "upstream source registry has no tracked rows")


if not os.path.isdir(ROOT):
    print(f"FAIL target directory does not exist: {ROOT}")
    sys.exit(1)

check_contract()
profile = check_profile()
check_states(profile)
check_interaction_loop(profile)
check_profile_domain(profile)
check_rules()
check_skills()
check_shared_authority(profile)
check_metadata()
check_dependencies(profile)
check_hooks(profile)
check_maintenance(profile)
check_rule_constraints(profile)
check_research(profile)
check_upstream_sources(profile)

print(f"checked instantiation {ROOT} | {len(fails)} errors | {len(warns)} warnings")
for line in fails:
    print(f"FAIL {line}")
for line in warns:
    print(f"WARN {line}")
sys.exit(1 if fails else 0)
PY
