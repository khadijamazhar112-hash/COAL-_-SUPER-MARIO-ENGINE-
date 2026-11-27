; ============================================================
; FILE: src/ui.asm
; Module 8: Crisp Thin-Font HUD & State Banners
; ============================================================

hud_dirty       db 1
prev_hud_score  dw 0FFFFh
prev_hud_coins  db 0FFh
prev_hud_lives  db 0FFh
prev_hud_hp     db 0FFh
prev_hud_level  db 0FFh
prev_hud_time   dw 0FFFFh

str_title       db "SUPER MARIO ENGINE", 0
str_opt_start_s db "> START GAME", 0
str_opt_start   db "  START GAME", 0
str_diff_label_s db "> DIFFICULTY: ", 0
str_diff_label   db "  DIFFICULTY: ", 0
str_diff_easy    db "< EASY >", 0
str_diff_med     db "< MEDIUM >", 0
str_diff_hard    db "< HARD >", 0
str_opt_exit_s  db "> EXIT", 0
str_opt_exit    db "  EXIT", 0
str_team        db "   PRESS ENTER TO START", 0

str_gameover    db "G A M E   O V E R", 0
str_final_score db "FINAL SCORE:", 0
str_coins_label db "COINS:", 0
str_time_label  db "TIME:", 0
str_to_next     db "PRESS ENTER FOR WORLD 1-2", 0
str_to_title    db "PRESS ENTER FOR THE TITLE", 0

str_world       db "WORLD 1-1", 0
str_cross       db "X", 0
str_lives_left  db "LIVES LEFT", 0

str_win         db "LEVEL COMPLETE!", 0
str_win_1       db "WORLD 1-1 COMPLETE!", 0
str_win_2       db "GAME BEATEN! YOU WIN!", 0

str_hud_score   db "SCORE", 0
str_hud_coins   db "COINS", 0
str_hud_world   db "WORLD", 0
str_hud_time    db "TIME", 0
str_hud_lives   db "LIVES", 0
str_hud_health  db "HEALTH", 0

str_level_1     db "1-1", 0
str_level_2     db "1-2", 0

; ------------------------------------------------------------
; Thin 5x7 Bitmap Font (1-pixel strokes, ASCII 32..90)
; Each character is 7 bytes (rows 0..6), top 5 bits used
; ------------------------------------------------------------
font_5x7:
    db 00h,00h,00h,00h,00h,00h,00h ; 32 ' '
    db 20h,20h,20h,20h,20h,00h,20h ; 33 '!'
    times 11*7 db 00h              ; 34..44 (unused punctuation)
    db 00h,00h,00h,0F8h,00h,00h,00h ; 45 '-'
    db 00h,00h,00h,00h,00h,30h,30h ; 46 '.'
    db 08h,10h,10h,20h,40h,40h,80h ; 47 '/'
    db 70h,88h,98h,0A8h,0C8h,88h,70h ; 48 '0'
    db 20h,60h,20h,20h,20h,20h,70h ; 49 '1'
    db 70h,88h,08h,30h,40h,80h,0F8h ; 50 '2'
    db 70h,88h,08h,30h,08h,88h,70h ; 51 '3'
    db 10h,30h,50h,90h,0F8h,10h,10h ; 52 '4'
    db 0F8h,80h,0F0h,08h,08h,88h,70h ; 53 '5'
    db 30h,40h,80h,0F0h,88h,88h,70h ; 54 '6'
    db 0F8h,08h,10h,20h,40h,40h,40h ; 55 '7'
    db 70h,88h,88h,70h,88h,88h,70h ; 56 '8'
    db 70h,88h,88h,78h,08h,10h,60h ; 57 '9'
    db 00h,30h,30h,00h,30h,30h,00h ; 58 ':'
    times 3*7 db 00h               ; 59..61
    db 80h,40h,20h,10h,20h,40h,80h ; 62 '>'
    times 2*7 db 00h               ; 63..64
    db 20h,50h,88h,88h,0F8h,88h,88h ; 65 'A'
    db 0F0h,88h,88h,0F0h,88h,88h,0F0h ; 66 'B'
    db 70h,88h,80h,80h,80h,88h,70h ; 67 'C'
    db 0E0h,90h,88h,88h,88h,90h,0E0h ; 68 'D'
    db 0F8h,80h,80h,0F0h,80h,80h,0F8h ; 69 'E'
    db 0F8h,80h,80h,0F0h,80h,80h,80h ; 70 'F'
    db 70h,88h,80h,0B8h,88h,88h,78h ; 71 'G'
    db 88h,88h,88h,0F8h,88h,88h,88h ; 72 'H'
    db 70h,20h,20h,20h,20h,20h,70h ; 73 'I'
    db 38h,10h,10h,10h,10h,90h,60h ; 74 'J'
    db 88h,90h,0A0h,0C0h,0A0h,90h,88h ; 75 'K'
    db 80h,80h,80h,80h,80h,80h,0F8h ; 76 'L'
    db 88h,0D8h,0A8h,0A8h,88h,88h,88h ; 77 'M'
    db 88h,0C8h,0A8h,98h,88h,88h,88h ; 78 'N'
    db 70h,88h,88h,88h,88h,88h,70h ; 79 'O'
    db 0F0h,88h,88h,0F0h,80h,80h,80h ; 80 'P'
    db 70h,88h,88h,88h,0A8h,90h,68h ; 81 'Q'
    db 0F0h,88h,88h,0F0h,0A0h,90h,88h ; 82 'R'
    db 70h,88h,80h,70h,08h,88h,70h ; 83 'S'
    db 0F8h,20h,20h,20h,20h,20h,20h ; 84 'T'
    db 88h,88h,88h,88h,88h,88h,70h ; 85 'U'
    db 88h,88h,88h,88h,88h,50h,20h ; 86 'V'
    db 88h,88h,88h,0A8h,0A8h,0D8h,88h ; 87 'W'
    db 88h,88h,50h,20h,50h,88h,88h ; 88 'X'
    db 88h,88h,50h,20h,20h,20h,20h ; 89 'Y'
    db 0F8h,08h,10h,20h,40h,80h,0F8h ; 90 'Z'

; ------------------------------------------------------------
; InitUI: resets HUD tracking flags
; ------------------------------------------------------------
InitUI:
    mov byte [hud_dirty], 1
    mov word [prev_hud_score], 0FFFFh
    mov byte [prev_hud_coins], 0FFh
    mov byte [prev_hud_lives], 0FFh
    mov byte [prev_hud_hp], 0FFh
    mov byte [prev_hud_level], 0FFh
    mov word [prev_hud_time], 0FFFFh
    ret

; ------------------------------------------------------------
; DrawChar8: draws thin 5x7 ASCII char AL at (BX=x, DX=y)
;            in color CL into [fb_seg]
; ------------------------------------------------------------
DrawChar8:
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    ; Support lowercase letters by converting to uppercase
    cmp al, 'a'
    jb .chk_ascii
    cmp al, 'z'
    ja .chk_ascii
    sub al, 20h

.chk_ascii:
    sub al, 32
    jb .dc_done
    cmp al, 58
    ja .dc_done

    xor ah, ah
    mov si, ax
    shl si, 3
    sub si, ax                  ; SI = (AL - 32) * 7
    add si, font_5x7

    mov ch, 7                   ; 7 rows
.dc_row:
    lodsb
    mov ah, al
    push bx
    mov di, 5                   ; 5 columns
.dc_col:
    shl ah, 1
    jnc .dc_skip
    xor al, al
    mov al, cl
    push bx
    push dx
    push ax
    call PutPixel
.dc_skip:
    inc bx
    dec di
    jnz .dc_col
    pop bx
    inc dx
    dec ch
    jnz .dc_row

.dc_done:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; ------------------------------------------------------------
; DrawString: draws null-terminated string DS:SI at (BX=x, DX=y)
;             with 6px character spacing (5px glyph + 1px gap)
; ------------------------------------------------------------
DrawString:
    push ax
    push bx
    push si
.ds_loop:
    lodsb
    cmp al, 0
    je .ds_done
    call DrawChar8
    add bx, 6
    jmp .ds_loop
.ds_done:
    pop si
    pop bx
    pop ax
    ret

; ------------------------------------------------------------
; DrawNumber: draws unsigned 16-bit AX padded to CH digits
;             at (BX=x, DX=8) in white
; ------------------------------------------------------------
DrawNumber:
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov cl, ch
    xor ch, ch
    mov di, cx                  ; DI = target digit count
    xor si, si                  ; SI = digits pushed so far
    mov cx, 10
.dn_div:
    xor dx, dx
    div cx
    add dl, '0'
    push dx
    inc si
    cmp si, di
    jb .dn_div

    mov cl, COL_TEXT
    mov dx, 8
.dn_print:
    pop ax
    call DrawChar8
    add bx, 6
    dec si
    jnz .dn_print

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; ------------------------------------------------------------
; DrawHeart: draws a 7x6 pixel heart icon at (BX=x, DX=y)
;            AL = 1: filled red heart with white shine (Super / HP>=1)
;            AL = 0: empty heart outline (Dark Red)
; ------------------------------------------------------------
heart_filled_data:
    db 01100110b                ; row 0: .XX.XX.
    db 11111111b                ; row 1: XXXXXXX
    db 11111111b                ; row 2: XXXXXXX
    db 01111110b                ; row 3: .XXXXX.
    db 00111100b                ; row 4: ..XXX..
    db 00011000b                ; row 5: ...X...

heart_empty_data:
    db 01100110b                ; row 0: .XX.XX.
    db 10010010b                ; row 1: X..X..X
    db 10000010b                ; row 2: X.....X
    db 01000100b                ; row 3: .X...X.
    db 00101000b                ; row 4: ..X.X..
    db 00010000b                ; row 5: ...X...

DrawHeart:
    push bp
    mov bp, sp
    sub sp, 2                   ; [bp-2] = is_filled (0 or 1)
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov [bp-2], al              ; save filled flag

    mov si, heart_empty_data
    mov cl, 4                   ; dark red / maroon outline for empty
    cmp byte [bp-2], 1
    jne .dh_setup
    mov si, heart_filled_data
    mov cl, 12                  ; bright red for filled

.dh_setup:
    mov ch, 6                   ; 6 rows
.dh_row_loop:
    lodsb
    mov ah, al                  ; AH = bit pattern for this row
    push bx
    mov di, 7                   ; 7 columns
.dh_col_loop:
    shl ah, 1
    jnc .dh_skip_col

    mov al, cl                  ; AL = heart color (12 or 4)

    ; If filled and row index 1 and col index 1: draw white arcade shine (15)
    cmp byte [bp-2], 1
    jne .dh_draw_px
    cmp ch, 5                   ; row 1
    jne .dh_draw_px
    cmp di, 6                   ; col 1
    jne .dh_draw_px
    mov al, 15                  ; white shine dot

.dh_draw_px:
    push bx
    push dx
    push ax
    call PutPixel               ; PutPixel draws pixel and cleans up stack (ret 6)

.dh_skip_col:
    inc bx
    dec di
    jnz .dh_col_loop

    pop bx
    inc dx
    dec ch
    jnz .dh_row_loop

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    mov sp, bp
    pop bp
    ret

; ------------------------------------------------------------
; UpdateTimerAndHUD: updates 1-second timer and redraws HUD
;                    immediately whenever score, coins, lives,
;                    hp, level or time changes, setting hud_dirty = 1
; ------------------------------------------------------------
UpdateTimerAndHUD:
    push ax
    push bx
    push cx
    push dx
    push si

    cmp byte [game_state], STATE_PLAYING
    jne .chk_values

    inc byte [sec_ticks]
    cmp byte [sec_ticks], TICKS_PER_SEC
    jb .chk_values
    mov byte [sec_ticks], 0

    cmp word [time_left], 0
    je .time_up
    dec word [time_left]
    mov byte [hud_dirty], 1
    jmp .chk_values

.time_up:
    call KillMario

.chk_values:
    mov ax, [score_lo]
    cmp ax, [prev_hud_score]
    jne .mark_dirty
    mov al, [coins]
    cmp al, [prev_hud_coins]
    jne .mark_dirty
    mov al, [lives]
    cmp al, [prev_hud_lives]
    jne .mark_dirty
    mov al, [hp]
    cmp al, [prev_hud_hp]
    jne .mark_dirty
    mov al, [current_level]
    cmp al, [prev_hud_level]
    jne .mark_dirty
    mov ax, [time_left]
    cmp ax, [prev_hud_time]
    jne .mark_dirty
    cmp byte [hud_dirty], 1
    jne near .uth_done

.mark_dirty:
    mov byte [hud_dirty], 1     ; tell mario.asm to copy top HUD strip to VGA!
    mov ax, [score_lo]
    mov [prev_hud_score], ax
    mov al, [coins]
    mov [prev_hud_coins], al
    mov al, [lives]
    mov [prev_hud_lives], al
    mov al, [hp]
    mov [prev_hud_hp], al
    mov al, [current_level]
    mov [prev_hud_level], al
    mov ax, [time_left]
    mov [prev_hud_time], ax

    ; Clear HUD bar (0, 0, 320, 16) in [fb_seg]
    push 0
    push 0
    push SCREEN_W
    push HUD_HEIGHT
    push COL_HUD
    call FillRect

    ; Row 1 (Y=1): Crisp thin labels matching Section 5.14 & Figure 2
    mov cl, COL_TEXT
    mov dx, 1

    mov si, str_hud_score
    mov bx, 12
    call DrawString

    mov si, str_hud_coins
    mov bx, 66
    call DrawString

    mov si, str_hud_world
    mov bx, 114
    call DrawString

    mov si, str_hud_time
    mov bx, 162
    call DrawString

    mov si, str_hud_lives
    mov bx, 208
    call DrawString

    mov si, str_hud_health
    mov bx, 258
    call DrawString

    ; Row 2 (Y=8): Values aligned under labels
    ; 1. SCORE (6 digits zero-padded)
    mov ax, [score_lo]
    mov bx, 12
    mov dx, 8
    mov ch, 6
    mov cl, COL_TEXT
    call DrawNumberAt

    ; 2. COINS ('X' + 2 digits)
    mov al, 'X'
    mov bx, 66
    mov dx, 8
    mov cl, COL_TEXT
    call DrawChar8

    mov al, [coins]
    xor ah, ah
    mov bx, 72
    mov dx, 8
    mov ch, 2
    mov cl, COL_TEXT
    call DrawNumberAt

    ; 3. WORLD ("1-1" or "1-2")
    mov si, str_level_1
    cmp byte [current_level], 2
    jne .draw_level_str
    mov si, str_level_2
.draw_level_str:
    mov bx, 114
    mov dx, 8
    mov cl, COL_TEXT
    call DrawString

    ; 4. TIME (3 digits)
    mov ax, [time_left]
    mov bx, 162
    mov dx, 8
    mov ch, 3
    mov cl, COL_TEXT
    call DrawNumberAt

    ; 5. LIVES ('X' + number)
    mov al, 'X'
    mov bx, 208
    mov dx, 8
    mov cl, COL_TEXT
    call DrawChar8

    mov al, [lives]
    xor ah, ah
    mov bx, 214
    mov dx, 8
    mov ch, 1
    mov cl, COL_TEXT
    call DrawNumberAt

    ; 6. HEALTH (2 Hearts at Y=8, Section 5.1 & 5.14)
    ; Heart 1 (filled if hp >= 1, empty if hp < 1)
    mov al, 0
    cmp byte [hp], 1
    jb .h1_val
    mov al, 1
.h1_val:
    mov bx, 264
    mov dx, 8
    call DrawHeart

    ; Heart 2 (filled if hp >= 2, empty if hp < 2)
    mov al, 0
    cmp byte [hp], 2
    jb .h2_val
    mov al, 1
.h2_val:
    mov bx, 276
    mov dx, 8
    call DrawHeart

.uth_done:
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; ------------------------------------------------------------
; DrawStateBanner: draws centered Title / Win / Game Over box
; ------------------------------------------------------------
; ------------------------------------------------------------
; DrawNumberAt: draws number AX padded to CH digits at (BX=x, DX=y) in CL
; ------------------------------------------------------------
DrawNumberAt:
    push bp
    mov bp, sp
    sub sp, 4                   ; [bp-2] = Y, [bp-4] = Color
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    mov [bp - 2], dx            ; save target Y coordinate
    mov [bp - 4], cl            ; save target Color (CL)

    mov cl, ch
    xor ch, ch
    mov di, cx                  ; DI = target digits count
    xor si, si                  ; count pushed
    mov cx, 10
.dna_div:
    xor dx, dx
    div cx
    add dl, '0'
    push dx
    inc si
    cmp si, di
    jb .dna_div

.dna_print:
    pop ax
    mov dx, [bp - 2]            ; restore target Y
    mov cl, [bp - 4]            ; restore target Color
    call DrawChar8
    add bx, 6
    dec si
    jnz .dna_print

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    mov sp, bp
    pop bp
    ret

; ------------------------------------------------------------
; DrawStateBanner: draws Title / Game Over / Life-Lost / Win screens
; ------------------------------------------------------------
DrawStateBanner:
    push ax
    push bx
    push cx
    push dx
    push si

    mov al, [game_state]
    cmp al, STATE_PLAYING
    jne .dsb_not_playing
    jmp near .dsb_done
.dsb_not_playing:

    cmp al, STATE_TITLE
    jne .dsb_not_title
    jmp near .banner_title
.dsb_not_title:
    cmp al, STATE_LIFELOST
    jne .dsb_not_lifelost
    jmp near .banner_lifelost
.dsb_not_lifelost:
    cmp al, STATE_GAMEOVER
    jne .dsb_not_gameover
    jmp near .banner_gameover
.dsb_not_gameover:
    cmp al, STATE_WIN
    jne .dsb_not_win
    jmp near .banner_win
.dsb_not_win:
    jmp near .dsb_done

.banner_title:
    ; Outer white border box: X=45, Y=30, W=230, H=125
    push 45
    push 30
    push 230
    push 125
    push 15
    call FillRect

    push 47
    push 32
    push 226
    push 121
    push 0
    call FillRect

    ; Game Title
    mov cl, 12                   ; bright red
    mov si, str_title
    mov bx, 105
    mov dx, 45
    call DrawString

    ; Item 0: START GAME (Y = 68)
    mov cl, 7
    mov si, str_opt_start
    cmp byte [menu_choice], 0
    jne .draw_opt_start
    mov cl, 14                   ; yellow if selected
    mov si, str_opt_start_s
.draw_opt_start:
    mov bx, 100
    mov dx, 68
    call DrawString

    ; Item 1: DIFFICULTY (Y = 86)
    mov cl, 7
    mov si, str_diff_label
    cmp byte [menu_choice], 1
    jne .draw_opt_diff
    mov cl, 14                   ; yellow if selected
    mov si, str_diff_label_s
.draw_opt_diff:
    mov bx, 76
    mov dx, 86
    call DrawString

    ; Difficulty mode text (< EASY >, < MEDIUM >, < HARD >) at BX = 160, DX = 86
    mov cl, 10                   ; green for Easy
    mov si, str_diff_easy
    cmp byte [difficulty], 0
    je .draw_diff_val
    mov cl, 14                   ; yellow for Medium
    mov si, str_diff_med
    cmp byte [difficulty], 1
    je .draw_diff_val
    mov cl, 12                   ; red for Hard
    mov si, str_diff_hard
.draw_diff_val:
    mov bx, 160
    mov dx, 86
    call DrawString

    ; Item 2: EXIT (Y = 104)
    mov cl, 7
    mov si, str_opt_exit
    cmp byte [menu_choice], 2
    jne .draw_opt_exit
    mov cl, 14                   ; yellow if selected
    mov si, str_opt_exit_s
.draw_opt_exit:
    mov bx, 100
    mov dx, 104
    call DrawString

.title_team:
    mov cl, 10                   ; bright green
    mov si, str_team
    mov bx, 80
    mov dx, 126
    call DrawString
    jmp .dsb_done

.banner_lifelost:
    ; Full black screen (Figure 7b)
    push 0
    push 0
    push 320
    push 200
    push 0
    call FillRect

    mov cl, 15
    mov si, str_world
    mov bx, 133
    mov dx, 75
    call DrawString

    ; Mario icon + X [lives]
    mov si, spr_mario_small_stand
    mov bx, 140
    mov dx, 95
    call DrawSprite16

    mov cl, 15
    mov si, str_cross
    mov bx, 164
    mov dx, 100
    call DrawString

    mov al, [lives]
    xor ah, ah
    mov ch, 1
    mov bx, 175
    mov dx, 100
    mov cl, 15
    call DrawNumberAt

    mov cl, 15
    mov si, str_lives_left
    mov bx, 126
    mov dx, 130
    call DrawString
    jmp .dsb_done

.banner_gameover:
    ; Full screen black (Figure 11)
    push 0
    push 0
    push 320
    push 200
    push 0
    call FillRect

    ; Double border (orange/red)
    push 40
    push 30
    push 240
    push 140
    push 42
    call FillRect

    push 42
    push 32
    push 236
    push 136
    push 0
    call FillRect

    ; Title: G A M E   O V E R
    mov cl, 40                   ; red
    mov si, str_gameover
    mov bx, 106
    mov dx, 55
    call DrawString

    ; Final Score: [score]
    mov cl, 15
    mov si, str_final_score
    mov bx, 90
    mov dx, 85
    call DrawString

    mov ax, [score_lo]
    mov ch, 6
    mov bx, 175
    mov dx, 85
    mov cl, 14                   ; yellow
    call DrawNumberAt

    ; Coins: [coins]
    mov cl, 15
    mov si, str_coins_label
    mov bx, 90
    mov dx, 105
    call DrawString

    mov al, [coins]
    xor ah, ah
    mov ch, 2
    mov bx, 135
    mov dx, 105
    mov cl, 14
    call DrawNumberAt

    ; Time: 000
    mov cl, 15
    mov si, str_time_label
    mov bx, 165
    mov dx, 105
    call DrawString

    mov ax, [time_left]
    mov ch, 3
    mov bx, 205
    mov dx, 105
    mov cl, 14
    call DrawNumberAt

    ; Instruction
    mov cl, 10                   ; green
    mov si, str_to_title
    mov bx, 85
    mov dx, 140
    call DrawString
    jmp .dsb_done

.banner_win:
    push 40
    push 30
    push 240
    push 140
    push 15
    call FillRect

    push 42
    push 32
    push 236
    push 136
    push 0
    call FillRect

    mov cl, 14
    mov si, str_win_1
    cmp byte [current_level], 1
    je .draw_win_title
    mov si, str_win_2
.draw_win_title:
    mov bx, 95
    mov dx, 55
    call DrawString

    mov cl, 15
    mov si, str_final_score
    mov bx, 90
    mov dx, 85
    call DrawString

    mov ax, [score_lo]
    mov ch, 6
    mov bx, 175
    mov dx, 85
    mov cl, 14
    call DrawNumberAt

    mov cl, 15
    mov si, str_coins_label
    mov bx, 90
    mov dx, 105
    call DrawString

    mov al, [coins]
    xor ah, ah
    mov ch, 2
    mov bx, 135
    mov dx, 105
    mov cl, 14
    call DrawNumberAt

    mov cl, 10
    mov si, str_to_next
    cmp byte [current_level], 1
    je .draw_win_inst
    mov si, str_to_title
.draw_win_inst:
    mov bx, 78
    mov dx, 140
    call DrawString
    jmp .dsb_done

.dsb_done:
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
