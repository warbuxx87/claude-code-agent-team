# Contributing

Thanks for helping. The bar is small: keep agents focused, cheap, and honest.

1. Add your agent as `agents/<name>.md` (or `agents/specialists/<name>.md` if it needs external tools or MCP servers).
2. Frontmatter must include `name` (matches the filename), `description`, and `model` (`haiku`, `sonnet`, `opus`, or `inherit`). Add `tools` to restrict access where you can.
3. Run `python3 scripts/validate_agents.py` and, if you touch `install.sh`, `shellcheck install.sh`.
4. Update the routing table in `README.md` and `templates/CLAUDE.md`.
5. Keep content generic: no personal names, emails, hostnames, IPs, or paths from your own machine.

Prefer the cheapest model that does the job well, and explain in your PR why a more expensive one is needed if you pick it.
