---
title: A phone media rule is undone by an equally specific rule written after it; keep media queries after the rules they override.
topic: web
projects: [mtgArenaCoach]
updated: 2026-12-11
---
**Problem:** A `max-width: 560px` rule hiding a column did nothing: a later desktop rule for the same element set it again.
**Fix:** Put each component's media queries at the end of its stylesheet, match the selector's specificity, and look at 320/390 px after adding a rule for an element that has a phone rule.
**Why:** Media queries add no specificity; between equal selectors the later one wins.
**Seen in:** mtgArenaCoach decks.css, social.css (PRs #189, #192).
