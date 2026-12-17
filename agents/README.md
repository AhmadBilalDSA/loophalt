# Loophalt Agent

An agent layer on top of **Loophalt**, the zero-dependency static
security scanner ([github.com/loophalt/loophalt](https://github.com/loophalt/loophalt)).

The scanner finds vulnerabilities. The agent runs the workflow around
it:

```
scan  →  triage by priority (P1–P4)  →  explain  →  fix-first action plan
```

It executes the scanner as a subprocess, reads its JSON report, groups
findings by priority band and severity, and prints a "Fix first" plan
built from the scanner's own why-it-matters and fix text. Optionally it
writes the same triage as a Markdown report.

**Honesty note:** this is an orchestration layer, not a language
model. By default explanations are the scanner's built-in,
human-written rule text — deterministic and fully offline. Set
`LOOPHALT_LLM_KEY` to enable the LLM plug-in in `explain_finding()`:
it asks an OpenAI-compatible chat-completions endpoint
(`LOOPHALT_LLM_BASE_URL`, default `https://api.openai.com/v1`;
`LOOPHALT_LLM_MODEL`, default `gpt-4o-mini`;
`LOOPHALT_LLM_TIMEOUT`, default 30 seconds) to explain each P1/P2
finding, sending only that finding's rule_id / why / snippet / taint
data — nothing else from the scanned codebase, and the key is never
logged or printed. The endpoint must be https (plain http is accepted
only for a loopback provider such as a local model server). LLM text
is labelled `(LLM)`; on any error, timeout, or non-200 response the
built-in text is used instead, so nothing here ever fakes an AI call
and the output always says which source produced each explanation.

## Run it

Zero dependencies — Python 3.8+ standard library only. Point it at any
file or directory:

```bash
# 1. Scan a project and get the fix-first plan in the terminal
python3 loophalt_agent.py ./my-project

# 2. Same scan, plus a Markdown triage report for the team / a ticket
python3 loophalt_agent.py ./my-project --report triage.md

# 3. Ask for one rule's full write-up (relayed from the scanner)
python3 loophalt_agent.py --explain SQLI001
```

If `loophalt.py` is not next to the agent, it falls back to
`~/workspace/loophalt-build/loophalt.py`; override either with
`--scanner /path/to/loophalt.py`. Add `--severity high` to only
consider serious findings.

Exit code mirrors the scanner: `1` when any critical/high finding
survives, `0` when clean at that level, `2` when the agent itself
could not run the scan.

## How it relates to the other Loophalt agent surfaces

Loophalt already ships two agent integrations; this is the third,
complementary one:

| Piece | What it is | Use it when |
|---|---|---|
| **This agent** (`loophalt_agent.py`) | A standalone CLI that runs a scan end-to-end and produces a triage plan/report | You (or a script/CI step) want a finished, prioritised action plan from one command |
| **MCP server** (`loophalt_mcp.py`, in the scanner repo) | Exposes `scan`, `explain_rule`, `list_rules` as MCP tools over stdio | A coding agent (Claude Code, Cursor) should drive scans itself, step by step, inside a session |
| **Agent skill** (`skills/loophalt-security-scan/`, in the scanner repo) | A written workflow (SKILL.md + REFERENCE.md) teaching an agent the full scan → fix → re-scan loop | You want the agent to also *fix* findings and prove each fix with a re-scan |

`AGENT.md` in this folder is the bridge: a ready-made agent definition
an MCP-capable client can adopt — it uses the MCP tools for scanning
and this agent's triage order (P1 first, cite rule IDs, ask before
applying fixes).

## Roadmap

- **Auto-fix PRs** — for rules with mechanical fixes, apply the fix on
  a branch, re-scan to prove the finding is gone, and open a PR with
  the before/after scan evidence. Human approval stays in the loop;
  the agent never merges its own fixes.
- **Baseline awareness** — respect the scanner's `--baseline` /
  `.loophalt.json` so the plan only surfaces *new* findings on
  repeat runs.
- **Diff mode** — pass `--diff <ref>` through for PR-scoped triage.
