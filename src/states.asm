; ============================================================
; FILE: src/states.asm
; Modules 14 & 15: Title, Win, Life-Lost, Game Over & Level Reset
; ============================================================

HandleNonPlayingState:
    cmp byte [game_state], STATE_TITLE
    jne .hns_not_title
    jmp .handle_title

.hns_not_title:
    cmp byte [game_state], STATE_LIFELOST
    jne .hns_not_lifelost
    jmp .handle_lifelost

.hns_not_lifelost:
    cmp byte [game_state], STATE_GAMEOVER
    jne .hns_not_gameover
    jmp .handle_gameover

.hns_not_gameover:
    cmp byte [game_state], STATE_WIN
    jne .hns_exit_dispatcher
    jmp .handle_win
.hns_exit_dispatcher:
    ret

; ------------------------------------------------------------
; 1. TITLE SCREEN (Section 5.12, Figure 1)
;    Options: 0 = START GAME, 1 = DIFFICULTY, 2 = EXIT
; ------------------------------------------------------------
.handle_title:
    ; Count down debounce timer if active
    cmp byte [title_nav_timer], 0
    je .chk_title_keys
    dec byte [title_nav_timer]
    jmp .chk_title_enter

.chk_title_keys:
    ; --- UP KEY (SC_UP or SC_W) ---
    mov al, SC_UP
    call IsKeyDown
    jnz .nav_up
    mov al, SC_W
    call IsKeyDown
    jnz .nav_up
    jmp .chk_down

.nav_up:
    cmp byte [menu_choice], 0
    jbe .chk_down
    dec byte [menu_choice]
    mov byte [title_nav_timer], 5
    mov byte [hud_dirty], 1
    jmp .chk_title_enter

.chk_down:
    ; --- DOWN KEY (SC_DOWN or SC_S) ---
    mov al, SC_DOWN
    call IsKeyDown
    jnz .nav_down
    mov al, SC_S
    call IsKeyDown
    jnz .nav_down
    jmp .chk_diff_toggle

.nav_down:
    cmp byte [menu_choice], 2
    jae .chk_diff_toggle
    inc byte [menu_choice]
    mov byte [title_nav_timer], 5
    mov byte [hud_dirty], 1
    jmp .chk_title_enter

.chk_diff_toggle:
    ; Only toggle difficulty if cursor is on item 1 (DIFFICULTY)
    cmp byte [menu_choice], 1
    jne .chk_title_enter

    ; Left arrow (SC_LEFT or SC_A): previous difficulty
    mov al, SC_LEFT
    call IsKeyDown
    jnz .diff_prev
    mov al, SC_A
    call IsKeyDown
    jnz .diff_prev

    ; Right arrow (SC_RIGHT or SC_D) or Space: next difficulty
    mov al, SC_RIGHT
    call IsKeyDown
    jnz .diff_next
    mov al, SC_D
    call IsKeyDown
    jnz .diff_next
    mov al, SC_SPACE
    call IsKeyDown
    jnz .diff_next
    jmp .chk_title_enter

.diff_prev:
    cmp byte [difficulty], 0
    je .wrap_hard
    dec byte [difficulty]
    jmp .diff_changed
.wrap_hard:
    mov byte [difficulty], 2
    jmp .diff_changed

.diff_next:
    cmp byte [difficulty], 2
    je .wrap_easy
    inc byte [difficulty]
    jmp .diff_changed
.wrap_easy:
    mov byte [difficulty], 0

.diff_changed:
    mov byte [title_nav_timer], 6
    mov byte [hud_dirty], 1

.chk_title_enter:
    ; Esc -> Exit to DOS
    mov al, SC_ESC
    call IsKeyDown
    jnz .do_title_exit

    ; Enter
    mov al, SC_ENTER
    call IsKeyDown
    jz .render_title_state

    ; Enter pressed:
    ; If on item 0: START GAME
    cmp byte [menu_choice], 0
    je .start_with_diff

    ; If on item 1: toggle difficulty on Enter too!
    cmp byte [menu_choice], 1
    jne .chk_exit_choice
    cmp byte [title_nav_timer], 0
    jne .render_title_state
    inc byte [difficulty]
    cmp byte [difficulty], 3
    jb .diff_enter_ok
    mov byte [difficulty], 0
.diff_enter_ok:
    mov byte [title_nav_timer], 6
    mov byte [hud_dirty], 1
    jmp .render_title_state

.chk_exit_choice:
    ; If on item 2: EXIT
    cmp byte [menu_choice], 2
    je .do_title_exit

.start_with_diff:
    call NewGame
    call ResetLevel
    mov byte [game_state], STATE_PLAYING
    mov byte [hud_dirty], 1
    call ResetBGM
    ret

.do_title_exit:
    mov byte [game_state], STATE_EXIT
    ret

.render_title_state:
    call DrawStateBanner
    call FlipFullBuffer
    ret

; ------------------------------------------------------------
; 2. LIFE-LOST SCREEN (Section 5.8, Figure 7b)
; ------------------------------------------------------------
.handle_lifelost:
    call DrawStateBanner
    call FlipFullBuffer

.lifelost_timer_check:
    cmp word [death_timer], 0
    je .lifelost_respawn
    dec word [death_timer]
    ret

.lifelost_respawn:
    call ResetLevel
    mov byte [game_state], STATE_PLAYING
    mov byte [need_redraw], 1
    mov byte [hud_dirty], 1
    call RenderLevel
    call DrawEnemies
    call DrawMario
    call FlipFullBuffer
    call ResetBGM
    ret

; ------------------------------------------------------------
; 3. GAME OVER SCREEN (Section 5.8 & 5.12, Figure 11)
; ------------------------------------------------------------
.handle_gameover:
    call DrawStateBanner
    call FlipFullBuffer

.chk_gameover_key:
    mov al, SC_ENTER
    call IsKeyDown
    jz .hns_ret

    ; Enter pressed on Game Over: return to Title Screen
    mov byte [game_state], STATE_TITLE
    mov byte [menu_choice], 0
    mov byte [hud_dirty], 1
    call DrawStateBanner
    call FlipFullBuffer
    ret

; ------------------------------------------------------------
; 4. LEVEL COMPLETE / WIN SCREEN (Section 5.11, Figure 10)
; ------------------------------------------------------------
.handle_win:
    call DrawStateBanner
    call FlipFullBuffer

.chk_win_key:
    mov al, SC_ENTER
    call IsKeyDown
    jz .hns_ret

    ; If current_level == 1, advance to World 1-2!
    cmp byte [current_level], 1
    jne .win_to_title

    ; Advance to World 1-2!
    mov byte [current_level], 2
    mov byte [str_world + 8], '2'
    call ResetLevel
    mov byte [game_state], STATE_LIFELOST ; Show WORLD 1-2 intermission!
    mov word [death_timer], 45
    mov byte [hud_dirty], 1
    call DrawStateBanner
    call FlipFullBuffer
    ret

.win_to_title:
    ; Completed World 1-2 (Game Beaten): return to Title Screen
    mov byte [current_level], 1
    mov byte [str_world + 8], '1'
    mov byte [game_state], STATE_TITLE
    mov byte [menu_choice], 0
    mov byte [hud_dirty], 1
    call DrawStateBanner
    call FlipFullBuffer
    ret

.hns_ret:
    ret

; ------------------------------------------------------------
; NewGame: resets score, coins, and lives based on difficulty
; ------------------------------------------------------------
NewGame:
    mov word [score_lo], 0
    mov word [score_hi], 0
    mov byte [coins], 0
    mov byte [current_level], 1
    mov byte [str_world + 8], '1'

    ; Lives based on difficulty:
    cmp byte [difficulty], 0
    je .ng_easy
    cmp byte [difficulty], 2
    je .ng_hard
    mov byte [lives], 3         ; Medium (Standard): 3 lives
    ret
.ng_easy:
    mov byte [lives], 5         ; Easy: 5 lives
    ret
.ng_hard:
    mov byte [lives], 1         ; Hard: 1 life challenge
    ret

; ------------------------------------------------------------
; ResetLevel: restores level map, Mario, enemies, camera, clock
; ------------------------------------------------------------
ResetLevel:
    ; Set starting clock based on difficulty:
    mov word [time_left], 300   ; Medium default
    cmp byte [difficulty], 0
    jne .rl_chk_hard
    mov word [time_left], 400   ; Easy: 400 seconds
    jmp .rl_time_ok
.rl_chk_hard:
    cmp byte [difficulty], 2
    jne .rl_time_ok
    mov word [time_left], 180   ; Hard: 180 seconds
.rl_time_ok:

    mov byte [sec_ticks], 0
    call ResetMap
    call InitMario
    call InitEnemies
    mov word [camera_x], 0

    ; In Easy mode, start as Super Mario (HP = 2)!
    cmp byte [difficulty], 0
    jne .rl_small
    mov byte [form], 1          ; Super Mario
    mov byte [hp], 2            ; HP = 2
    jmp .rl_phys_ok
.rl_small:
    mov byte [form], 0          ; Small Mario
    mov byte [hp], 1            ; HP = 1
.rl_phys_ok:
    mov byte [on_ground], 1
    mov word [mario_vx], 0
    mov word [mario_vy], 0
    ret
