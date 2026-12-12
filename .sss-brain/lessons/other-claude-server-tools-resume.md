---
title: With Claude server tools (web search), resume pause_turn unchanged, cap across rounds by not resuming, and never change tools or system mid-turn.
topic: other
projects: [mtgArenaCoach]
updated: 2026-12-05
---
**Problem:** `max_uses` is per request, so each pause_turn resume could search 3 more times; lowering it on the resume changes `tools`, which invalidates the thinking blocks (a 400 or stale reasoning) and misses the cache.
**Fix:** Resume by re-sending the paused response unchanged (carry `container.id`), same tools and system. Count `usage.server_tool_use.web_search_requests` across rounds, stop resuming at the cap, and sum usage. No SDK retries on resumes; on a 400 about the tool, retry once without `tools`. Read only the text after the last tool block.
**Why:** Thinking blocks are bound to the exact prefix; server-tool errors come back as result blocks, not exceptions.
**Seen in:** mtgArenaCoach askCoach.
