# SUPER MARIO ENGINE - x86 Assembly (DOSBox / NASM)
**Course:** EL2003 Computer Organization & Assembly Language  
**Target:** 16-bit Real Mode x86 Assembly (`.COM` binary, DOSBox, VGA Mode 13h 320x200 256 colors)  
**Section:** BCS-3B (Fall 2026)  

### Team Members:
- **Khadija Mazhar (25F-0532)** — Modules 1 – 8 (Foundation, Video Mode, Tile Maps, Sprites, Double Buffering, Scrolling Camera, Hardware Keyboard INT 09h, Timer INT 1Ch)
- **Amna Ibrar (25F-0598)** — Modules 9 – 15 + Bonus (8.8 Fixed-Point Physics, Collision, Enemies AI, Blocks & Mushrooms, 32-bit Scoring & Dual-Heart HUD, State Machine, Difficulty Engine, World 1-2 Underground)

---

## 1. Quick Start & Execution

- **Run Game:** Double-click `run.bat` (launches DOSBox and runs `MARIO.COM` automatically).
- **Build / Recompile:** Double-click `build_dosbox.bat` (mounts directory and compiles `MARIO.COM` with `nasm.exe`).
- **Complete Project Report:** Available in `docs/COAL_Project_Report_BCS_3B_25F-0532_25F-0598.doc` (MS Word format) and `docs/COAL_Project_Report_BCS_3B_25F-0532_25F-0598.md`.

---

## 2. Controls & Input Mapping

Dual control support is implemented so the game can be played comfortably using either standard Arrow keys or WASD keys:

| Action | Primary Key | Secondary Key | Description |
|---|---|---|---|
| **Move Left** | `Left Arrow` (Scan: 4Bh) | `A` (Scan: 1Eh) | Accelerate Mario left |
| **Move Right** | `Right Arrow` (Scan: 4Dh) | `D` (Scan: 20h) | Accelerate Mario right |
| **Jump** | `Spacebar` (Scan: 39h) | `Up Arrow` (Scan: 48h) / `W` (Scan: 11h) | Jump (variable height by holding) |
| **Crouch** | `Down Arrow` (Scan: 50h) | `S` (Scan: 1Fh) | Crouch (Super Mario) |
| **Sprint / Run** | `Left Shift` (Scan: 2Ah) | — | Increases maximum running speed |
| **Menu Select** | `Up` / `Down` / `W` / `S` | — | Navigate Title Screen menu options |
| **Confirm / Start** | `Enter` (Scan: 1Ch) | — | Select menu option / continue from screens |
| **Title / DOS Exit** | `Esc` (Scan: 01h) | — | In-game returns to Title; in Title exits to DOS |

---

## 3. Viva Demo & Testing Debug Hotkeys (Section 7.7)

To quickly demonstrate viva requirements to the examiner, the following hotkeys are provided:

- **`T` Key:** Instantly sets the countdown clock (`time_left`) to **5 seconds** (demonstrates countdown tick and time-up death).
- **`C` Key:** Instantly sets collected coins to **99** (hitting the next `?` block or coin gives 100 coins, proving 1-Up life bonus and coin counter reset).
- **`L` Key:** Sets Mario's remaining lives to **1** (dying once directly triggers the full **Game Over** screen).

---

## 4. Key Features & Specification Checklist

1. **Title Screen (Section 5.12, Figure 1):**
   - High-contrast bordered menu with `> START GAME` and `> EXIT` options.
   - Interactive arrow key navigation with active option highlighted in yellow.
   - Displays student roll numbers and team identification.
   - Pressing `Esc` or selecting `EXIT` safely restores DOS text mode and returns to DOS prompt.

2. **Life-Lost Screen (Section 5.8, Figure 7b):**
   - Clean black intermission screen displaying `WORLD 1-1`, Mario standing sprite, `x [lives]`, and `LIVES LEFT`.
   - Brief delay (~1.5s) before smoothly respawning Mario at starting position with level and enemies reset.

3. **Game Over Screen (Section 5.8 & 5.12, Figure 11):**
   - Triggers when all 3 lives are exhausted (via pits, enemy hits, or time expiration).
   - Displayed inside an orange-bordered frame showing `G A M E   O V E R`.
   - Shows stats: **Final Score**, **Coins Collected**, and **Time**.
   - `PRESS ENTER FOR TITLE SCREEN` allows resetting and starting a fresh game run without restarting DOSBox.

4. **Enemy Variety & Population (Section 5.15):**
   - Total of 6 enemies: **4 Goombas** (patrolling, stomping squash) and **2 Koopa Troopas** (shell bounce / retreat mechanics).

5. **Score & Economy (Section 5.14):**
   - Stomping Goomba: +100 pts.
   - Coin collection: +200 pts, +1 coin.
   - Mushroom powerup: +1000 pts (transforms Small Mario into Super Mario).
   - Flagpole completion: +500 pts base plus Time bonus (`time_left * 50`).

6. **Audio Engine & Background Music (Bonus Implementation):**
   - Custom, interrupt-driven, non-blocking PC Speaker sound synthesizer via 8253 PIT Channel 2 (Port 42h) and 8255 PPI (Port 61h).
   - Plays the iconic **Super Mario Bros Overworld background music theme** continuously during gameplay.
   - High-priority sound effects for jumping, collecting coins, stomping enemies, picking mushrooms, taking damage, and level victory.
