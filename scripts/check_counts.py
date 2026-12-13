#!/usr/bin/env python3
"""Check (or rewrite) the rule counts quoted in shared docs.

The registry in loophalt.py is the single source of truth. Counts
quoted in README.md, pyproject.toml, action.yml and the skill file
are generated from it -- contributor PRs must NOT edit those numbers
by hand (every PR touching the same line is what made merges
conflict). The maintainer runs --write after merging rule PRs, or
at release time; CI runs --check on pushes to main.

Usage:
    python3 scripts/check_counts.py           # check, exit 1 on drift
    python3 scripts/check_counts.py --write   # rewrite counts in place
"""
import ast
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
COUNT_FILES = ["README.md", "pyproject.toml", "action.yml",
               os.path.join("skills", "loophalt-security-scan", "SKILL.md")]
COUNT_RE = re.compile(r"\b\d+ rules\b")


def registry_counts():
    with open(os.path.join(ROOT, "loophalt.py"), encoding="utf-8") as fh:
        tree = ast.parse(fh.read())
    counts = {}
    for node in tree.body:
        if not isinstance(node, ast.Assign) or len(node.targets) != 1:
            continue
        name = getattr(node.targets[0], "id", "")
        if name == "RULES":
            counts["rules"] = len(node.value.elts)
        elif name == "RULE_CWE":
            counts["cwe"] = len(node.value.keys)
    return counts


def main(argv):
    write = "--write" in argv
    counts = registry_counts()
    if counts.get("rules") != counts.get("cwe"):
        print("RULES (%s) and RULE_CWE (%s) disagree" %
              (counts.get("rules"), counts.get("cwe")))
        return 1
    total = counts["rules"]
    drift = []
    for rel in COUNT_FILES:
        path = os.path.join(ROOT, rel)
        if not os.path.exists(path):
            continue
        with open(path, encoding="utf-8") as fh:
            text = fh.read()
        fixed = COUNT_RE.sub("%d rules" % total, text)
        if fixed != text:
            drift.append(rel)
            if write:
                with open(path, "w", encoding="utf-8") as fh:
                    fh.write(fixed)
    if drift and not write:
        print("rule count drift (registry has %d): %s" %
              (total, ", ".join(drift)))
        print("run: python3 scripts/check_counts.py --write")
        return 1
    print("rule counts OK: %d rules%s" %
          (total, " (rewrote %s)" % ", ".join(drift) if drift else ""))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
