# Game Design Specification — Place With Floor

Authoritative record of all gameplay rules, 13 levels, cosmetics, seasonal modes, settings, and systems implemented in `index.html`. Preserve every existing mechanic unless explicitly asked to change it.

---

## 1. Screens, Controls & Core Loop

- **Home Screen:** Animated background (slow 60s falling green `0`/`1` digits with rare blue `3`, yellow `5`, grey `9`; or falling snow in Christmas Mode) with **PLAY**, **SPEEDRUN**, **SETTINGS**, **CHRISTMAS / 0101** toggle, and **FULLSCREEN** buttons.
- **Pause Menu (Top-Left Pause Button):** Freezes simulation and shows **RESUME**, **SETTINGS**, **FULLSCREEN**, and **QUIT** (back to Home Screen).
- **Speedrun (`SPEEDRUN` on the Home Screen, v1.14):** Beat the **full game** or **one chosen level** (1–12) as fast as possible, with a clock at the top of the screen.
  - Off during a run: level codes, cheat keys (`P O I L H`), Hacking Board, Sister Mode, the Santa skin's 4th life and `Z` power, and hint monitors. Single levels from 2 up start with 1 sword, 1 bomb and 1 pizza (same as `TAKE ALL` in Level 1).
  - The clock includes level switches, cutscenes and the shop, and only stops in the Pause Menu (which gets a **RESTART RUN** button). Checkpoints still refill lives, but losing all lives ends the run (**RUN OVER**, no score). A Revive placed on the map still works. **QUIT** ends the run.
  - Finish line: entering the portal / glitching PC (Level 5) / campfire (Level 12); on a Level 4 run, ripping off the USB-C.
  - Scoreboard: top 10 for the full game and for every level, with a nickname of up to 10 characters (players are told not to use their real name). Saved only in this browser (`localStorage` `coded_speedrun_scores_v1`, `coded_speedrun_name`).
- **Fullscreen:** **FULLSCREEN** button on the Home Screen and in the Pause Menu puts the whole page into browser fullscreen; `#place` keeps its 640×360 layout and is scaled up as a whole with CSS `scale` (`--pwf-fs-scale`, set from JS on resize) so buttons, text and icons grow proportionally; black bars if the screen is not 16:9. Label switches to **EXIT FULLSCREEN**; `Esc` also leaves fullscreen. 5 languages (`fullscreen` / `exitFullscreen`). Needs a mouse click or key press (browsers don't allow fullscreen from a controller button alone).
- **Side-View Core Loop (Levels 1–10):** Rip the hanging **USB-C Key** (or Candy Cane in Christmas Mode), unlock the **PC Chest** (`Space` with USB-C in hand and no other weapon selected), claim items/upgrades, and touch the **green portal light** (or golden spark beam in Christmas Mode) to advance.
- **Controls:**
  - `A` / `D` or `←` / `→`: Move left/right (`Shift` to run)
  - `W` / `↑`: Jump in Levels 1–11 and 13 (0.1s wait; slash Sword mid-air to double-jump) / Move Up in Level 12
  - `S` / `↓`: Crouch in Levels 1–11 and 13 / Move Down in Level 12 (all 8 directions supported on Level 12!)
  - `Space`: Unlock PC Chest (or close Ceiling Hint Monitor)
  - `E` / `R` / `T`: Toggle Sword / Bomb / Pizza (0.2s cooldown; selecting any slot hides held USB-C)
  - Left Click: Attack with Sword/Santa Bag/Bomb, eat Pizza, grab/rip USB-C mid-air, or grab Level 10 zipline wire
  - `F` / `Q` / Right Click: Activate White `)` / `(` Shield (only if a USB is plugged in for the current level and NOT holding a non-USBC item)
  - `1` / `2`: Summon White / Blue USB from closed Pocket onto screen for dragging into the top-left USB port
  - `Z` (Special Santa Skin only): Tap mid-air for **Kamikaze Dive** (-2 HP to monster, no self-damage); hold **3 seconds** to charge bar → **Fast / Flame Mode** (10s: 2.5× speed, 2× jump height, yellow body flames, passes through monsters harmlessly, rides **Santa's Sleigh** with no reindeers!)
  - **Debug / Helper Keycaps:**
    - `P`: Switch levels immediately (`1 → 2 → … → 13 → 1`)
    - `O`: +2 coins
    - `I`: Upgrade both Sword and Bomb (+0.5 range and +0.5 damage)
    - `L`: +1 pizza slice
    - `H`: Spawn interactive Gift Present in center of screen (click to open)
- **Gamepad / Controller (v1.1, browser Gamepad API, Xbox / PlayStation / standard pads):** Keyboard & mouse keep working. Shows a green on-screen cursor and a "Controller connected" toast (5 languages).
  - Playing: Left stick / D-pad move (down = crouch, up = move up on Level 12 only), `A` jump (`W`), `X` attack / use item / grab & rip USB-C (= left click, hold supported, double-tap = double-click), `Y` open chest (`Space`), `B` shield (`F`), `LB` / `RB` previous / next item among owned items (all three if none owned), `RT` puts the item away (v1.4), no run on the controller (normal speed only, v1.4), `R3` special skin ability (`Z`), `START` pause (`Escape`) / PLAY on Home Screen, right stick moves the cursor, `LT` = mouse left button at the cursor (v1.4; drag USBs / HDMI head / Revive, click HUD buttons). Nintendo pads (`057e`, buttons numbered by position): B (bottom) jump, Y (left) attack / bomb / pizza, X (top) open chest and rip the USB-C when touching it, A (right) shield, L pause, R next item; in menus A (right) = OK, B (bottom) = back. In menus `RT` also closes the USB Pocket.
  - Menus (Home, Pause, Settings, 42, Chest, Game Over, Pocket, Hacking Board, Give/Take, Christmas monitor): left stick or D-pad jumps to the next button in that direction (v1.4; holding the stick repeats, left / right on a slider changes its value), a yellow frame `#gamepadFocusRing` marks the selected button, `A` click, `B` back (`Escape`), right stick scrolls, `LB` / `RB` move a slider under the cursor. Ceiling hint monitor closes with `A` / `B` / `Y` / `START`.
  - **Home Screen controls picture (v1.4):** while a controller is connected, a `🎮 CONTROLS` button (`#homePadHelpBtn`) always sits bottom-right on the Home Screen (browsers hide a pad until a button is pressed) and a full-screen controller drawing (`#homePadHelp`, Nintendo or Xbox letters, 5 languages) opens by itself the first time a pad is seen there; any button closes it.
  - **Skip intro (v1.4):** any key, click or controller button skips the Level 1 intro cutscene (`skipIntroCutscene()`), jumping to its final zoom-out with the guy and ball in place.
  - **Version label (v1.4):** `GAME_VERSION` shows bottom-right on the Home Screen only (`#gameVersionLabel`), to tell which build the browser shows.
  - **HUD mode (v1.7):** while playing, `−` (Nintendo) / `BACK` puts the yellow frame on the HUD (Pause, USB port, 42, Pocket / USB slot, summoned USB). A clicks (opens 42, opens the Pocket); A on a USB in the Pocket (`#pocketWhiteItemWrap` / `#pocketBlueItemWrap`) or the single USB slot picks it up and carries it to the USB port, A again plugs it in, B puts it back. B or `−` leaves HUD mode; it ends by itself when a real menu or cutscene starts.
  - **Top-left HUD (v1.4):** `#hudTopLeft` (Pause, USB port, 42, coins) is hidden while Pause, Settings, 42 shop, chest, Hacking Board, Give/Take, Christmas monitor, a hint monitor or the USB Pocket is open (shown again while a USB is dragged).
  - **Nintendo Switch Pro in Firefox (v1.4):** Firefox on macOS reads this controller (`057e`) wrongly (ghost button presses, mixed-up axes) and the data cannot be repaired, so the game ignores Nintendo pads in Firefox and shows a 9 s toast (`padFirefoxSwitch`, 5 languages) asking to play in Chrome. Chrome reads it correctly as a standard pad.
  - **Controller Setup (v1.2):** Controllers the browser reports with a non-standard layout (e.g. Firefox on macOS, GameSir and other HID pads) automatically get a one-time 15-step setup overlay (press each action once; `Space` skips, `Esc` cancels). Bindings (buttons, analog axes, D-pad hat / trigger axis values) are saved per controller id in `localStorage` (`coded_pad_map_v1:<id>`). Redo it any time via **Settings → Guide → How to Control → CONTROLLER SETUP**. 5 languages.

---

## 2. Lives, Uncapped MAX FPS, Settings, 8-Bit Mode & 5 Languages

- **Lives:** 3 lives normally (1/3 of digits turn red per lost life), **4 lives** when wearing the Special Santa Skin (1/4 of digits turn yellow per lost life). Optional small hearts above head via **Settings → Helper → Visible Hearts**.
- **Respawn Checkpoints:** Losing 1 life teleports you to the start of the current level. Reaching **Level 5**, **Level 9** or **Level 13** saves a checkpoint (coins, revives, sword/bomb upgrades, pizza, USBs) and **refills your lives** (`CHECKPOINT! LIVES REFILLED` toast). Losing all lives (VIRUS SPRED, no revive used) turns the button into `BACK TO LEVEL 5/9/13`, which restores that checkpoint instead of restarting at Level 1. Before Level 5, or after winning, it is still `TRY AGAIN` → Level 1 with everything reset. Starting a new game from Home clears the checkpoint. Starting at Level 5 (checkpoint, level code, `P`) gives you the USB-C key in hand, since Level 5 has no hanging USB-C. Logic: `CHECKPOINT_LEVELS`, `checkForCheckpointReached()`, `restartFromCheckpoint()`, `handleTryAgainClick()` in `index.html`.
- **Uncapped `MAX` FPS:** At full lives, default `FPS: MAX` (`UNLIMITED_FPS_SENTINEL = 241`) runs completely uncapped at whatever refresh rate the PC/monitor supports (144Hz/240Hz/360Hz+). Injured caps: 2 lives = 100 FPS; 1 life starts at 75 FPS and drops 1/s down to 10 FPS. Physics speed is 100% FPS-independent (even at `6 FPS`).
- **8-Bit Mode (`Settings → 8-BIT`):** Toggles retro pixelation, 6-step quantized palette, subtle pixel scanline grid, and crisp sharp corners.
- **Sister Mode (`Settings → HELPER → Sister Mode` switch, v1.9; inside Helper since v1.12):** Easy mode for younger players. When ON, just touching the hanging USB-C (or the Christmas Candy Cane) rips it off at once on every level: no click, no jump timing, no extra failed rips (L4/L10). Also (v1.10): losing all lives offers **BACK TO LEVEL N** for the level you died in, restoring the coins/items you had when you entered it, instead of Level 1 / the last checkpoint. Saved in `localStorage` (`pwf_sister_mode`).
- **5-Language System (`Settings → Language`):** Ordered by global usage: **English (`en`)**, **中文 (`zh`)**, **Español (`es`)**, **Deutsch (`de`)**, **Čeština (`cs`)**. Persisted in `localStorage` (`pwf_language`) and translates Home, Pause, Settings, Guide/Controls/About Monsters/About Items, Quests, Shop, Skins, Chest, Give/Take, Monitors, Game Over, and Level 12 `"JUMP IN"`.
- **Secret Level Codes (`Settings → Level Code`, v1.5):** Every level shows a 6-letter code in the middle of its background, a bit above the floor (Level 12: on the campfire floor). Typing it into the `Level Code` box in Settings (Home or in-game) and pressing `GO`/`Enter` teleports straight to that level, keeping coins/items. Codes: 1 `BINARY`, 2 `SOCKET`, 3 `KERNEL`, 4 `MEMORY`, 5 `CURSOR`, 6 `PIXELS`, 7 `SERVER`, 8 `BUFFER`, 9 `ROUTER`, 10 `SIGNAL`, 11 `CABLES`, 12 `EMBERS`, 13 `DRAGON`. Positions/colours live in `LEVEL_SECRET_CODES`.
- **Music (v1.10):** Six original looping tracks: `home` (Home Screen, muffled behind the intro), `circuit` (Levels 1–4, electro house), `overclock` (5–9, fast and heavy), `boss` (VIRUS 2.0 fight: 180 BPM hardcore with distorted kicks, v1.11; silence during the ground shake before it), `signal` (10–11, phonk), `embers` (12, drum & bass), `dragon` (13, hardcore, v1.15). Christmas Mode adds sleigh bells and chimes to every track. Music is muffled in Pause, `42`, Hacking Board, hint monitors and the death cutscene, and slows down and dies on game over.
- **Sound Effects (v1.10):** Procedural Web Audio sounds for jump, double jump, landing, sword, bomb, hits, kills, coins, pickups, USB-C rip, chest, portal, lasers, boss, cutscenes, menus, checkpoint, revive, game over and victory, next to the older ones (lose life, bomb explosion, pizza eat, kamikaze impact, thunder roar, lightning crack). v1.11: louder layered bomb explosion, a separate death sound for each monster type, music ducks briefly under kills and blasts, and sounds for footsteps, crouch, USB-C grab, monster jumps / landings / drops, snake wires, boss roar, heartbeat on the last life, campfire, revive, icicles, fireworks, USB Pocket, shop, Hacking Board and typing.
- **Volume (`Settings → MUSIC / SOUNDS`, v1.10):** Two sliders, `0%` = off, saved in `localStorage` (`pwf_music_volume`, `pwf_sfx_volume`). 5 languages. Browsers allow sound only after the first mouse click or key press.
- **Ceiling Monitors (Christmas Welcome & Level Hints):** Auto-height so 100% of text is visible without scrolling; clicking outside the monitor bezel closes it immediately.
- **Give / Take (`Home-Screen Settings` ONLY):** Generates persistent player code (`PC-XXXX-XX`), lets players send skins/accessories, coins, Sword/Bomb (with power/range/count sliders), Pizza, Revives, and USBs (`GIVE ALL`, press `G` to transfer via `BroadcastChannel` + `localStorage` mailbox + cross-device packet; deducted from sender).

---

## 3. Visuals & Seasonal Modes

- **PC Interior Visuals:** Organized realistic PC cable-management harnesses (parallel sleeved ATX/EPS/PCIe bundles with black plastic cable combs), 5 rotating inside-PC hardware backdrops (**Fan** on Levels 1/6/11, **CPU Waterblock** on 2/7, **Dual-Fan GPU** on 3/8, **DDR5 RAM & NVMe** on 4/9, **PSU Coils & Capacitors** on 5/10), **zero text in background**, tempered-glass floor deck, machined 3D platforms, upgraded 3D monsters, and cyber-tactile buttons.
- **Christmas Mode (`CHRISTMAS` / `0101` on Home Screen):**
  - White settings/pause theme, winter aurora sky, falling snow (each snowflake landing adds `0.001 mm` floor snow), red platforms (flash green before exploding), icicles hanging under 2/3 of non-circle platforms (top-touching bomb explosion detaches them to smash monsters), candy cane on brown twine, white gift box with red silk ribbon & floating lid over golden spark portal, red sword, Christmas ornament bomb, gingerbread man pizza (6 → Gingerbread House), comet revive, tiny collectible level presents (`1/200` chance for Special Santa Skin), snow scatter on landing when wearing Santa Suit + Hat.
  - Christmas Sale pricing (+5 coins crossed-out original price until `30.12.2026`).
- **Silvester Mode (`31.12.2026` & `31.12.2027`):** Fireworks background & explosions, champagne cookie, sparkling sword, celebrating party hat, yellow `2027` t-shirt.

---

## 4. Items & Upgrades

- **PC Chests:** Level 1 offers `TAKE ALL` free; Level 2+ lets you pick 1 item or buy `TAKE ALL` for **5 coins**.
- **Sword (`E`):** 1s cooldown, mid-air double-jump; at `swordDamage >= 2.0` deflects `ESC` buttons (-1 HP to monsters except `0.1.0`). With **Special Santa Skin**, swaps to **Big Red Bag Slam**!
- **8-Bit Bomb (`R`):** Thrown arc explosive (top-down lob on Level 12); explosion visual matches exact blast range.
- **8-Bit Pizza (`T`):** Single slice heals 1 lost life. Collecting **6 slices** triggers the Whole Pizza assembly animation (double-click or waits 2s → inventory Whole Pizza; stacks e.g. 12 = 2 pizzas). Eating Whole Pizza grants **20s immortality** (blinks during last 2s).
- **USB Pocket (`PKT`):** Creates itself when holding **2+ unplugged USBs** OR when holding the **severed Level 11 HDMI Head**. Plugged USBs do not count. Plugging White/Blue USB into top-left port enables Shield for **1 level**.

---

## 5. All 13 Levels & Monsters

| Level | Mode & Monsters | Key Layout & Special Mechanics |
| :--- | :--- | :--- |
| **1** | Ball (`1`/`0`, 1 HP, +1 coin) | Opening LG-TV pixel-assembly intro; Ball rolls `X:35..70`; PC Chest `X:90`. |
| **2** | Cube (`0`/`3`, 3 HP, +2 coins) | Cube flips and jumps vertically at player's `X`. |
| **3** | Ball + Cube | Killing Ball expands Cube's patrol range. |
| **4** | None | USB-C at `X:50, Y:20` rips on the **first pull** (v1.4, `LEVEL4_FAILED_RIPS = 0`); a bobbing `DOUBLE JUMP ↑` sign (`#level4DoubleJumpSign`) hangs under it, and after 20 s of play without ripping it a ceiling hint monitor explains the sword double jump (`level4Hint*`, 5 languages) → cracks floor hole → 3s fall through 3D RGB wires into Level 5. |
| **5** | None | Landing spot cracks floor; unlocking PC glitches into Level 6. |
| **6** | Ball + Triangle (`5`/`0`, 5 HP, +3 coins) | Triangle drops after 2s; turns red after 2 hits. PC at `X:45, Y:20`. |
| **7** | Ball + Cube + Triangle + HDMI (`1.0`) + 3 Micro-USB-Cs (`0.1.0`) | HDMI glides `X:80`, shoots `ESC` buttons, drops White USB. Micro-USB-Cs killed by bombs. USB-C glides down to `X:70, Y:40` once monsters die. |
| **8** | 5 Snake Wires in pit `X:35..65` | Wires cannot attack through PC chest (crashing into chest kills wire, +1 coin). USB-C at `X:90, Y:40` slides up/down. |
| **9** | Cube → **VIRUS 2.0 (Cube Boss)** | Kill Cube → auto-walk to `X:10`, 6-cube Boss crawls up. Left hand drops 2-HP cubes (`X:10..60`); right hand fires normal laser (`Y:80..20`). Health bar between coins & inventory. At 95% gone charges player → hit on time → explodes (`X:30`) leaving 5 red 1-HP cubes → killing all 5 spawns PC & USB-C. **v1.13:** the fight speeds up (cubes 40→50, laser sweep 1.15→0.8 s, faster charge and red cubes) and he throws one extra cube after the 2nd and 4th laser. The laser can now be dodged without a shield by crouching close to him (`X:50..65`), with a one-time hint; Sister Mode keeps the original speeds (`BOSS_TUNING_HARD` / `BOSS_TUNING_EASY`). |
| **10** | Triangle (`X:5..30`) + **Grey Rectangle** (9 HP, `0`/`9`) | Guy spawns `X:40`. PC at `X:10, Y:25`; jump-through trapdoor platform `X:25..35, Y:25`; circle `X:35, Y:50`. Rectangle takes **0 damage until Triangle dies**; longer-side flip deals -2 HP, shakes screen, knocks off platforms & opens trapdoor; drops **Zipline Holder**. Zipline `(45,15)→(100,60)`; 3 laser circles `(100,50)`, `(70,50)`, `(70,10)` (vertical 3s OFF / 2s ON). USB-C `X:80, Y:20` (4th rip). |
| **11** | **Hanging HDMI Cable** + Exact L1 Balls (spinning!), L2 Squares & L7 HDMI Shooters | 1.5× bigger braided HDMI cable anchored at `(X:80, Y:0)` with resting head at `(X:70, Y:20)` turned left (no guy tracking), always rendered IN FRONT of holes (`z-[30] > z-[10]`). Circle platform `(X:50, Y:50)`. **4 pure HDMI holes** (no plates/screws/spoilers) at `(50,35)`, `(30,35)`, `(30,70)`, `(90,30)`. Connects every 5s (balanced non-repeating bag of first 3 holes, NEVER `X:90, Y:30`) for 20s: `(50,35)` drops spinning Ball/Square every 3s + 1 final drop; `(30,35)` spawns 8 staggered L7 HDMI shooters; `(30,70)` plays natural thunder roar 1s before striking locked `X`. Slice wire 3× while disconnected (1st exposed, 2nd frayed/sparking, 3rd severed head falls) → pick up into Pocket → **drag HDMI head from Pocket all the way onto `(X:90, Y:30)`** → screen shakes → unlocked closed PC Chest spawns at `X:20` (`Space` to open). |
| **12** | **Top-Down 8-Directional Campfire Defense** (10 Balls + 6 Squares + 4 Triangles = 20) | Background IS the top-down floor (**dark green** in Normal Mode, **white snow** in Christmas Mode). Guy spawns at `X:40, Y:50`, moves freely in all **8 directions**. Center **Campfire** at `X:50, Y:50` has **3 different-sized flickering flames**, **dark green logs** base, and a **20-HP bar** above it. 20 monsters march from the sides toward the fire; reaching the fire burns the monster while reducing campfire HP by the monster's remaining HP. At **0 HP** the game is over (v1.10); using a Revive relights the fire to 20 HP. **Vertical monster bar** under Pause button tracks remaining monsters (`20 → 0`). Killing all 20 turns the fire emerald-gold and displays **`JUMP IN`** — walk/jump in to reach Level 13! |
| **13** | **VIRUS 3.0 (Triangle Dragon), last boss** (v1.15) | He flies out of the glowing right GPU fan. Repeats: **spike rain** (red floor marks, then triangles fall; they stay in the floor as platforms, top 22 above the floor) → **fire breath** along the whole floor from the side far from the player (floor blinks first; safe on a spike) → spikes crumble → **low dive** (red arrows at the edge; jump over him) → **slam** onto the marked spot → **stuck 3 s**: the only time he can be hurt. Sword = 1 body triangle (2 with sword damage ≥ 2), bomb = 2, at most 4 per stuck. 8 body triangles + head = 9 HP. At 5 HP or less he turns red: faster, 5 spikes, 2 dives. A strong hit never skips the head-only stage. Losing a life cancels his attack. Beaten: +20 coins and a green `JUMP IN` flame at `X:50` → SYSTEM CLEANSED. Shield blocks fire, dive and slam. Sister Mode: longer warnings, 4.2 s stuck, his body doesn't hurt in the dive. No USB-C and no PC chest. |

---

## 6. Quests, Shop, Skins (`42`) & Hacking Board (`HACK`)

- **Quests:** Light up green when done and wait for click to collect (no `"REWARD:"` prefix; shows reward banner): 7 quests (beat level, kill V3 no-hit, beat on 6 FPS, kill 10 cubes, kill 5 triangles, die 5×, let all cubes live until level 5).
- **Shop:** Clean layout (no descriptions/parentheses): **Swapp Skin (`30 COINS`)** and **`?????` Hacking Board (`100 COINS`)**.
- **Skin Tab:** 3-column large previews with bookmarks **SKINS / BODY / HEAD**, purchase confirmation modal in front of skins. Includes Classic, Skin 02, Skin 03, quest skins, Christmas Event skins (`EVENT` tape), Santa's Suit, Christmas Hat, Reindeer Headdress, Silvester gear, and the hidden `SPECIAL` **Santa Skin** (`1/200` from gifts: 4 lives, yellow digits/outline, Big Red Bag in back hand / Bag Slam as Sword, blue leg flames on landing, Kamikaze `Z`, Hold-`Z` 3s → Fast Mode seated in **Santa's Sleigh** with yellow body flames).
- **Hacking Board (`HACK`):** Black terminal with green text. Mandatory phrase **`make it happen`**, anti-win guard, typo tolerance, key/jump/click/timer triggers, compound clauses, entity & physics manipulation.
