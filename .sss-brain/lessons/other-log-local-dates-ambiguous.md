---
title: A log's a/b/yyyy line date is ambiguous: prefer the JSON epoch, settle day/month order per log, and test day-first dates on days 1-12.
topic: other
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** The Arena log parser read every a/b/yyyy with a ≤ 12 as month/day, misdating games on day-first computers.
**Fix:** Use the epoch in the message's JSON when there is one. Otherwise settle the order once per log: a first number above 12 means day-first, a second above 12 month-first, else compare with an epoch from the same moment.
**Why:** Line times follow the computer's locale; US fixtures never test the other order.
**Seen in:** mtgArenaCoach `logTimestamp.ts`.
