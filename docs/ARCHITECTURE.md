# Architecture & Codebase Map

## High-Level Layout of `index.html`

`index.html` (**23,314 lines**, ~1.17 MB) is a self-contained single-file HTML/CSS/SVG/JS application with zero build tooling:

| Section | Exact Lines | Contents |
| :--- | :--- | :--- |
| `<head>` & `<style>` | `1–589` | Tailwind CDN (`tailwindcss.min.js`), keyframe animations (`glitch-anim`, `screen-glitch-anim`, `crt-tv-shutdown`, `portal-green-light`, `pcFanSpin`, `pcLedBreathe`, `campFlameTall/Med/Small`), cyber-tactile button styling, `.christmas-theme` overrides, `.eight-bit-mode` retro filter & scanlines. |
| Top-Left HUD (outside `#world`) | `590–739` | Pause button (`#settingsBtn`), USB Output Port (`#usbPortBadge`), Quest/Shop/Skin button (`42`), Coin Counter, `HACK` button, Revive HUD item, and **Level 12 Vertical Monster Bar** (`#lvl12MonsterBarWrap`, directly under Pause button). |
| `#world` Stage | `740–3568` | Illuminated PC interior (`#pcInteriorBg` with 5 rotating hardware modules: Fan, CPU, GPU, RAM/NVMe, PSU/VRM + zero-text grid), tempered-glass floor deck (`#floorBar` + snow + cracks + Level 8 pit), platforms (`#platformsContainer`), **Level 12 Campfire Defense Layer** (`#lvl12CampfireLayer`), **Level 11 Hanging HDMI Cable Layer** (`#lvl13HdmiLayer`, `z-[30]` cable above `z-[10]` holes), hanging USB-C, PC Chest + volumetric portal, bombs, viruses (Ball, Cube, Triangle, HDMI, Micro-USB-Cs, Cube Boss, Grey Rectangle), Level 10 zipline & lasers, player `#figure` SVG rig (with Santa Special Skin, Big Red Bag, Sleigh, suits, hats, flames). |
| Top-Right & Floating HUD (outside `#world`) | `3569–3698` | Boss health bar (`VIRUS 2.0`), Inventory bar (`PKT`/USB, `E`, `R`, `T`), USB Pocket popup (`#usbPocketPopup` including `#pocketHdmiItemWrap`), dragged USB/HDMI & Revive Pi overlays. |
| Full-Screen Modals & Screens (outside `#world`) | `3699–5118` | Chest Modal, 6-Slice Full Pizza Overlay, Quests/Shop/Skin Modal (with Skins/Body/Head bookmarks & purchase confirm), Settings Modal (with `8-BIT`, `Language`, `Helper`, `Give / Take`, sliders & nested Guide), Game Over (`VIRUS SPRED`), Skin Coding Animation, Hacking Board, Pause Menu, Home Screen (60s falling binary / snow), Christmas Welcome Monitor, Level Hint Monitor, Center Present (`H`), and Give/Take Modal. |
| `<script>` — DOM Refs & Procedural SFX | `5119–6060` | All `getElementById` bindings, procedural Web Audio API SFX (lose life, bomb explosion, pizza eat, kamikaze impact, natural thunder roar, lightning crack, circuit beeps; output goes through `GameAudio.output`), SVG icon templates. |
| `<script>` — Organized PC Cables, Platforms & State | `6061–7909` | `buildOrganizedPcCableHarnessHtml()` (parallel sleeved PC bundles with cable combs & zero-text IC chips), `updatePcHardwareBackdropForLevel(lvl)`, `prebuildAllLevelWireCaches()`, `buildPlatformsDataForLevel(lvl)`, `renderPlatformsForLevel(lvl)`, `getPcPos(lvl)`, `getUsbcPos(lvl)`, `MAX_LEVEL = 12`, `UNLIMITED_FPS_SENTINEL = 241`, core game state. |
| `<script>` — Skins, Quests, Shop & Hacking Board | `7910–10850` | `SKIN_CATALOG`, `ACCESSORY_CATALOG`, `buildMiniSkinPreviewSvg()`, `QUEST_ITEMS`, `renderQuestShopUI()`, `applyGuySkinAndDigits()`, `syncFpsCapUI()`, `hackState`, `normalizeHackingTypos()`, `performSingleHackingClause()`, `executeHackingBoardCommand()`. |
| `<script>` — Home/Pause, Christmas/Silvester, Settings & Inventory | `10851–12760` | Home/Pause screens, `applyChristmasModeVisuals()`, `isSilvesterActive()`, ceiling Christmas monitor, `applySharpnessSetting()`, `applyBrightnessSetting()`, coins, sword/bomb/Santa bag visuals, 6-slice pizza/gingerbread animation, `renderInventoryUI()`, USB & HDMI head drag-and-drop (`startDraggingUsbOfType`, `pointerup`). |
| Secret Level Codes (v1.5) | search `LEVEL_SECRET_CODES` | `#levelSecretCode` SVG overlay in `#world` (z-[1], moved into `#lvl12CampfireLayer` on Level 12), updated from `updatePcHardwareBackdropForLevel()` via `updateLevelSecretCodeForLevel()`. `#levelCodeForm` in Settings → `teleportToLevelByCode()` → `switchToLevelImmediately()`. Input stops key propagation so typed letters don't trigger game shortcuts. |
| Speedrun Mode (v1.14) | search `SPEEDRUN MODE` | Menu, clock, result screen and scoreboard (`startSpeedrun()`, `tickSpeedrunClock()`, `finishSpeedrunIfLastLevel()`, `failSpeedrun()`, `abortSpeedrun()`). The game calls into it from `update()`, `triggerPortalAndNextLevel()`, `triggerLevel5PcGlitchToLevel6()`, `performUsbcRipOnClick()` (Level 4), `triggerScreenShutdown()` and `showHomeScreen()`. A new way to leave a level needs a `finishSpeedrunIfLastLevel()` call; a new cheat key belongs in `SPEEDRUN_BLOCKED`. Texts: `speedrun` object in each `GAME_TRANSLATIONS` language. |
| `<script>` — Combat, Cutscenes & Level Spawners | `12761–16639` | `checkSwordHits()`, `useSword()`, `useBomb()`, `explodeBomb()`, `usePizza()`, damage handlers, lightning/revive/chest/death cutscenes, `clearSpecialEntities()`, `spawnLevel6..10World()`, `triggerPortalAndNextLevel()`, `switchToLevelImmediately()`, `restartToLevel1()`, `triggerHitSequence()`, `applyCameraFovTransform()`. |
| `<script>` — Main Simulation Loop | `16640–20261` | `update(now)` (uncapped `MAX` FPS at `targetFps >= 241`, sub-stepped `<= 0.02s` physics) and `stepGameSimulation(dt, now)` (hack effects, Level 1–10 entities, Level 12 8-directional top-down movement & bomb arc, player animation & sleigh/bag sync). |
| `<script>` — Ceiling Hint Monitor & Level 11 HDMI Engine | `20262–21390` | `LEVEL_HINTS` (11 & 12), `showLevelHintMonitor()`, `LVL13_HOLES` (4 pure holes), `plugHdmiHeadIntoX90Hole()`, exact Level 1/2/3/7 monster SVG builders (spinning balls!), cubic Bézier 3D braided HDMI cable + ferrite core + 3-slice wire cut + balanced non-repeating hole bag. |
| `<script>` — Level 12 Campfire Defense Engine | `21391–21767` | `spawnLevel12CampfireWorld()`, `updateLvl12CampfireFloorColor()`, `updateLvl12HudBars()`, self-contained Ball/Square/Triangle SVGs, `updateLevel12CampfireWorld()`, `checkSwordHitsLevel12()`, `checkBombHitsLevel12()`. |
| `<script>` — Level 13 Dragon Engine (v1.15) | search `LEVEL 13: VIRUS 3.0` | `dragonState`, `spawnLevel13DragonWorld()`, `setDragonPhase()` (attacks), `updateLevel13DragonWorld()`, `drawDragon()`, `damageDragon()`; tuning in `DRAGON_TUNING_NORMAL / _RAGE / _EASY`. Drawn in `#dragonSvg` (1600 × 900). Ids starting with `lvl13` belong to the Level 11 HDMI cable. |
| `<script>` — Level 14 Hangar + dragon warp (v1.15) | search `LEVEL 14: THE HANGAR` | `MACHINE_ART` (both machines, reused on the box, the cards and in Level 15), `hangarState`, `spawnLevel14HangarWorld()`, `openMachineChooser()`, `setHangarPhase()`, `chosenMachine`, `playDragonWarp()` |
| `<script>` — Level 15 Virus Swarm (v1.15) | search `LEVEL 15: VIRUS SWARM` | `swarmState`, `buildSwarmCourse()` (walls, monsters, forks), `startSwarmTry()`, `moveSwarmMachine()`, `crashSwarmMachine()`, `swallowSwarmMachine()`, `updateLevel15SwarmWorld()`, `swarmBgCopy` (mirrored `#pcInteriorBg` for scrolling) |
| `<script>` — Level 16 The Bouncer (v1.18) | search `LEVEL 16: THE BOUNCER` | `BOUNCE_PLATFORMS`, `bounceState`, `makeBounceOrder()`, `spawnLevel16BounceWorld()`, `moveBounceBox()` (runs before the player's physics and carries him), `landOnBouncePlatform()`. `getActivePlatforms()` adds the rectangle as a platform; `roomScale()` shrinks jumps, gravity and speed. |
| `<script>` — Level 17 The Boomerang (v1.23) | search `LEVEL 17: THE BOOMERANG` | `HOLO_VIRUSES`, `boomerangLevel`, `spawnLevel17BoomerangWorld()`, `collectBoomerang()`, `updateLevel17BoomerangWorld()`, `updateBoomerangCoach()`. The item itself works on any level: `toggleBoomerangInHand()`, `throwBoomerang()`, `catchBoomerang()`, `moveBoomerang()` (calls `checkSwordHits(rect)` outside Level 17). `inputHint` = the input used last, for button names in tips. |
| `<script>` — Give / Take System | `21768–22339` | Persistent `PC-XXXX-XX` trade code, `BroadcastChannel` + `localStorage` mailbox + cross-device packet import/export, slider/checkbox selection, `GIVE ALL`, `[G]` transfer. |
| `<script>` — 8-Bit Mode & 5-Language i18n Engine | `22340–22850` | `applyEightBitMode()`, `GAME_TRANSLATIONS` (`en`, `zh`, `es`, `de`, `cs`), `applyGameLanguage(langCode)`, startup initialization. |
| First `<script>` — Game Audio (v1.10) | search `GAME AUDIO` | `musicWorkerMain()` holds the note data (`TRACKS`) and a small synth; it is stringified into a Web Worker that renders each track once into a seamless loop. `GameAudio` plays / fades / muffles tracks, keeps at most 3 in memory, and has all sounds in `SFX` (`GameAudio.sfx('coin')`). Line numbers elsewhere in this table predate this block; use search. |
| `<script>` — Audio Director (v1.10) | search `AUDIO DIRECTOR` | IIFE that picks the track (`pickTrack()`, `TRACK_FOR_LEVEL`) and plays state-change sounds (jump, land, boss, menus) by comparing each frame with the last. Read-only: it never changes game state. |
| Second `<script>` — Level 4 Helper | before the gamepad script | IIFE that shows `#level4DoubleJumpSign` inside `#world` on Level 4 until the USB-C is ripped, and opens the ceiling hint monitor once after 20 s of unpaused play. |
| `<script>` — Coach Tips (v1.24) | search `COACH TIPS` | IIFE with `TIP_TEXT` (5 languages), `guyStep()` (tip above the guy) and `spotStep()` (tip at the next thing). Read-only. Button names: `inputKey()`, `inputText()` and `PAD_TEXT`, next to `inputHint` in the main script. Add a tip there for every new mechanic. |
| Second `<script>` — Gamepad / Controller Support | `22852–23312` | Self-contained IIFE: polls `navigator.getGamepads()` every frame and turns controller input into synthetic `KeyboardEvent`s (`W/A/S/D`, `Shift`, `Space`, `F`, `Z`, `E/R/T`, `Escape`) and `PointerEvent`s (virtual cursor `#gamepadCursor`, click / drag / double-click). `isMenuMode()` switches between gameplay mapping and menu-cursor mapping. Toast `#gamepadToast` uses `padConnected` / `padDisconnected` translations. Line numbers above this row are approximate after v1.1 (Guide + translations each gained 1–2 lines). |
| Last `<script>` — Touch Support (v1.21) | search `TOUCH SUPPORT` | IIFE that builds `#touchControls` (outside `#place`) and turns touches into synthetic `KeyboardEvent`s and a `PointerEvent` on `#place`. `tick()` shows / hides the buttons each frame (`isPlaying()`; add new full-screen modals there). Touch texts: `TOUCH_TEXT`; its `game` part replaces the same keys of `GAME_TRANSLATIONS` on touch devices, so a new hint that names a key or the mouse needs a touch version there. Layout: `html.pwf-touch`, `touchGameScale()`. |

---

## Coordinate Systems

1. **Side-View World Physics (Levels 1–11):**
   - `x`: left edge of `#figure` in `%` of `#world` width (`0..100`, clamped `1..93.5`). Center is `x + FIG_W * 0.5` (`FIG_W = 6.5`).
   - `y`: height of feet in `%` **above the 10% floor bar** (`0` = floor; DOM uses `bottom: (10 + y)%`).
2. **Top-Down Design Coordinates (Level specs, Level 11 Holes/Cable, Level 12 Campfire):**
   - `X`: `0..100` left to right.
   - `Y`: `0..100` top to bottom (`top: Y%`, corresponding to `y ≈ 90 - Y`).
   - On Level 12, guy center is `(x + FIG_W * 0.5, 90 - (y + effectiveFigH * 0.5))`; guy spawns at `X:40, Y:50` (`x = 40 - FIG_W * 0.5`, `y = 40 - FIG_H * 0.5`) beside the center campfire at `(50, 50)`.
3. **SVG ViewBoxes:**
   - `#pcInteriorBg`: `1000 × 506` (`h-[90%]`).
   - `#lvl13CableSvg`: `1000 × 562.5` (`h-full`; `svgX = X * 10`, `svgY = Y * 5.625`).

---

## Performance Rules (Zero Lag)

- **Persistent SVG updates only:** Never set `.innerHTML` inside the `requestAnimationFrame` loop on animated elements (e.g. Level 11 HDMI cable, thunder warning glow, Christmas snowflakes). Create nodes once and mutate attributes (`.setAttribute()`).
- **Cache child refs:** Store `.l13-ball-spin`, `.l13-sq-flip`, `.l12-spin`, `.l12-tri-flip` on monster state objects at spawn time instead of calling `.querySelector()` every frame.
- **Avoid heavy software SVG blurs per frame:** Use crisp CSS gradients, layered SVG strokes, and GPU `transform` animations.

---

## Suggested Refactoring Path

See [.agents/skills/refactor-to-modules/SKILL.md](../.agents/skills/refactor-to-modules/SKILL.md) for the step-by-step zero-regression modularization plan (`styles/game.css` → `src/audio.js` → `src/data/` → `src/i18n.js` → `src/systems/`).
