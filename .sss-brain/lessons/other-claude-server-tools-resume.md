---
title: With Claude server tools (web search), resume pause_turn unchanged, cap across rounds by not resuming, and never edit tools or system mid-turn.
topic: other
projects: [mtgArenaCoach]
updated: 2026-12-05
---
**Problem:** Adding web search to the Coach: `max_uses` applies per request, so each pause_turn resume could run 3 more searches; lowering it on the resume changes `tools`, which on Opus 5.5 (and Sonnet 5.5, Fable 5.1+, Haiku 5.5) invalidates the bound thinking blocks (a 400 or stale reasoning) and misses the cache.
**Fix:** Resume by re-sending every paused response unchanged as an assistant message (carry `container.id`), tools and system identical. Count `usage.server_tool_use.web_search_requests` across rounds and stop resuming at the cap; sum usage (each round is billed). Give each round the time left in the function's budget with no SDK retries on resumes; on a 400 about the tool, retry once without `tools`. Read only the text after the last tool block.
**Why:** Thinking blocks are bound to the exact prefix; server-tool errors come back as result blocks, not exceptions.
**Seen in:** mtgArenaCoach askCoach (2026-12-05).
