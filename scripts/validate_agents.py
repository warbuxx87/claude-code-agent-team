#!/usr/bin/env python3
"""Validate agent definition files under agents/.

Checks that every agents/**/*.md has YAML-style frontmatter with `name`,
`description` and `model` (haiku | sonnet | opus | inherit), and that `name`
matches the filename. Stdlib only. Exits nonzero on any failure.
"""
from __future__ import annotations

import sys
from pathlib import Path

VALID_MODELS = {"haiku", "sonnet", "opus", "inherit"}
REQUIRED = ("name", "description", "model")


def parse_frontmatter(text: str) -> dict[str, str] | None:
    lines = text.splitlines()
    if not lines or lines[0].strip() != "---":
        return None
    fields: dict[str, str] = {}
    for line in lines[1:]:
        if line.strip() == "---":
            return fields
        if ":" in line and not line.startswith((" ", "\t")):
            key, _, value = line.partition(":")
            fields[key.strip()] = value.strip()
    return None  # no closing delimiter


def check(path: Path) -> list[str]:
    fm = parse_frontmatter(path.read_text(encoding="utf-8"))
    if fm is None:
        return ["missing or unterminated frontmatter"]
    errors = [f"missing '{k}'" for k in REQUIRED if not fm.get(k)]
    if fm.get("model") and fm["model"] not in VALID_MODELS:
        errors.append(f"invalid model '{fm['model']}' (expected one of {sorted(VALID_MODELS)})")
    if fm.get("name") and fm["name"] != path.stem:
        errors.append(f"name '{fm['name']}' does not match filename '{path.stem}.md'")
    return errors


def main() -> int:
    root = Path(__file__).resolve().parent.parent / "agents"
    files = sorted(root.rglob("*.md"))
    if not files:
        print(f"no agent files found under {root}", file=sys.stderr)
        return 1
    failed = 0
    for path in files:
        rel = path.relative_to(root.parent)
        errors = check(path)
        if errors:
            failed += 1
            for err in errors:
                print(f"FAIL {rel}: {err}")
        else:
            print(f"ok   {rel}")
    if failed:
        print(f"\n{failed} of {len(files)} file(s) failed", file=sys.stderr)
        return 1
    print(f"\nall {len(files)} agent file(s) valid")
    return 0


if __name__ == "__main__":
    sys.exit(main())
