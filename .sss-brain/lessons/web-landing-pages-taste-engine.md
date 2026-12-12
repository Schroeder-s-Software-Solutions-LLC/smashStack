---
title: Design marketing and landing pages from Taste Engine references and pass its ship gate; borrow values and anatomy, never logos, art or whole layouts.
topic: web
projects: [arenaCoachLab]
updated: 2026-12-03
---
**Problem:** Without real references, landing pages fall back to the generic AI look.
**Fix:** Use the Taste Engine connector. Read its `taste-director` playbook first (`get_skill`), find references with `search_brands`, extract the best with `extract_website`, record every value with its source in `BRAND.json`, and build only from it. Run `lookup_slop` on each section and rework what it flags. Before shipping, pass the playbook's ship gate: no overflow at 390, contrast 4.5:1 body and 3:1 large text, every hex, size and radius traceable to `BRAND.json`, zero defects at 1440 and 390. To match an existing brand, run `verify_brand_adherence` and fix every P1 and P2.
**Team limit:** the playbook allows lifting captured HTML, CSS and assets. SSS borrows values and component anatomy only: never a reference's logo, illustrations, photos, copy or whole-page layout.
**Seen in:** arenaCoachLab landing page (replaced taste-skill, 2026-12-03; decision 0006).
