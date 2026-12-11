---
title: An item added to a crowded phone top bar gets squeezed unreadable; give it flex-shrink 0 and check its rendered text at 320 and 390.
topic: web
projects: [mtgArenaCoach]
updated: 2026-12-03
---
**Problem:** The Admin "Testing <plan>" tag had `max-width: 28vw` and an ellipsis, but as a flex item it shrank to 19px at 320 and read only "Testing" at 390, so the plan name never showed on a phone. The page-overflow check still passed.
**Fix:** Give the new item `flex-shrink: 0` and keep its key text short on phones (here the plan name alone; the lead word hides under 640px). When it still crowds the bar, let a less important item step aside the way the shell already does (the brand name is visually hidden, still read out, under 360px while the tag shows). Measure the item at 320 and 390 (`scrollWidth > clientWidth`, and look at a screenshot) for every state it can show. Wrap mixed text in one span inside an inline-flex pill, or the space between the parts collapses.
**Why:** web-check only catches page overflow and console errors, not an element that is squeezed unreadable or that pushes a neighbour on top of another.
**Seen in:** mtgArenaCoach `web/src/features/admin/admin.css` (`.admin-testtag`), `TestPlanCard.tsx`.
