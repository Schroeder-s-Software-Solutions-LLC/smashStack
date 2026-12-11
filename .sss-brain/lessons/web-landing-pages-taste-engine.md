---
title: Design marketing and landing pages from Taste Engine references and pass its ship gate; borrow values and anatomy, never logos, art or whole layouts.
topic: web
projects: [arenaCoachLab]
updated: 2026-12-03
---
**Problem:** Without real references, landing pages fall back to the generic AI look.
**Fix:** Use the Taste Engine connector. Read its `taste-director` playbook first (`mcp__Taste_Engine__get_skill`; `brand-search` for finding references): search with `search_brands` / `search_similar_brands`, extract the top references with `extract_website`, record every value with its source in `BRAND.json`, and build only from that file. Run `lookup_slop` on each section and rework what it flags. Before shipping, pass the playbook's ship gate: no overflow at 390, contrast 4.5:1 body and 3:1 large text, every hex, size and radius traceable to `BRAND.json`, zero defects at 1440 and 390. When the page must match an existing brand, run `verify_brand_adherence` (fast after each change, full for the final score) and fix every P1 and P2.
**Team limit:** the playbook allows lifting captured HTML, CSS and assets. SSS borrows values and component anatomy only: never a reference's logo, illustrations, photos, copy or whole-page layout.
**Why:** Evidence from real sites beats design from memory, and `lookup_slop` plus the ship gate catch what reviews miss.
**Seen in:** arenaCoachLab landing page (replaced taste-skill, 2026-12-03; decision 0006).
