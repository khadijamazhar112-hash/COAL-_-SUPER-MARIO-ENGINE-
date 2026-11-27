; ============================================================
; FILE: src/sound.asm
; Module 9: Non-Blocking PC Speaker Sound Effects & Background Music
; ============================================================

snd_ptr         dw 0            ; pointer to active SFX note table (0 = silent)
snd_timer       db 0            ; remaining frames for active SFX note

bgm_ptr         dw 0            ; pointer to active BGM note table (0 = silent)
bgm_timer       db 0            ; remaining frames for active BGM note

; Note table format: dw PIT_DIVISOR, dw DURATION_FRAMES (0 = end of sound)
; PIT frequency = 1,193,182 Hz / divisor

sfx_jump:
    dw 5400, 2                  ; ~220 Hz (A3)
    dw 4050, 2                  ; ~294 Hz (D4)
    dw 3040, 3                  ; ~392 Hz (G4)
    dw 0

sfx_coin:
    dw 2415, 2                  ; ~494 Hz (B4)
    dw 1810, 5                  ; ~659 Hz (E5)
    dw 0

sfx_stomp:
    dw 7000, 2                  ; ~170 Hz
    dw 9500, 3                  ; ~125 Hz
    dw 0

sfx_powerup:
    dw 4560, 2                  ; ~262 Hz (C4)
    dw 3619, 2                  ; ~330 Hz (E4)
    dw 3043, 2                  ; ~392 Hz (G4)
    dw 2280, 4                  ; ~523 Hz (C5)
    dw 0

sfx_hurt:
    dw 3619, 3                  ; ~330 Hz (E4)
    dw 5423, 3                  ; ~220 Hz (A3)
    dw 7239, 4                  ; ~165 Hz (E3)
    dw 0

sfx_win:
    dw 4560, 3                  ; C4
    dw 3619, 3                  ; E4
    dw 3043, 3                  ; G4
    dw 2280, 7                  ; C5
    dw 0

; ------------------------------------------------------------
; Super Mario Bros Theme (Overworld)
; Format: dw PIT_DIVISOR, dw DURATION_FRAMES
; divisor 0, duration > 0 = Rest (silence)
; divisor 0, duration 0   = End of theme (Loop back)
; ------------------------------------------------------------
bgm_mario_theme:
    ; Intro:
    dw 1810, 2                  ; E5
    dw 0,    1                  ; rest
    dw 1810, 2                  ; E5
    dw 0,    3                  ; rest
    dw 1810, 2                  ; E5
    dw 0,    3                  ; rest
    dw 2280, 2                  ; C5
    dw 0,    1                  ; rest
    dw 1810, 3                  ; E5
    dw 0,    3                  ; rest
    dw 1522, 5                  ; G5
    dw 0,    7                  ; rest
    dw 3044, 5                  ; G4
    dw 0,    7                  ; rest

    ; Main Melody:
    dw 2280, 4                  ; C5
    dw 0,    3                  ; rest
    dw 3044, 4                  ; G4
    dw 0,    3                  ; rest
    dw 3620, 4                  ; E4
    dw 0,    3                  ; rest
    dw 2712, 3                  ; A4
    dw 0,    1                  ; rest
    dw 2416, 3                  ; B4
    dw 0,    1                  ; rest
    dw 2560, 3                  ; Bb4
    dw 0,    1                  ; rest
    dw 2712, 4                  ; A4
    dw 0,    2                  ; rest

    dw 3044, 3                  ; G4
    dw 1810, 3                  ; E5
    dw 1522, 3                  ; G5
    dw 1356, 4                  ; A5
    dw 0,    2                  ; rest
    dw 1708, 3                  ; F5
    dw 1522, 3                  ; G5
    dw 0,    2                  ; rest
    dw 1810, 4                  ; E5
    dw 0,    2                  ; rest
    dw 2280, 3                  ; C5
    dw 2032, 3                  ; D5
    dw 2416, 4                  ; B4
    dw 0,    6                  ; rest

    ; Loop marker:
    dw 0,    0

; ------------------------------------------------------------
; PlaySound: queues note table DS:SI to start on next frame tick
; ------------------------------------------------------------
PlaySound:
    mov [snd_ptr], si
    mov byte [snd_timer], 0
    ret

; ------------------------------------------------------------
; ResetBGM: restarts Mario theme music from the beginning
; ------------------------------------------------------------
ResetBGM:
    mov word [bgm_ptr], bgm_mario_theme
    mov byte [bgm_timer], 0
    ret

; ------------------------------------------------------------
; StopSound: silences PC speaker (port 61h bits 0..1 = 0)
; ------------------------------------------------------------
StopSound:
    push ax
    mov word [snd_ptr], 0
    mov byte [snd_timer], 0
    in al, 61h
    and al, 0FCh
    out 61h, al
    pop ax
    ret

; ------------------------------------------------------------
; UpdateSound: called once per frame in .game_loop
; ------------------------------------------------------------
UpdateSound:
    push ax
    push dx
    push si

    call SoundSubroutine

    pop si
    pop dx
    pop ax
    ret

; ------------------------------------------------------------
; SoundSubroutine: internal dispatcher using ret for clean jumps
; ------------------------------------------------------------
SoundSubroutine:
    ; 1. Check if SFX is actively playing
    mov si, [snd_ptr]
    cmp si, 0
    je .check_bgm_play

    ; SFX is active: check timer
    cmp byte [snd_timer], 0
    je .sfx_advance_note
    dec byte [snd_timer]
    ret

.sfx_advance_note:
    mov ax, [si]                ; read divisor
    cmp ax, 0
    je .sfx_done

    mov dl, [si + 2]            ; read duration
    mov [snd_timer], dl
    add word [snd_ptr], 4       ; advance pointer

    ; Play note AX on speaker
    push ax
    mov al, 0B6h
    out 43h, al
    pop ax
    out 42h, al
    mov al, ah
    out 42h, al

    in al, 61h
    or al, 03h
    out 61h, al
    ret

.sfx_done:
    mov word [snd_ptr], 0
    mov byte [snd_timer], 0
    ; Let speaker fall through or be controlled by BGM

.check_bgm_play:
    cmp byte [game_state], STATE_PLAYING
    jne .bgm_mute_out

    mov si, [bgm_ptr]
    cmp si, 0
    jne .bgm_has_active_ptr
    mov si, bgm_mario_theme
    mov [bgm_ptr], si
    mov byte [bgm_timer], 0

.bgm_has_active_ptr:
    cmp byte [bgm_timer], 0
    je .bgm_advance_note
    dec byte [bgm_timer]
    ret

.bgm_advance_note:
    mov ax, [si]                ; read PIT divisor
    mov dl, [si + 2]            ; read duration

    ; Check for end of loop (divisor 0, duration 0)
    cmp ax, 0
    jne .bgm_play_freq
    cmp dl, 0
    jne .bgm_is_rest

    ; End reached -> loop back to beginning:
    mov si, bgm_mario_theme
    mov [bgm_ptr], si
    mov ax, [si]
    mov dl, [si + 2]

.bgm_play_freq:
    mov [bgm_timer], dl
    add word [bgm_ptr], 4

    ; Program PIT Channel 2
    push ax
    mov al, 0B6h
    out 43h, al
    pop ax
    out 42h, al
    mov al, ah
    out 42h, al

    in al, 61h
    or al, 03h
    out 61h, al
    ret

.bgm_is_rest:
    mov [bgm_timer], dl
    add word [bgm_ptr], 4
    ; Rest = mute speaker
.bgm_mute_out:
    in al, 61h
    and al, 0FCh
    out 61h, al
    ret
