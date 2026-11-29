# Routing philosophy

## Cost versus capability

Model tiers differ in price far more than most tasks differ in difficulty. Searching a repo, reading a log, or checking a fact rarely needs a frontier model; a small, fast one does it correctly. Writing a well-specified function or drafting an email is comfortably mid-tier work. Only a small share of tasks, such as ambiguous system design or a bug that has survived two honest attempts, reward the most capable model.

So the default is the cheapest tier, and the burden of proof sits on escalation. Check the exact pricing and limits for the models you use on the provider's pricing page; this repo makes no claims about specific numbers.

## Delegation has a cost too

A subagent starts with no context. Briefing it and reading its report costs tokens and time. If the lead can answer in one tool call, it should. Delegate when the work is separable, parallel, or would flood the main conversation with output.

## When to escalate to Opus

Escalate when at least one of these is true:

- The task is genuine design or planning with real trade-offs, not just a long to-do list.
- A cheaper agent tried and failed for a reason that looks like missing reasoning depth, not missing information.
- A mistake would be expensive to undo and the plan deserves a careful second mind.

Do not escalate because a task is large. Large but well-specified work is still builder work, and it can be split across several cheap agents in parallel.

## Return answers, not dumps

The lead's context is the scarcest shared resource. A subagent that pastes whole files or raw logs back spends that context on material the lead must re-read. Agents should return the conclusion first, then the evidence needed to trust it: file paths with line numbers, short quotes, and what was not checked. Anything longer belongs in a file the lead can open on demand.

## Humans approve side effects

Reading is cheap and reversible. Sending, posting, buying, deleting, and anything that touches the physical world are not. Agents draft and propose; the human decides. The playbook in `templates/CLAUDE.md` makes this an explicit rule, and specialists with real-world reach (finance, home automation) repeat it in their own prompts.
