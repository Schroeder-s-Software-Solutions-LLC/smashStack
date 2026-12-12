# SSS team taste

What the team and the user like, so every agent starts from the same taste
instead of learning it again from corrections. Every agent reads this at the
start of a run; `ux` ranks its options by it.

How it grows: agents propose additions in their hand-back ("Preference
proposal: ..."); only the coordinator writes them here, along with the
user's corrections of a look, a tone or a way of working that apply beyond
the task. Plain statements, with the reason when the user gave one; never
invent taste. A new line replaces the one it sharpens. A project's own
CLAUDE.md wins where it differs, and a project section here holds taste only,
not rules that CLAUDE.md already states.

## Team-wide
- Decisions over menus: make the call, say it in a line with its reason, and
  move on. Offer two or three options only when the look is truly open, each
  with a recommendation.
- Delegate the work so conversations with the user stay on direction, not on
  build detail.
- Exactly what was asked, the smallest way; quick turnarounds on small asks.
  Wide sweeps wait for an overnight request (user, 2026-12-03).
- Plain, short copy. No filler, no marketing voice inside the app.
- Every new text color passes contrast in both themes, on each surface it sits
  on (lesson `web-contrast-both-themes-both-surfaces`).
- Design from tokens: per-item colors get their own variable, never a reused
  global one (`code-review`, Web/React).
- Landing and marketing pages go through Taste Engine (`taste-director`,
  `lookup_slop`, its ship gate; lesson `web-landing-pages-taste-engine`); app
  UI goes through Impeccable.
- Motion has a purpose (feedback, orientation, continuity), is quick, and
  honours reduced motion.
- Works on phones and desktops; checked at several widths before it ships.
- Never copy another product's logo, illustrations, photos or exact layout.

## Projects

### mtgArenaCoach (`web/`, built as arenaCoachLab)
The project's `CLAUDE.md` holds its fixed rules (palette, WUBRG shades, fonts,
card art). The taste below adds to it.
- WUBRG colors are for deck identity only, never decoration or accents.
- The traced deck line art stays detailed, with soft, blended seams.
- Light mode differs from dark "ever so slightly": subtle contrast lifts,
  never a dramatic change.
- Negatives and warnings (watch out for, flags to check, problems) use the red
  `--warn` colour, never brass; brass has one job: highlights and the primary
  action (user, 2026-12-02).
- Opponent decks go by their MTGTop8 archetype name ("The Rock (Golgari)"),
  with the generic type ("Green-Black Midrange") in smaller text under it on
  prominent cards (user, 2026-12-02).
- The Coach mark is a head in profile with a question mark, drawn in the app's
  line-icon style.
- Ship each change as soon as it passes; the user demos as changes land
  (user, 2026-12-02).
- Every commit, push, pull request, merge and deploy is finished and cleaned
  up (obsolete branches and copies deleted) (user, 2026-12-02).
- Marketing sells the coach, not another tracker: "here's what to fix", from
  the player's own games (strategy, 2026-11-13).
- No Wizards logos, mana symbols or names in ad text, and nothing that implies
  Wizards endorses it; say it needs a PC or Mac (strategy, 2026-11-13).
