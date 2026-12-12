---
title: A log line's local date like a/b/yyyy is ambiguous; take a record's time from the epoch in its JSON, settle day/month order per log, and test a day-first date on a day ≤ 12.
topic: other
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** The Arena log parser read every `a/b/yyyy` line time with a ≤ 12 as month/day. Day-first computers (UK, Australia, Europe) got games dated wrong on the 1st–12th.
**Fix:** Prefer the epoch timestamp inside the message's JSON where there is one. For line times, settle the order once per log: a first number above 12 means day-first, a second above 12 means month-first, otherwise compare a line time with an epoch from the same moment. Test both formats on days 1–12.
**Why:** Line times follow the computer's locale; US-format fixtures never test the other order.
**Seen in:** mtgArenaCoach `web/src/core/log/logTimestamp.ts` (2026-12-11 scan).
