# 🍄 Super Mario Engine - x86 Assembly (16-bit DOSBox / NASM)

[![Language](https://img.shields.io/badge/Language-x86%20Assembly-red.svg)](https://en.wikipedia.org/wiki/X86_assembly_language)
[![Platform](https://img.shields.io/badge/Platform-DOSBox%20%2F%20MS--DOS-orange.svg)](https://www.dosbox.com/)
[![Video Mode](https://img.shields.io/badge/Graphics-VGA%20Mode%2013h%20(320x200)-blue.svg)](#)
[![Assembler](https://img.shields.io/badge/Assembler-NASM-brightgreen.svg)](https://www.nasm.us/)
[![Author](https://img.shields.io/badge/Author-Khadija%20Mazhar-purple.svg)](https://github.com/khadijamazhar112-hash)

A complete, feature-rich retro **2D Super Mario Engine** built from scratch in pure **16-bit Real Mode x86 Assembly** targeting DOSBox. The engine features custom 8.8 fixed-point physics, tile-based AABB collision detection, double-buffered VGA Mode 13h graphics, smooth horizontal scrolling, hardware interrupt handlers (INT 09h keyboard & INT 1Ch timer), enemy AI, and an interrupt-driven PC Speaker audio synthesizer.

---

## 👩‍💻 Author & Project Info

- **Developer:** Khadija Mazhar ([@khadijamazhar112-hash](https://github.com/khadijamazhar112-hash))
- **Course:** Computer Organization & Assembly Language (COAL)
- **Target Architecture:** 16-bit Real Mode x86 Assembly (`.COM` flat binary, 64KB single segment)
- **Display Standard:** VGA Mode 13h (320 × 200 resolution, 256 indexed colors)

---

## 📁 Source Code & File Breakdown (`/src`)

The engine is engineered with a clean modular structure under the `src/` directory:

| File | Purpose & Responsibilities |
| :--- | :--- |
| **`mario.asm`** | **Main Entry Point & Game Loop:** Initializes segment registers, sets video mode, coordinates the main game loop, synchronizes frame rate with timer interrupts, and safely restores DOS text mode upon exit. |
| **`video.asm`** | **VGA Graphics & Double Buffering:** Initializes VGA Mode 13h (`INT 10h, AL=13h`), maintains a 64KB off-screen buffer in RAM to prevent screen tearing/flickering, and transfers frames to VRAM (`0A000h`) via `REP MOVSW`. |
| **`sprites.asm`** | **Sprite Bitmaps & Blitter:** Stores raw 16×16 pixel bitmaps for Small Mario, Super Mario, Goombas, Koopa Troopas, `?` Mystery Blocks, Bricks, Coins, and the Flagpole with transparent background rendering. |
| **`camera.asm`** | **Horizontal Scrolling Engine:** Manages camera viewport offset tracking Mario’s position, handles background tile positioning, and prevents backward scrolling. |
| **`level.asm`** | **Level Data & Tile Mapping:** Contains byte-encoded level matrices for **World 1-1 (Overworld)** and **World 1-2 (Underground)** with IDs for terrain, pipes, question blocks, and breakable bricks. |
| **`physics.asm`** | **8.8 Fixed-Point Physics:** Sub-pixel precision physics handling horizontal acceleration, friction, gravity, terminal velocity, and variable jump height based on key-hold duration. |
| **`collide.asm`** | **AABB Collision Detection:** Axis-Aligned Bounding Box routines for detecting interactions with solid ground, pipe boundaries, head-bumping blocks from below, and landing on enemy heads. |
| **`enemies.asm`** | **Enemy AI & Logic:** Implements behavior routines for patrolling **Goombas** and **Koopa Troopas**, stomping squashes, shell retreat, shell kick speeds, and off-screen despawning. |
| **`items.asm`** | **Interactive Items & Power-Ups:** Handles Mystery `?` blocks, bouncing mushrooms, collected coin pop-up animations, and Mario’s transformation from Small to Super Mario. |
| **`input.asm`** | **Hardware Keyboard ISR (INT 09h):** Low-level custom interrupt service routine reading raw scan codes from Port `60h` to support simultaneous multi-key inputs (Sprint + Jump + Move Right) with zero lag. |
| **`sound.asm`** | **PC Speaker Synthesizer (PIT 8253 & PPI 8255):** Hardware audio driver using Port `42h` and `61h`. Non-blocking background music player playing the iconic Overworld Mario theme alongside SFX (jump, stomp, coin, powerup). |
| **`states.asm`** | **Game State Machine:** Coordinates transitions between `TITLE_SCREEN`, `LEVEL_START`, `IN_GAME`, `LIFE_LOST`, `GAME_OVER`, and `VICTORY_SCREEN`. |
| **`ui.asm`** | **HUD & Typography:** Draws the real-time HUD (Score, Coin count, World indicator, and 3-digit countdown timer), title menu screens, and final Game Over stats. |
| **`polish.asm`** | **Visual Polish:** Block-bump bounce animations, coin sparkle particles, death fall sequences, and victory flag drop animations. |

---

## 🕹️ Controls & Input Mapping

Dual key mapping supports both Arrow keys and WASD:

| Action | Primary Key | Secondary Key | Description |
| :--- | :--- | :--- | :--- |
| **Move Left** | `Left Arrow` | `A` | Accelerate Mario left |
| **Move Right** | `Right Arrow` | `D` | Accelerate Mario right |
| **Jump** | `Spacebar` | `W` / `Up Arrow` | Jump (variable height by holding) |
| **Crouch** | `Down Arrow` | `S` | Duck / Crouch (when Super Mario) |
| **Sprint / Run** | `Left Shift` | — | Boost maximum running speed |
| **Menu Navigate** | `Up` / `Down` | `W` / `S` | Navigate Title Screen options |
| **Select / Confirm** | `Enter` | — | Select option / restart game |
| **Quit / Return** | `Esc` | — | In-game returns to Title; in Title exits to DOS |

---

## 🔬 Viva Demo & Debug Hotkeys

Built-in shortcuts to demonstrate core requirements during project viva:

- **`T` Key:** Instantly sets the countdown timer (`time_left`) to **5 seconds** (demonstrates countdown tick and time-up death handling).
- **`C` Key:** Instantly sets collected coins to **99** (hitting the next coin awards a 1-Up life bonus and resets the counter).
- **`L` Key:** Sets Mario's remaining lives to **1** (dying once directly showcases the complete **Game Over** screen).

---

## 🎮 Key Gameplay Mechanics

1. **Title Screen & State Management:** Clean bordered menu with interactive selection and safe return to DOS text mode (`INT 10h, AL=03h`).
2. **Double-Buffering & Zero Flicker:** Frames are rendered into an off-screen RAM buffer before being copied to VGA segment `0A000h` during vertical blank.
3. **Enemy Variety & Mechanics:** Goombas (squashed upon stomp) and Koopa Troopas (retract into shells that can be kicked).
4. **Scoring & Economy:**
   - Stomping Goomba: `+100` pts
   - Coin Collection: `+200` pts, `+1` coin
   - Mushroom Power-Up: `+1000` pts (Transforms Small Mario into Super Mario)
   - Flagpole Finish: Base `+500` pts + remaining time bonus (`time_left × 50`)
5. **Interrupt-Driven Sound Synthesizer:** Non-blocking continuous music playback via 8253 PIT Channel 2 (Port `42h`) and 8255 PPI (Port `61h`).

---

## 🚀 How to Build & Run

### Quick Run:
Double-click **`run.bat`** (automatically launches DOSBox and executes `MARIO.COM`).

### Manual Compilation via DOSBox:
1. Open **DOSBox**.
2. Mount your project folder:
   ```cmd
   mount c c:\mario_project
   c:
   ```
3. Compile using NASM:
   ```cmd
   nasm -f bin src\mario.asm -o MARIO.COM
   ```
4. Run the executable:
   ```cmd
   MARIO.COM
   ```

---

## 📂 Repository Directory Structure

```text
├── assets/                  # Game graphics & reference material
├── docs/                    # Project documentation & report
├── misc/                    # Utility scripts and tools
├── src/                     # Core Assembly Source Code
│   ├── camera.asm           # Smooth scrolling camera
│   ├── collide.asm          # AABB collision engine
│   ├── enemies.asm          # Goomba & Koopa AI
│   ├── input.asm            # INT 09h Hardware keyboard handler
│   ├── items.asm            # ? blocks, mushrooms, coins
│   ├── level.asm            # World 1-1 & 1-2 tilemaps
│   ├── mario.asm            # Main entry point & game loop
│   ├── physics.asm          # 8.8 fixed-point sub-pixel physics
│   ├── polish.asm           # Particle & visual effects
│   ├── sound.asm            # PC Speaker audio synthesizer
│   ├── sprites.asm          # Sprite bitmaps & blitter
│   ├── states.asm           # Game state machine
│   ├── ui.asm               # HUD, timer, and score drawing
│   └── video.asm            # VGA Mode 13h double buffering
├── build_dosbox.bat         # Automated build script
├── make.bat                 # Assembler build script
├── run.bat                  # One-click DOSBox launcher
├── MARIO.COM                # Compiled 16-bit executable binary
└── README.md                # Project documentation
```

---

## 📜 License
This project was developed for educational purposes as part of the Computer Organization and Assembly Language (COAL) university curriculum. All original Super Mario Bros. assets and trademarks belong to Nintendo.
