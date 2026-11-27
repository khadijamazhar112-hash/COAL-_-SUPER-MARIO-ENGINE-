# 🍄 Super Mario Engine - x86 Assembly

A retro 2D Super Mario game engine built entirely from scratch in **x86 Assembly Language** for the **Computer Organization and Assembly Language (COAL)** course.

---

## 🎮 Overview

This project recreates classic Super Mario mechanics using pure low-level assembly language. It features custom character movement, jump physics, collision detection, sprite rendering, and retro DOS graphics running via DOSBox.

---

## ✨ Features

- 🏃 **Player Movement:** Smooth walking, running, and jump physics.
- 🧱 **Collision Detection:** Tile-based collisions (ground, blocks, obstacles).
- 🎨 **Retro DOS Graphics:** Rendered using VGA/BIOS video interrupts (INT 10h).
- ⌨️ **Keyboard Input:** Real-time, responsive controls via BIOS keyboard interrupts (INT 16h).
- 🏆 **Score & Lives System:** Dynamic on-screen HUD for score, coins, and lives.

---

## 🛠️ Tech Stack & Tools

- **Language:** x86 Assembly
- **Assembler:** MASM (Macro Assembler)
- **Environment:** DOSBox (16-bit DOS Emulation)
- **Platform:** Windows

---

## 🕹️ Controls

| Key | Action |
| :--- | :--- |
| **Arrow Right / D** | Move Right |
| **Arrow Left / A** | Move Left |
| **Spacebar / W** | Jump |
| **Esc** | Exit Game |

---

## 🚀 How to Run

1. Open **DOSBox**.
2. Mount your project folder and run:
   ```cmd
   mount c c:\mario_project
   c:
   masm main.asm;
   link main.obj;
   main.exe
   ```

---

## 👩‍💻 Author

- **Khadija Mazhar**  
  GitHub: [@khadijamazhar112-hash](https://github.com/khadijamazhar112-hash)
