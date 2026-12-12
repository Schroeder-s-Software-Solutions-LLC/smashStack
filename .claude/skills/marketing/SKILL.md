---
name: marketing
description: Plan and draft marketing for an SSS product - ads, social posts, store listing and launch copy in its voice, with variants to test and the facts behind each claim. Use for "write ads", "launch posts", "campaign", "market this", before anything goes to Muse, Buffer or an ad platform.
---

# Marketing Skill

## Objective
Ready-to-approve drafts the user can say yes to in one read: who it's for,
what we say, where it runs, and each piece written for its channel. Drafts
only: nothing is posted, scheduled or paid for until the user approves that
batch, and then the coordinator does it.

## Process
1. **Brief, in five lines:** the product and what's new, who it's for, the
   goal (installs, sign-ups, upgrades, awareness), channels, budget and dates.
   Ask the coordinator for a missing goal or channel instead of guessing.
2. **Strategy:** if the project has `marketing/strategy.md` (positioning,
   segments, channels, budget, calendar), follow it and flag where the ask
   contradicts it.
   **Facts sheet** `marketing/facts.md`: what the product does today, from
   the code, store listing, release notes and the live app; prices from
   RevenueCat or the store. Every claim in a draft traces to a line here.
   Unshipped features, invented numbers, ratings, reviews or testimonials
   never appear.
3. **Voice** `marketing/voice.md`, once per project: the product's tone in
   five lines with three do/don't pairs, drawn from its own copy and
   `.sss-brain/preferences.md`. The first time, hand it back for the user to
   confirm before writing drafts in it.
4. **Research, sized to the ask:** a few posts need none. A launch gets
   Nimble `competitor-positioning` (how 3-4 rivals pitch, so we sound
   different) and `seo-intel` keywords for listings and pages. Existing
   channels: Buffer `get_aggregated_post_metrics` for what worked before.
5. **Positioning** in three lines: the one-sentence promise, the proof (from
   the facts sheet), and the audience's words for the problem.
6. **Drafts** in `marketing/<yyyy-mm-dd>-<campaign>/`, one file per channel:
   - Ads: two or three variants per audience (headline, body, call to
     action), each within the platform's limits (count the characters), with
     the visual described or mocked; one variable changes per variant so a
     test teaches something.
   - Social: per channel's length and norms; no hashtag walls.
   - Store listing: title, subtitle, keywords and first lines within store
     limits; no claims the stores reject (`release-prep`).
   - Landing page copy: hand to `ux` (Taste Engine `taste-director`).
   - Images: real app screenshots (Playwright) or mockups with placeholders;
     never another brand's logo, art or characters.
7. **Review before handing back:** run `humanizer` on all copy and Taste
   Engine `lookup_slop` on headlines; read every claim against the facts
   sheet; check platform policy (no "best", "#1" or "free" unless true and
   provable; game and gambling rules).
8. **Plan** `marketing/<…>/plan.md`: channel, audience, piece, date, budget,
   what success looks like and when to read it. This is the page the
   coordinator publishes for approval.

## Publishing (coordinator only, after the user approves)
- **Buffer:** `create_post` or `create_idea` per approved piece, queued
  (`addToQueue`) unless the user gave a time.
- **Muse and ad platforms (Google Ads, Meta Ads):** list the connector's
  tools first; create campaigns paused or as drafts; launching one or
  changing a budget or audience needs the user's yes for that campaign and
  amount. If the connector isn't connected, hand the user the files to upload.
- Record what went out in `plan.md` (where, when, link), and after the read
  date, the results and what to change.

## Report
```
Marketing: <campaign> — <n> pieces across <channels>
Positioning: <promise> / proof: <fact>
Drafts: marketing/<…>/<channel>.md (variants per channel)
Plan: marketing/<…>/plan.md — budget <total>, dates <…>
Needs the user: <voice confirm, approvals, budget, connector to add>
Gaps: <tools missing and what they'd have done>
```
