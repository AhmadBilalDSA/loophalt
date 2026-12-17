- **LLM plug-in implemented in the agent (fixes #1160)** — with
  `LOOPHALT_LLM_KEY` set, `agents/loophalt_agent.py` asks an
  OpenAI-compatible endpoint (`LOOPHALT_LLM_BASE_URL` /
  `LOOPHALT_LLM_MODEL`, stdlib `urllib` only) to explain each P1/P2
  finding from its rule_id / why / snippet / taint data only; LLM text
  is labelled `(LLM)`, the key is never printed, non-https remote
  endpoints are refused, and any error or timeout falls back silently
  to the scanner's built-in text. Mocked-HTTP selftests cover the
  success, failure, and no-key paths.
