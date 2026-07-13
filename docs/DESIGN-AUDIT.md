# Phase 0 — Design Audit

**Figma file:** [Habiba's sandbox — PORTFOLIO page](https://www.figma.com/design/M7wKSt97BnayqTg6ifxYYT/%F0%9F%9B%9D-Habiba-s-sandbox?node-id=2001-9455)  
**Audit date:** 2026-07-10  
**Status:** Complete — ready for Phase 1 (Home static layout)

---

## 1. Screen inventory (PORTFOLIO page `2001:9455`)

| Node ID | Frame | Size | Use in build |
|---------|-------|------|--------------|
| `5005:389` | **HOME** | 1440×1024 | Primary Home view |
| `5005:366` | **PROJECTS** | 1440×1024 | Projects view |
| `5005:341` | **ABOUT ME** | 1440×1024 | About view (scrollable) |
| `5030:17` | **NAV BAR** | 1440×109 | Nav reference only |
| `5053:157` | PROJECTS - Middle Hover | — | **Ignore** — use Card/Project hover variants |
| `5053:194` | PROJECTS - Right Hover | — | **Ignore** |
| `5079:213` | PROJECTS - Left Hover | — | **Ignore** |

---

## 2. Component library (Components page `5035:141`)

| Component | Node | Variants | Maps to |
|-----------|------|----------|---------|
| **Tag** | `5035:146` | — | Small label (unused on main screens) |
| **Nav/Section Pointer** | `5035:163` | `Direction=Left`, `Direction=Right` | `.section-pointer` + direction modifier |
| **Title/Decorative Frame** | `5035:169` | — | `.title-decorative` (PROJECTS / ABOUT ME headings) |
| **Card/Skill** | `5035:191` | — | `.card-skill` |
| **Card/Project/Nokia Design System** | `5079:202` | `State=Default`, `State=Hover` | `.card-project` + hover overlay |
| **Card/Project/Digital Twin** | `5053:267` | `State=Default`, `State=Hover` | `.card-project` |
| **Card/Project/Audio & Haptic Games** | `5053:281` | `State=Default`, `State=Hover` | `.card-project` |
| **Noise Overlay** | `5035:193` | — | `.noise-overlay` (12% opacity, tiled 1024px) |
| **Nav/Home Circle** | `5035:211` | — | `.nav-home-circle` |
| **Nav/Bar** | `5037:33` | `Active link=HOME`, `Linkedin`, `Resume` | `<nav class="nav-bar">` + active state class |

---

## 3. Design tokens

All tokens are defined in `css/variables.css`.

### Colours

| Token | Value | Usage |
|-------|-------|-------|
| `--color-cream` | `#eff6d4` | All text, borders |
| `--color-nav-bg` | `#133f32` | Nav bar background |
| `--color-scroll-stopper` | `#d9d9d9` | Hidden scroll anchor (opacity 0) |

### Backgrounds

| Screen | Type | Values |
|--------|------|--------|
| HOME | Radial gradient | `#133f32` → `#1e6550` → `#288468` → `#32a583` |
| PROJECTS | Linear 178.538° | `rgb(19,63,50)` 14.59% → `rgb(32,106,84)` 51.914% → `rgb(50,165,131)` 108.94% |
| ABOUT ME | Linear 178.9° | `rgb(19,63,50)` 15.279% → `rgb(19,64,51)` 49.232% → `rgb(50,165,131)` 117.75% |

### Typography (Figma text styles)

| Style | Family | Weight | Size | Line height | Letter spacing |
|-------|--------|--------|------|-------------|----------------|
| Text/Lekton/80 | Lekton | 400 | 80px | 100% | 0 |
| Text/Lekton/36 | Lekton | 400 / **700** | 36px | 100% | 0 |
| Text/Lekton/32 | Lekton | 400 / **700** | 32px | 100% | 0 |
| Text/Lekton/24 | Lekton | 400 / **700** | 24px | 100% | 0 |
| Curved name | **Liu Jian Mao Cao** | 400 | ~77px | normal | per-letter rotation |

**Bold** = section headings, active nav link (HOME on nav bar reference frame).

### Spacing & layout

| Token | Value | Source |
|-------|-------|--------|
| Viewport | 1440 × 1024 | All screen frames |
| Nav height | 109px | Nav/Bar |
| Card border radius | 63px | Card/Project, Card/Skill |
| Skill grid gap | 26px × 29px | About Me Skill Grid |
| Section gap | 45px | About Me stacks |
| Heading → copy gap | 10px | Auto Layout stacks |

---

## 4. Screen → code mapping

### HOME (`5005:389`) — no Nav/Bar

```
#view-home
├── .noise-overlay
├── .nav-header-links          ← Link/Linkedin | Link/Resume (y:107, x:111)
├── .hero-home
│   ├── .hero-background       ← SVG ovals + stars (UX RESEARCHER)
│   ├── .hero-curved-name      ← 11 letter spans, individual transforms
│   ├── .hero-title            ← "UX RESEARCHER" (80px, centered)
│   └── .hero-supporting       ← "I'm passionate about…" (36px, right-aligned)
├── .hero-subline              ← bottom-right copy (24px, 3 lines)
├── .section-pointer--projects ← Direction=Right (x:1007, y:100)
└── .section-pointer--about    ← Direction=Left (x:79, y:908)
```

### PROJECTS (`5005:366`)

```
#view-projects
├── .noise-overlay
├── .nav-bar                   ← Active link=HOME
├── .title-decorative          ← "PROJECTS" (x:433, y:110)
├── .card-project × 3          ← x:80, 526, 972 — y:350
└── .section-pointer--about    ← Direction=Left (x:79, y:908)
```

### ABOUT ME (`5005:341`)

```
#view-about
├── .noise-overlay
├── .nav-bar
├── .title-decorative          ← "ABOUT ME" (x:11, y:110)
├── .section-pointer--projects← Direction=Right (x:1007, y:179)
├── .scroll-content           ← Stack/Scroll Content (x:133, y:350, h:2432)
│   ├── accomplishments
│   ├── who-am-i
│   ├── skill-grid (4× Card/Skill)
│   ├── things-ive-done
│   └── education
├── .scroll-hint               ← "↓" (x:1383, y:887)
└── .scroll-stopper            ← hidden anchor (opacity 0)
```

---

## 5. Asset export list

### Downloaded to `assets/` (Phase 0)

| File | Figma source | Used on |
|------|--------------|---------|
| `hero-background.svg` | Hero/Background composite | HOME |
| `noise-overlay.png` | Noise Overlay texture | All screens |
| `projects-line.svg` | Projects Line | Section pointers |
| `projects-star.svg` | Projects Star | Section pointers |
| `about-me-line.svg` | About Me Line | Section pointers |
| `about-me-star.svg` | About Me Star | Section pointers |
| `title-oval.svg` | Projects Oval | Title/Decorative Frame |
| `title-star-bottom.svg` | Projects Bottom Star | Title/Decorative Frame |
| `title-star-top.svg` | Projects Top Star | Title/Decorative Frame |
| `home-circle-oval.svg` | Home Circle Oval | Nav/Bar |
| `home-circle-star-bottom.svg` | Home Circle Bottom Star | Nav/Bar |
| `home-circle-star-top.svg` | Home Circle Top Star | Nav/Bar |

### Export during build (Phase 2)

| Asset | Node | Notes |
|-------|------|-------|
| `card-hover-nokia-design-system.png` | `5079:203` | 60% opacity overlay on hover |
| Digital Twin hover image | `5053:268` | Fetch via `get_design_context` |
| Audio & Haptic hover image | `5053:282` | Fetch via `get_design_context` |

> **Note:** Figma Desktop MCP serves assets at `http://localhost:3845/assets/…` while the file is open. Re-export if URLs expire.

---

## 6. Links & integrations

| Label | URL | Target |
|-------|-----|--------|
| Linkedin | https://www.linkedin.com/in/habiba-i-17aa99289/ | `_blank` |
| Resume | https://docs.google.com/document/d/1CO8X-Jwk9iq9ek9-LuxDLLmT9zbL5B4MltGFSXB0Nv9Y/edit?usp=sharing | `_blank` |
| HOME (nav) | JS view switch | `#view-home` |
| Nokia Design System | `#` (TBD) | `_blank` |
| Nokia Digital Twin | https://www.notion.so/habibai/Nokia-Digital-Twin-25-12-Usability-Test-UXR-34b7f4957dfb80ccae7bd0526b2b7e52?source=copy_link | `_blank` |
| Audio & Haptic Games | https://www.notion.so/habibai/I-Can-Play-It-With-My-Eyes-Closed-Exploring-Design-Considerations-for-Audio-and-Haptic-Based-Games--2467f4957dfb80fe9d94c9eb6fe2e138?v=fdb7abf73040485197005b719931a39d&source=copy_link | `_blank` |

---

## 7. Open items / values to verify at build time

| Item | Notes |
|------|-------|
| HOME radial gradient | Exact matrix transform from Figma — may need inline SVG |
| Curved name letters | 11 individual elements with rotation (−22.33° to −0.76°) — build from Figma positions |
| Card hover images | Per-project PNG overlays at 60% opacity |
| Nav/Bar bold state | HOME link is **Bold** when active (`5037:30`); Regular otherwise |
| Responsive | Design is 1440px only — scale/reflow strategy in Phase 7 |
| `noise-overlay.png` | Re-download with Figma Desktop open if missing locally |

---

## 8. Build phases (remaining)

- [x] **Phase 0** — Audit & tokens
- [x] **Phase 1** — Home static layout
- [x] **Phase 2** — Projects static layout
- [ ] **Phase 3** — About Me static + scroll
- [ ] **Phase 4** — View navigation
- [ ] **Phase 5** — Scroll arrow
- [ ] **Phase 6** — Transitions & animations
- [ ] **Phase 7** — Polish & QA
