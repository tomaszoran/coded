# AGENTS.md — Place With Floor (PC Interior Platformer)

This repository contains a **17-level** 16:9 2D HTML/CSS/SVG/JS game set inside a PC chassis (Levels 1–11 side-view platformer + Level 12 top-down 8-directional campfire defense + Level 13 side-view dragon boss + Level 16 color puzzle + Level 17 boomerang), created iteratively by Tomášek with AI assistance.

## Quick Orientation

- **Playable game entry point:** [index.html](./index.html) (self-contained single-file HTML/CSS/SVG/JS app, ~22.8k lines, zero build step, runs directly or via HTTP).
- **Full game specification (all 17 levels, monsters, items, skins, Christmas/Silvester modes, Give/Take, i18n, Hacking Board):** [docs/GAME_DESIGN.md](./docs/GAME_DESIGN.md)
- **Technical architecture & exact line-range index:** [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md)
- **Verification script (MUST run after every code edit):** [scripts/verify.sh](./scripts/verify.sh)
- **Local HTTP server for browser testing:** [scripts/serve.sh](./scripts/serve.sh)
- **Workspace skills:**
  - [.agents/skills/game-dev-workflow/SKILL.md](./.agents/skills/game-dev-workflow/SKILL.md) — adding/editing levels, monsters, items, skins, translations, or Hacking Board commands.
  - [.agents/skills/refactor-to-modules/SKILL.md](./.agents/skills/refactor-to-modules/SKILL.md) — safely splitting `index.html` into ES modules.

## Golden Rules for Any Agent Working on This Repo

1. **Preserve every existing mechanic.** Read [docs/GAME_DESIGN.md](./docs/GAME_DESIGN.md) before touching related logic. Key invariants:
   - **Music & SFX (v1.10):** The owner asked for a soundtrack on 28.12.2026 (the old looping chiptune stays deleted). Music and new sounds live in `GameAudio`; no audio files, no rendering on the main thread. Keep the older SFX including natural thunder roar & lightning crack, routed through `GameAudio.output`.
   - **No text in the PC background** (organized sleeved PC cable harnesses + 5 rotating PC hardware backdrops + subtle grid lines only — no `CPU`/`GPU`/`X10` background labels); the only exception is the per-level secret code from `LEVEL_SECRET_CODES` / `#levelSecretCode`).
   - **Zero lag & Uncapped MAX FPS:** Never rebuild large SVG paths with `.innerHTML` per frame; use persistent SVG elements + `.setAttribute()` and cache element refs on spawned entities. At full lives (`targetFps >= UNLIMITED_FPS_SENTINEL = 241`), never throttle frames. Keep `stepGameSimulation` sub-stepped in `<= 0.02s` increments so physics & speed are identical at `6 FPS` and `MAX` (144Hz/240Hz/360Hz+).
   - **Level 11 (HDMI Cable):** Resting head at `X:70, Y:20` (1.5× bigger, turned left, does NOT track the guy), cable strictly IN FRONT of holes (`z-[30] > z-[10]`), holes are pure holes only (no plates/screws/spoilers), balanced non-repeating hole bag, exact Level 1/2/7 monsters (with spinning balls!), and severed HDMI head MUST be **dragged from the Pocket** all the way onto hole `(X:90, Y:30)` with zero hints telling which hole.
   - **Level 12 (Campfire Defense):** Full 8-directional top-down movement (`W/A/S/D` or Arrows), top-down floor background (dark green in Normal, white snow in Christmas), guy spawns at `X:40, Y:50`, center campfire (`X:50, Y:50`) with 3 different-sized flames + dark green logs + 20-HP bar, exact 20 incoming monsters (10 Balls, 6 Squares, 4 Triangles) with vertical progress bar under Pause button, and `"JUMP IN"` portal when cleared.
   - **Hacking Board (`?????` in Shop):** Every command must contain `"make it happen"` and win-the-game commands must be rejected.
   - **Ceiling Monitors:** All text must be visible without scrolling; clicking outside the display closes it.
   - **5-Language i18n (`en`, `zh`, `es`, `de`, `cs` in global usage order):** When adding new user-visible text, add translations for all 5 languages in `GAME_TRANSLATIONS` / `applyGameLanguage()`.
   - **Give / Take:** Only accessible from **Home-Screen Settings**, never from in-game Settings.
2. **Never read all of `index.html` at once.** Use the exact line-range table in [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md) or `grep` + narrow `read_file` ranges.
3. **Always run `./scripts/verify.sh` after every edit.** It validates JS syntax with JavaScriptCore / Node and audits every `document.getElementById(...)` call against HTML `id="..."` attributes.
4. **Respect the coordinate systems:**
   - **Side-View Physics (Levels 1–11):** `x` in `0..100` (% from left), `y` in `0..90` (% above 10% floor bar, `style.bottom = (10 + y) + '%'`).
   - **Top-Down Design Coordinates (Level specs & Level 12):** `X: 0..100` (left to right), `Y: 0..100` (top to bottom; `top: Y%`, mapping to `y ≈ 90 - Y`).
   - **SVG ViewBoxes:** `#pcInteriorBg` is `1000 × 506` (`h-[90%]`); `#lvl13CableSvg` is `1000 × 562.5` (`h-full`, `svgX = X * 10`, `svgY = Y * 5.625`).
5. **Keep HUD and overlays outside `#world`.** `#world` receives FOV zoom and screen-shake transforms (`applyCameraFovTransform()`). Modals, inventory bar, top-left buttons, Level 12 vertical monster bar, boss health bar, and dragged items live directly inside `#place` outside `#world`.
6. **Update documentation when changing features.** Keep [docs/GAME_DESIGN.md](./docs/GAME_DESIGN.md) and [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md) synchronized with `index.html`.

## Recommended Development Workflow

1. Check `git status` and branch if making large edits (`git checkout -b feat/<name>`).
2. Locate exact lines in `index.html` via [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md).
3. Make targeted edits, updating `GAME_TRANSLATIONS` for any new UI text.
4. Run `./scripts/verify.sh` and confirm 0 missing DOM IDs + valid JS syntax.
5. Playtest via `./scripts/serve.sh` → `http://localhost:8000` (debug keys: `P` next level `1..17`, `O` +2 coins, `I` +0.5 sword/bomb upgrades, `L` +1 pizza, `H` center present).
6. Commit with a clear summary.
