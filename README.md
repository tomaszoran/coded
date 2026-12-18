# Place With Floor (PC Interior Platformer)

2D hra odehrávající se uvnitř počítače (**12 levelů**, boss fighty, Level 11 s HDMI kabelem, Level 12 top-down 8-směrná obrana táboráku, Vánoční & Silvestrovský mód, Santa Special Skin se saněmi, 5 jazyků, 8-Bit mód, neomezené MAX FPS, obchod, questy, Give/Take a Hacking Board). Celá hra je samostatná HTML/CSS/SVG/JS aplikace bez nutnosti build kroku.

## Jak hru spustit

### Varianta A — Lokální HTTP server (doporučeno, funguje i na celou obrazovku)
```bash
./scripts/serve.sh
```
Poté otevřete v prohlížeči **http://localhost:8000**.

### Varianta B — Přímo z Finderu / terminálu
```bash
open index.html
```
*(Tailwind CSS se načítá z CDN v `<head>` souboru `index.html`.)*

## Import do Gitu (GitHub / GitLab / jiný server)

```bash
git remote add origin <URL-VASEHO-REPOZITARE>
git push -u origin main
```

## Ovládání a testovací klávesy

| Klávesa | Funkce |
| :--- | :--- |
| `A` / `D` nebo `←` / `→` | Pohyb vlevo / vpravo (`Shift` = běh) |
| `W` / `↑` | Skok (Levely 1–11) / Pohyb nahoru (Level 12) |
| `S` / `↓` | Přikrčení (Levely 1–11) / Pohyb dolů (Level 12 — všech 8 směrů!) |
| `Space` | Odemknutí PC truhly / zavření monitoru s nápovědou |
| `E` / `R` / `T` | Výběr Meče (nebo Santa Bag Slam) / Bomby / Pizzy |
| Levé tlačítko myši | Útok / snězení pizzy / vytržení USB-C / zipline / přetažení USB a HDMI hlavy z kapsy |
| `F` / `Q` / pravé tlačítko | Štít `)` / `(` (pokud je zapojené bílé/modré USB) |
| `Z` (Santa Special Skin) | Ve vzduchu = Kamikaze; podržet 3 s = Fast Mode na Santa saních |
| `1` / `2` | Vyvolání bílého / modrého USB z kapsy (`PKT`) |
| `P` | Přepnutí levelu (`1 → 2 → … → 12 → 1`) *(testovací klávesa)* |
| `O` / `I` / `L` / `H` | +2 coiny / +0.5 upgrade meče i bomby / +1 pizza / dárek doprostřed obrazovky *(testovací klávesy)* |

## Struktura projektu (připraveno pro předání dalšímu AI vývojáři)

```text
.
├── index.html                                 # Kompletní aktuální hra (12 levelů, ~22.8k řádků)
├── README.md                                  # Tento přehled
├── AGENTS.md                                  # Hlavní pravidla a invarianty pro AI agenty
├── GEMINI.md                                  # Odkaz na AGENTS.md pro Gemini / Antigravity
├── CLAUDE.md                                  # Odkaz na AGENTS.md pro Claude Code
├── .agents/
│   └── skills/
│       ├── game-dev-workflow/SKILL.md         # Workflow pro přidávání levelů, monster, překladů a funkcí
│       └── refactor-to-modules/SKILL.md       # Bezpečný plán rozdělení index.html do modulů
├── docs/
│   ├── GAME_DESIGN.md                         # Úplná specifikace všech 12 levelů, skinů, módů a mechanik
│   └── ARCHITECTURE.md                        # Přesná mapa řádků kódu, souřadnic a pravidel výkonu
└── scripts/
    ├── verify.sh                              # Automatická kontrola JS syntaxe a DOM ID referencí
    └── serve.sh                               # Lokální HTTP server na portu 8000
```

## Ověření po úpravách

```bash
./scripts/verify.sh
```
