; ============================================================
; FILE: src/level.asm
; Module 5: Level Map Data & Fast Tile Renderer
; ============================================================

map_original:
    ; Row 0: HUD strip (y = 0..15)
    times 60 db TILE_SKY
    ; Row 1: Sky (y = 16..31)
    times 60 db TILE_SKY
    ; Row 2: Clouds (y = 32..47)
    times 3 db 0
    db 13,14,15                 ; Cloud 0 (col 3..5)
    times 2 db 0
    db 13,14,15                 ; Cloud 1 (col 8..10)
    times 16 db 0
    db 13,14,15                 ; Cloud 2 (col 27..29)
    times 13 db 0
    db 13,14,15                 ; Cloud 3 (col 43..45)
    times 14 db 0
    ; Row 3: Clouds, coins & floating bricks (y = 48..63)
    times 12 db 0
    db 11,11,11                 ; Coins (col 12..14)
    times 4 db 0
    db 13,14,15                 ; Cloud 4 (col 19..21)
    times 4 db 0
    db 2,2,3,2                  ; Floating bricks (col 26..29)
    times 5 db 0
    db 13,14,15                 ; Cloud 5 (col 35..37)
    times 12 db 0
    db 13,14,15                 ; Cloud 6 (col 50..52)
    times 7 db 0
    ; Row 4: Floating brick walls & castle top (y = 64..79)
    times 18 db 0
    db 2,3,2                    ; High brick wall (col 18..20)
    times 11 db 0
    db 2,2,3,2                  ; High brick wall (col 32..35)
    times 21 db 0
    db 20,20,20                 ; Castle battlements (col 57..59)
    ; Row 5: Stair peak, flagpole & castle wall (y = 80..95)
    times 52 db 0
    db 10                       ; Pyramid peak (col 52)
    times 2 db 0
    db 12                       ; Flagpole (col 55)
    db 0
    db 19,19,19                 ; Castle wall (col 57..59)
    ; Row 6: '?' blocks, brick walls, double-decker ledges, stairs & castle (y = 96..111)
    times 6 db 0
    db 3                        ; '?' block (col 6)
    times 2 db 0
    db 2,4,2,3,2                ; Brick wall 1 (col 9..13)
    times 14 db 0
    db 2,3,2,4,2                ; Brick wall 2 (col 28..32)
    times 8 db 0
    db 11,11                    ; Coins (col 41..42)
    times 8 db 0
    db 10,10,10,10              ; Pyramid stairs (col 51..54)
    db 12                       ; Flagpole (col 55)
    db 0
    db 19,19,19                 ; Castle wall (col 57..59)
    ; Row 7: Tall pipes, stairs, flagpole & castle (y = 112..127)
    times 22 db 0
    db 6,7                      ; Tall pipe 1 (col 22..23)
    times 11 db 0
    db 6,7                      ; Tall pipe 2 (col 35..36)
    times 13 db 0
    db 10,10,10,10,10           ; Pyramid stairs (col 50..54)
    db 12                       ; Flagpole (col 55)
    db 0
    db 19,19,19                 ; Castle wall (col 57..59)
    ; Row 8: Short pipes, pipe shafts, stairs, flagpole & castle (y = 128..143)
    times 4 db 0
    db 6,7                      ; Pipe 1 (col 4..5)
    times 10 db 0
    db 6,7                      ; Pipe 2 (col 16..17)
    times 4 db 0
    db 8,9                      ; Pipe shaft (col 22..23)
    times 6 db 0
    db 6,7                      ; Pipe 3 (col 30..31)
    times 3 db 0
    db 8,9                      ; Pipe shaft (col 35..36)
    db 0
    db 6,7                      ; Pipe 4 (col 38..39)
    times 9 db 0
    db 10,10,10,10,10,10        ; Pyramid stairs (col 49..54)
    db 12                       ; Flagpole (col 55)
    db 0
    db 19,19,19                 ; Castle wall (col 57..59)
    ; Row 9: Bushes, pipe bases, stairs, flagpole base & castle door (y = 144..159)
    db 0, 16,17,18              ; Bush 0 (col 1..3)
    db 8,9                      ; Pipe 1 base (col 4..5)
    times 5 db 0
    db 16,17,18                 ; Bush 1 (col 11..13)
    times 2 db 0
    db 8,9                      ; Pipe 2 base (col 16..17)
    times 4 db 0
    db 8,9                      ; Pipe base (col 22..23)
    db 16,17,18                 ; Bush 2 (col 24..26)
    times 3 db 0
    db 8,9                      ; Pipe 3 base (col 30..31)
    times 3 db 0
    db 8,9                      ; Pipe base (col 35..36)
    db 0
    db 8,9                      ; Pipe 4 base (col 38..39)
    db 16,17,18                 ; Bush 3 (col 40..42)
    db 0, 0                     ; Over pit (col 43..44)
    db 16,17,18                 ; Bush 4 (col 45..47)
    db 10,10,10,10,10,10,10     ; Pyramid stairs (col 48..54)
    db 10                       ; Flagpole stone base (col 55)
    db 0
    db 19,21,19                 ; Castle door (col 57..59)
    ; Row 10: Ground top layer with 2 pits (y = 160..175)
    times 26 db TILE_GROUND
    db TILE_SKY, TILE_SKY
    times 16 db TILE_GROUND
    db TILE_SKY, TILE_SKY
    times 14 db TILE_GROUND
    ; Row 11: Ground bottom layer (y = 176..191)
    times 26 db TILE_GROUND
    db TILE_SKY, TILE_SKY
    times 16 db TILE_GROUND
    db TILE_SKY, TILE_SKY
    times 14 db TILE_GROUND

map_level2:
    ; Row 0: HUD strip (y = 0..15)
    times 60 db TILE_SKY
    ; Row 1: Solid brick ceiling (y = 16..31)
    times 60 db 2
    ; Row 2: Air space (y = 32..47)
    times 60 db 0
    ; Row 3: Floating brick ledges, coins, question blocks (y = 48..63)
    times 10 db 0
    db 2,2,3,2,2,2              ; High ledge (col 10..15)
    times 6 db 0
    db 11,11,11,11,11           ; Floating coins (col 22..26)
    times 9 db 0
    db 2,3,2,2,3,2              ; High ledge (col 36..41)
    times 18 db 0
    ; Row 4: Air and platform under coins (y = 64..79)
    times 22 db 0
    db 2,2,2,2,2                ; Shelf under coins (col 22..26)
    times 33 db 0
    ; Row 5: Air, pyramid peak, flagpole & vault wall (y = 80..95)
    times 52 db 0
    db 10                       ; Pyramid peak (col 52)
    times 2 db 0
    db 12                       ; Flagpole (col 55)
    db 0
    db 19,19,19                 ; Vault wall (col 57..59)
    ; Row 6: '?' blocks, brick formations, pipe top & stairs (y = 96..111)
    times 6 db 0
    db 3                        ; '?' block (col 6)
    times 2 db 0
    db 2,4,2,3,2                ; Brick wall (col 9..13)
    times 4 db 0
    db 6,7                      ; Tall pipe top (col 18..19)
    times 10 db 0
    db 2,2,2,2                  ; Low brick bridge (col 30..33)
    times 17 db 0
    db 10,10,10,10              ; Stairs (col 51..54)
    db 12                       ; Flagpole (col 55)
    db 0
    db 19,19,19                 ; Vault wall (col 57..59)
    ; Row 7: Pipes, pipe shafts, stairs & vault wall (y = 112..127)
    times 18 db 0
    db 8,9                      ; Pipe shaft (col 18..19)
    times 8 db 0
    db 6,7                      ; Medium pipe top (col 28..29)
    times 6 db 0
    db 6,7                      ; Tall pipe top (col 36..37)
    times 5 db 0
    db 11,11                    ; Coins over pit (col 43..44)
    times 5 db 0
    db 10,10,10,10,10           ; Stairs (col 50..54)
    db 12                       ; Flagpole (col 55)
    db 0
    db 19,19,19                 ; Vault wall (col 57..59)
    ; Row 8: Pipes, shafts & stairs (y = 128..143)
    times 6 db 0
    db 6,7                      ; Short pipe top (col 6..7)
    times 10 db 0
    db 8,9                      ; Pipe shaft (col 18..19)
    times 8 db 0
    db 8,9                      ; Pipe shaft (col 28..29)
    times 6 db 0
    db 8,9                      ; Pipe shaft (col 36..37)
    times 13 db 0
    db 10,10,10,10,10,10        ; Stairs (col 49..54)
    db 12                       ; Flagpole (col 55)
    db 0
    db 19,19,19                 ; Vault wall (col 57..59)
    ; Row 9: Pipe bases, stairs & vault door (y = 144..159)
    times 6 db 0
    db 8,9                      ; Pipe base (col 6..7)
    times 10 db 0
    db 8,9                      ; Pipe base (col 18..19)
    times 8 db 0
    db 8,9                      ; Pipe base (col 28..29)
    times 6 db 0
    db 8,9                      ; Pipe base (col 36..37)
    times 12 db 0
    db 10,10,10,10,10,10,10     ; Stairs (col 48..54)
    db 10                       ; Flagpole base (col 55)
    db 0
    db 19,21,19                 ; Vault exit door (col 57..59)
    ; Row 10: Underground ground layer with 2 pits (y = 160..175)
    times 23 db TILE_GROUND
    db TILE_SKY, TILE_SKY       ; Pit 1 (col 23..24)
    times 18 db TILE_GROUND
    db TILE_SKY, TILE_SKY       ; Pit 2 (col 43..44)
    times 15 db TILE_GROUND
    ; Row 11: Underground ground lower layer (y = 176..191)
    times 23 db TILE_GROUND
    db TILE_SKY, TILE_SKY       ; Pit 1 (col 23..24)
    times 18 db TILE_GROUND
    db TILE_SKY, TILE_SKY       ; Pit 2 (col 43..44)
    times 15 db TILE_GROUND

map_working:
    times MAP_COLS * MAP_ROWS db 0

; ------------------------------------------------------------
; ResetMap: copies clean map_original or map_level2 into map_working
;           and applies Easy / Medium / Hard difficulty changes
; ------------------------------------------------------------
ResetMap:
    push ax
    push cx
    push si
    push di
    push es

    push ds
    pop es
    mov si, map_original
    cmp byte [current_level], 2
    jne .do_copy
    mov si, map_level2
.do_copy:
    mov di, map_working
    mov cx, MAP_COLS * MAP_ROWS
    cld
    rep movsb

    ; Adapt level obstacles and paths to selected difficulty:
    call ApplyDifficultyToMap

    pop es
    pop di
    pop si
    pop cx
    pop ax
    ret

; ------------------------------------------------------------
; GetSkyColor: returns AL = sky color based on current_level and difficulty
; ------------------------------------------------------------
GetSkyColor:
    cmp byte [current_level], 2
    je .gsc_black
    cmp byte [difficulty], 2
    je .gsc_sunset
    mov al, COL_SKY             ; 9 = Bright summer blue
    ret
.gsc_sunset:
    mov al, 42                  ; Deep Sunset Amber for Hard mode!
    ret
.gsc_black:
    xor al, al                  ; Pitch black for Underground Cavern
    ret

; ------------------------------------------------------------
; ApplyDifficultyToMap: adjusts map_working based on [difficulty]
; ------------------------------------------------------------
ApplyDifficultyToMap:
    push ax
    push bx
    push cx
    push dx
    push di

    cmp byte [difficulty], 0
    je .apply_easy
    cmp byte [difficulty], 2
    jne .diff_is_medium
    jmp .apply_hard
.diff_is_medium:
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; ============================================================
; 🟢 EASY MODE ADAPTATIONS
; "easy me sb easily hu, zada jumps wagera na lene pre"
; ============================================================
.apply_easy:
    cmp byte [current_level], 2
    jne .easy_level1
    jmp .easy_level2
.easy_level1:

    ; --- World 1-1 Easy Adaptations ---
    ; 1. Close Pit 1 (col 26..27) with solid ground (no falling deaths!)
    mov byte [map_working + 10 * 60 + 26], TILE_GROUND
    mov byte [map_working + 10 * 60 + 27], TILE_GROUND
    mov byte [map_working + 11 * 60 + 26], TILE_GROUND
    mov byte [map_working + 11 * 60 + 27], TILE_GROUND

    ; 2. Close Pit 2 (col 43..44) with solid ground
    mov byte [map_working + 10 * 60 + 43], TILE_GROUND
    mov byte [map_working + 10 * 60 + 44], TILE_GROUND
    mov byte [map_working + 11 * 60 + 43], TILE_GROUND
    mov byte [map_working + 11 * 60 + 44], TILE_GROUND

    ; 3. Shorten Tall Pipe 1 (col 22..23): lower to 1-tile hop!
    mov byte [map_working + 7 * 60 + 22], TILE_SKY
    mov byte [map_working + 7 * 60 + 23], TILE_SKY
    mov byte [map_working + 8 * 60 + 22], TILE_SKY
    mov byte [map_working + 8 * 60 + 23], TILE_SKY
    mov byte [map_working + 9 * 60 + 22], TILE_PIPE_TL
    mov byte [map_working + 9 * 60 + 23], TILE_PIPE_TR

    ; 4. Shorten Tall Pipe 2 (col 35..36): lower to 1-tile hop!
    mov byte [map_working + 7 * 60 + 35], TILE_SKY
    mov byte [map_working + 7 * 60 + 36], TILE_SKY
    mov byte [map_working + 8 * 60 + 35], TILE_SKY
    mov byte [map_working + 8 * 60 + 36], TILE_SKY
    mov byte [map_working + 9 * 60 + 35], TILE_PIPE_TL
    mov byte [map_working + 9 * 60 + 36], TILE_PIPE_TR

    ; 5. Shorten Pipe 3 (col 30..31): lower to 1-tile hop!
    mov byte [map_working + 8 * 60 + 30], TILE_SKY
    mov byte [map_working + 8 * 60 + 31], TILE_SKY
    mov byte [map_working + 9 * 60 + 30], TILE_PIPE_TL
    mov byte [map_working + 9 * 60 + 31], TILE_PIPE_TR

    ; 6. Shorten Pipe 4 (col 38..39): lower to 1-tile hop!
    mov byte [map_working + 8 * 60 + 38], TILE_SKY
    mov byte [map_working + 8 * 60 + 39], TILE_SKY
    mov byte [map_working + 9 * 60 + 38], TILE_PIPE_TL
    mov byte [map_working + 9 * 60 + 39], TILE_PIPE_TR

    ; 7. Gentle Pyramid Stairs: remove steep high tiers!
    mov byte [map_working + 5 * 60 + 52], TILE_SKY
    mov byte [map_working + 6 * 60 + 51], TILE_SKY
    mov byte [map_working + 6 * 60 + 52], TILE_SKY
    mov byte [map_working + 6 * 60 + 53], TILE_SKY
    mov byte [map_working + 6 * 60 + 54], TILE_SKY
    mov byte [map_working + 7 * 60 + 50], TILE_SKY
    mov byte [map_working + 7 * 60 + 51], TILE_SKY
    mov byte [map_working + 7 * 60 + 52], TILE_SKY
    mov byte [map_working + 7 * 60 + 53], TILE_SKY
    mov byte [map_working + 7 * 60 + 54], TILE_SKY
    mov byte [map_working + 8 * 60 + 49], TILE_SKY
    mov byte [map_working + 8 * 60 + 50], TILE_SKY
    mov byte [map_working + 8 * 60 + 51], TILE_SKY
    mov byte [map_working + 8 * 60 + 52], TILE_SKY
    mov byte [map_working + 8 * 60 + 53], TILE_SKY
    mov byte [map_working + 8 * 60 + 54], TILE_SKY

    ; 8. Free shiny coins along ground level (row 9):
    mov byte [map_working + 9 * 60 + 14], TILE_COIN
    mov byte [map_working + 9 * 60 + 15], TILE_COIN
    mov byte [map_working + 9 * 60 + 20], TILE_COIN
    mov byte [map_working + 9 * 60 + 21], TILE_COIN
    mov byte [map_working + 9 * 60 + 28], TILE_COIN
    mov byte [map_working + 9 * 60 + 29], TILE_COIN
    mov byte [map_working + 9 * 60 + 33], TILE_COIN
    mov byte [map_working + 9 * 60 + 34], TILE_COIN
    jmp .diff_map_done

.easy_level2:
    ; --- World 1-2 Easy Adaptations ---
    ; Close underground pits with stone ground:
    mov byte [map_working + 10 * 60 + 23], TILE_GROUND
    mov byte [map_working + 10 * 60 + 24], TILE_GROUND
    mov byte [map_working + 11 * 60 + 23], TILE_GROUND
    mov byte [map_working + 11 * 60 + 24], TILE_GROUND
    mov byte [map_working + 10 * 60 + 43], TILE_GROUND
    mov byte [map_working + 10 * 60 + 44], TILE_GROUND
    mov byte [map_working + 11 * 60 + 43], TILE_GROUND
    mov byte [map_working + 11 * 60 + 44], TILE_GROUND

    ; Shorten tall underground pipes to 1-tile hops:
    mov byte [map_working + 6 * 60 + 18], TILE_SKY
    mov byte [map_working + 6 * 60 + 19], TILE_SKY
    mov byte [map_working + 7 * 60 + 18], TILE_SKY
    mov byte [map_working + 7 * 60 + 19], TILE_SKY
    mov byte [map_working + 8 * 60 + 18], TILE_SKY
    mov byte [map_working + 8 * 60 + 19], TILE_SKY
    mov byte [map_working + 9 * 60 + 18], TILE_PIPE_TL
    mov byte [map_working + 9 * 60 + 19], TILE_PIPE_TR

    mov byte [map_working + 7 * 60 + 28], TILE_SKY
    mov byte [map_working + 7 * 60 + 29], TILE_SKY
    mov byte [map_working + 8 * 60 + 28], TILE_SKY
    mov byte [map_working + 8 * 60 + 29], TILE_SKY
    mov byte [map_working + 9 * 60 + 28], TILE_PIPE_TL
    mov byte [map_working + 9 * 60 + 29], TILE_PIPE_TR
    jmp .diff_map_done

; ============================================================
; 🔴 HARD MODE ADAPTATIONS
; "then hard: mushkil jumps, wider pits"
; ============================================================
.apply_hard:
    cmp byte [current_level], 2
    jne .hard_level1
    jmp .hard_level2
.hard_level1:

    ; --- World 1-1 Hard Adaptations ---
    ; 1. Widen Pit 1 to 3 tiles wide (col 25..27):
    mov byte [map_working + 10 * 60 + 25], TILE_SKY
    mov byte [map_working + 11 * 60 + 25], TILE_SKY

    ; 2. Widen Pit 2 to 3 tiles wide (col 42..44):
    mov byte [map_working + 10 * 60 + 42], TILE_SKY
    mov byte [map_working + 11 * 60 + 42], TILE_SKY

    ; 3. Add high brick hurdle at col 15 (row 7..8):
    mov byte [map_working + 7 * 60 + 15], TILE_BRICK
    mov byte [map_working + 8 * 60 + 15], TILE_BRICK

    ; 4. Add high brick hurdle at col 34 (row 7..8):
    mov byte [map_working + 7 * 60 + 34], TILE_BRICK
    mov byte [map_working + 8 * 60 + 34], TILE_BRICK
    jmp .diff_map_done

.hard_level2:
    ; --- World 1-2 Hard Adaptations ---
    ; Widen underground pits to 3 tiles wide:
    mov byte [map_working + 10 * 60 + 22], TILE_SKY
    mov byte [map_working + 11 * 60 + 22], TILE_SKY
    mov byte [map_working + 10 * 60 + 42], TILE_SKY
    mov byte [map_working + 11 * 60 + 42], TILE_SKY

.diff_map_done:
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; ------------------------------------------------------------
; IsSolidTile: CF = 1 if AL is solid (1..10), CF = 0 if passable
; ------------------------------------------------------------
IsSolidTile:
    cmp al, TILE_GROUND
    jb .passable
    cmp al, TILE_STAIR
    ja .passable
    stc
    ret
.passable:
    clc
    ret

; ------------------------------------------------------------
; DrawBox: draws a solid rectangle (BX=x, DX=y, CX=w, SI=h, AL=color)
; ------------------------------------------------------------
DrawBox:
    push ax
    xor ah, ah
    push bx
    push dx
    push cx
    push si
    push ax
    call FillRect
    pop ax
    ret

; ------------------------------------------------------------
; DrawOutlinedBox: draws a 16x16 block with a 1px black border
;                  and inner fill colour in AL
; ------------------------------------------------------------
DrawOutlinedBox:
    push ax
    push bx
    push cx
    push dx
    push si

    ; 16x16 black outline
    push ax
    mov cx, 16
    mov si, 16
    mov al, 0
    call DrawBox
    pop ax

    ; 14x14 inner color fill
    inc bx
    inc dx
    mov cx, 14
    mov si, 14
    call DrawBox

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

tile_draw_table:
    dw DrawTile.t_sky           ; 0 = sky
    dw DrawTile.t_ground        ; 1 = ground
    dw DrawTile.t_brick         ; 2 = brick
    dw DrawTile.t_qblock        ; 3 = ? coin
    dw DrawTile.t_qblock        ; 4 = ? mushroom
    dw DrawTile.t_empty         ; 5 = used ? block
    dw DrawTile.t_pipe_top      ; 6 = pipe top-left
    dw DrawTile.t_pipe_top      ; 7 = pipe top-right
    dw DrawTile.t_pipe_body     ; 8 = pipe body-left
    dw DrawTile.t_pipe_body     ; 9 = pipe body-right
    dw DrawTile.t_stair         ; 10 = stair block
    dw DrawTile.t_coin          ; 11 = coin
    dw DrawTile.t_flag          ; 12 = flagpole
    dw DrawTile.t_cloud_l       ; 13 = cloud left
    dw DrawTile.t_cloud_m       ; 14 = cloud middle
    dw DrawTile.t_cloud_r       ; 15 = cloud right
    dw DrawTile.t_bush_l        ; 16 = bush left
    dw DrawTile.t_bush_m        ; 17 = bush middle
    dw DrawTile.t_bush_r        ; 18 = bush right
    dw DrawTile.t_castle        ; 19 = castle wall
    dw DrawTile.t_castle_top    ; 20 = castle battlements
    dw DrawTile.t_castle_door   ; 21 = castle doorway

; ------------------------------------------------------------
; DrawTile: draws a clean, outlined 16x16 tile at (BX, DX)
; ------------------------------------------------------------
DrawTile:
    push ax
    push bx
    push cx
    push dx
    push si

    cmp bx, -16
    jle near .dt_done
    cmp bx, SCREEN_W
    jge near .dt_done

    xor ah, ah
    cmp ax, 21
    ja near .t_sky

    mov si, ax
    shl si, 1
    jmp [tile_draw_table + si]

.t_sky:
    mov cx, 16
    mov si, 16
    call GetSkyColor
    call DrawBox
    jmp .dt_done

.t_ground:
    cmp byte [current_level], 2
    je .t_ground_l2

    ; Base dirt (brown)
    mov cx, 16
    mov si, 16
    mov al, COL_GROUND
    call DrawBox

    ; Dark green sub-grass layer
    mov cx, 16
    mov si, 4
    mov al, COL_PIPE
    call DrawBox

    ; Bright green grass surface
    mov cx, 16
    mov si, 2
    mov al, 10                  ; bright green
    call DrawBox

    ; Grass edge blades (fringe)
    push bx
    push dx
    add bx, 1
    add dx, 4
    mov cx, 2
    mov si, 1
    mov al, COL_PIPE
    call DrawBox
    add bx, 5
    call DrawBox
    add bx, 6
    call DrawBox
    pop dx
    pop bx

    ; Little dirt speckles in brown soil
    push bx
    push dx
    add bx, 4
    add dx, 8
    mov cx, 2
    mov si, 2
    mov al, 0                   ; dark speckle
    call DrawBox
    add bx, 7
    add dx, 4
    call DrawBox
    pop dx
    pop bx
    jmp .dt_done

.t_ground_l2:
    ; Underground blue stone ground
    mov cx, 16
    mov si, 16
    mov al, 1                   ; Dark blue stone body
    call DrawBox

    ; Cyan stone top surface (replaces grass)
    mov cx, 16
    mov si, 3
    mov al, 3                   ; Cyan surface
    call DrawBox

    ; Bright cyan highlight edge
    mov cx, 16
    mov si, 1
    mov al, 11                  ; Bright cyan top rim
    call DrawBox

    ; Black bottom shadow line
    push bx
    push dx
    add dx, 15
    mov cx, 16
    mov si, 1
    xor al, al
    call DrawBox
    pop dx
    pop bx
    jmp .dt_done

.t_brick:
    ; 16x16 black outline with brick fill
    mov al, 6                   ; rich terracotta/brick brown
    cmp byte [current_level], 2
    jne .brick_fill_ok
    mov al, 3                   ; Cyan/blue brick for underground
.brick_fill_ok:
    call DrawOutlinedBox

    ; Middle horizontal mortar line at Y+7
    push bx
    push dx
    add dx, 7
    mov cx, 16
    mov si, 1
    mov al, 0                   ; black mortar line
    call DrawBox
    pop dx
    pop bx

    ; Top tier vertical mortar line at X+8 (Y+1..Y+6)
    push bx
    push dx
    add bx, 8
    inc dx
    mov cx, 1
    mov si, 6
    mov al, 0
    call DrawBox
    pop dx
    pop bx

    ; Bottom tier vertical mortar lines at X+4 and X+12 (Y+8..Y+14)
    push bx
    push dx
    add bx, 4
    add dx, 8
    mov cx, 1
    mov si, 6
    mov al, 0
    call DrawBox
    add bx, 8
    call DrawBox
    pop dx
    pop bx

    ; Highlight strokes
    push bx
    push dx
    inc bx
    inc dx
    mov cx, 6
    mov si, 1
    mov al, 14                  ; yellow/gold highlight
    cmp byte [current_level], 2
    jne .brick_hl_ok
    mov al, 11                  ; bright cyan highlight
.brick_hl_ok:
    call DrawBox
    add bx, 8
    call DrawBox
    ; Bottom row highlights
    add dx, 7
    sub bx, 8
    mov cx, 2
    call DrawBox
    add bx, 4
    mov cx, 6
    call DrawBox
    add bx, 8
    mov cx, 2
    call DrawBox
    pop dx
    pop bx
    jmp .dt_done

.t_qblock:
    ; 16x16 black outline with golden face
    mov al, 14                  ; yellow face
    call DrawOutlinedBox

    ; 4 dark corner rivets
    push bx
    push dx
    add bx, 2
    add dx, 2
    mov cx, 2
    mov si, 2
    mov al, 6                   ; brown rivet
    call DrawBox
    add bx, 10
    call DrawBox
    add dx, 10
    call DrawBox
    sub bx, 10
    call DrawBox

    ; Distinct '?' mark in brown with dot
    add bx, 4
    sub dx, 9
    mov cx, 5
    mov si, 2
    call DrawBox
    add bx, 3
    add dx, 2
    mov cx, 2
    mov si, 2
    call DrawBox
    sub bx, 2
    add dx, 2
    mov cx, 2
    mov si, 2
    call DrawBox
    add dx, 3
    mov cx, 2
    mov si, 2
    call DrawBox
    pop dx
    pop bx
    jmp .dt_done

.t_empty:
    ; 16x16 black outline with dull bronze/brown
    mov al, 6
    call DrawOutlinedBox

    ; 4 dark corner rivets
    push bx
    push dx
    add bx, 2
    add dx, 2
    mov cx, 2
    mov si, 2
    mov al, 0
    call DrawBox
    add bx, 10
    call DrawBox
    add dx, 10
    call DrawBox
    sub bx, 10
    call DrawBox

    ; Inner shadow line
    sub bx, 9
    sub dx, 9
    mov cx, 8
    mov si, 1
    mov al, 0
    call DrawBox
    mov cx, 1
    mov si, 8
    call DrawBox
    pop dx
    pop bx
    jmp .dt_done

.t_pipe_top:
    ; 16x16 black outline with green body
    mov al, COL_PIPE            ; dark green = 2
    call DrawOutlinedBox

    ; Light green highlight column down left-middle (X+3..X+5)
    push bx
    push dx
    add bx, 3
    inc dx
    mov cx, 3
    mov si, 14
    mov al, 10                  ; bright green highlight
    call DrawBox

    ; Pipe top lip highlight (row Y+1)
    sub bx, 2
    mov cx, 12
    mov si, 1
    mov al, 10
    call DrawBox

    ; Dark green shadow on right side (X+12..X+13)
    add bx, 10
    inc dx
    mov cx, 2
    mov si, 13
    mov al, 2
    call DrawBox
    pop dx
    pop bx
    jmp .dt_done

.t_pipe_body:
    ; Background sky on edges
    mov cx, 16
    mov si, 16
    call GetSkyColor
    call DrawBox

    ; Black outer pipe shaft (X+1..X+14)
    push bx
    push dx
    inc bx
    mov cx, 14
    mov si, 16
    mov al, 0
    call DrawBox

    ; Green inner pipe shaft (X+2..X+13)
    inc bx
    mov cx, 12
    mov si, 16
    mov al, COL_PIPE
    call DrawBox

    ; Bright green highlight column (X+4..X+6)
    add bx, 2
    mov cx, 3
    mov si, 16
    mov al, 10                  ; light green vertical stripe
    call DrawBox
    pop dx
    pop bx
    jmp .dt_done

.t_stair:
    ; 16x16 black outline
    mov cx, 16
    mov si, 16
    mov al, 0
    call DrawBox

    ; Stone face (color 6 in L1, color 3 cyan in L2)
    push bx
    push dx
    inc bx
    inc dx
    mov cx, 14
    mov si, 14
    mov al, 6
    cmp byte [current_level], 2
    jne .stair_fill_ok
    mov al, 3                   ; Cyan stone for underground
.stair_fill_ok:
    call DrawBox

    ; Top & Left bevel highlight
    mov cx, 13
    mov si, 1
    mov al, 14
    cmp byte [current_level], 2
    jne .stair_hl_ok
    mov al, 11                  ; Bright cyan highlight
.stair_hl_ok:
    call DrawBox
    mov cx, 1
    mov si, 13
    call DrawBox

    ; Bottom & Right bevel shadow (color 0 = dark shadow)
    add bx, 13
    mov cx, 1
    mov si, 13
    mov al, 0
    call DrawBox
    sub bx, 13
    add dx, 13
    mov cx, 14
    mov si, 1
    call DrawBox

    ; 4 Corner rivets / bolts
    sub dx, 11
    inc bx
    mov cx, 2
    mov si, 2
    mov al, 0                   ; top-left bolt
    call DrawBox
    add bx, 9                   ; top-right bolt
    call DrawBox
    add dx, 9                   ; bottom-right bolt
    call DrawBox
    sub bx, 9                   ; bottom-left bolt
    call DrawBox

    pop dx
    pop bx
    jmp .dt_done

.t_coin:
    mov cx, 16
    mov si, 16
    call GetSkyColor
    call DrawBox
    add bx, 5
    add dx, 3
    mov cx, 6
    mov si, 10
    mov al, 0
    call DrawBox
    add bx, 1
    add dx, 1
    mov cx, 4
    mov si, 8
    mov al, 14
    call DrawBox
    jmp .dt_done

.t_flag:
    mov cx, 16
    mov si, 16
    call GetSkyColor
    call DrawBox
    add bx, 7
    mov cx, 2
    mov si, 16
    mov al, COL_TEXT            ; white flagpole
    call DrawBox

    ; Only draw ball and flag if this is the top of the flagpole (DX <= 80)
    cmp dx, 80
    jg .flag_done

    ; Golden ball at top
    push bx
    push dx
    dec bx
    inc dx
    mov cx, 4
    mov si, 3
    mov al, 14                  ; golden ball
    call DrawBox

    ; Green victory flag waving to the left
    sub bx, 6
    add dx, 2
    mov cx, 6
    mov si, 6
    mov al, 10                  ; bright green flag
    call DrawBox
    pop dx
    pop bx

.flag_done:
    jmp .dt_done

.t_cloud_l:
    ; Background sky
    mov cx, 16
    mov si, 16
    call GetSkyColor
    call DrawBox

    ; Dark rounded outline (color 0)
    push bx
    push dx
    add bx, 8
    add dx, 4
    mov cx, 8
    mov si, 1
    xor al, al
    call DrawBox                ; top horizontal outline (X+8..X+15, Y+4)
    sub bx, 3
    inc dx
    mov cx, 3
    call DrawBox                ; diagonal upper-left (X+5..X+7, Y+5)
    sub bx, 2
    inc dx
    mov cx, 2
    call DrawBox                ; diagonal upper-left (X+3..X+4, Y+6)
    dec bx
    inc dx
    mov cx, 1
    mov si, 7
    call DrawBox                ; vertical left edge (X+2, Y+7..Y+13)
    inc bx
    add dx, 7
    mov cx, 2
    mov si, 1
    call DrawBox                ; diagonal bottom-left (X+3..X+4, Y+14)
    add bx, 2
    inc dx
    mov cx, 11
    call DrawBox                ; bottom horizontal outline (X+5..X+15, Y+15)

    ; Fluffy white inner dome (color 15)
    sub dx, 10
    inc bx
    mov cx, 8
    mov si, 2
    mov al, 15
    call DrawBox                ; upper white fill (X+8..X+15, Y+5..Y+6)
    sub bx, 3
    add dx, 2
    mov cx, 11
    mov si, 2
    call DrawBox                ; mid white fill (X+5..X+15, Y+7..Y+8)
    sub bx, 2
    add dx, 2
    mov cx, 13
    mov si, 5
    call DrawBox                ; full body white (X+3..X+15, Y+9..Y+13)

    ; Bottom soft shadow (color 7)
    add dx, 5
    add bx, 2
    mov cx, 11
    mov si, 1
    mov al, 7
    call DrawBox

    pop dx
    pop bx
    jmp .dt_done

.t_cloud_m:
    ; Background sky
    mov cx, 16
    mov si, 16
    call GetSkyColor
    call DrawBox

    ; Dark rounded top outline (color 0)
    push bx
    push dx
    add bx, 4
    inc dx
    mov cx, 8
    mov si, 1
    xor al, al
    call DrawBox                ; top arch (X+4..X+11, Y+1)
    sub bx, 2
    inc dx
    mov cx, 2
    call DrawBox                ; arch left (X+2..X+3, Y+2)
    add bx, 10
    call DrawBox                ; arch right (X+12..X+13, Y+2)
    sub bx, 11
    inc dx
    mov cx, 1
    mov si, 2
    call DrawBox                ; side upper left (X+1, Y+3..Y+4)
    add bx, 13
    call DrawBox                ; side upper right (X+14, Y+3..Y+4)

    ; Bottom outline
    sub bx, 14
    add dx, 11
    mov cx, 16
    mov si, 1
    call DrawBox                ; bottom line (X+0..X+15, Y+15)

    ; White inner body
    sub dx, 13
    add bx, 4
    mov cx, 8
    mov si, 1
    mov al, 15
    call DrawBox                ; top white (X+4..X+11, Y+2)
    sub bx, 2
    inc dx
    mov cx, 12
    mov si, 2
    call DrawBox                ; upper white (X+2..X+13, Y+3..Y+4)
    sub bx, 2
    add dx, 2
    mov cx, 16
    mov si, 9
    call DrawBox                ; full white body (X+0..X+15, Y+5..Y+13)

    ; Bottom shadow (color 7)
    add dx, 9
    mov cx, 16
    mov si, 1
    mov al, 7
    call DrawBox

    pop dx
    pop bx
    jmp .dt_done

.t_cloud_r:
    ; Background sky
    mov cx, 16
    mov si, 16
    call GetSkyColor
    call DrawBox

    ; Dark rounded outline (color 0)
    push bx
    push dx
    add dx, 4
    mov cx, 8
    mov si, 1
    xor al, al
    call DrawBox                ; top horizontal outline (X+0..X+7, Y+4)
    add bx, 8
    inc dx
    mov cx, 3
    call DrawBox                ; diagonal upper-right (X+8..X+10, Y+5)
    add bx, 3
    inc dx
    mov cx, 2
    call DrawBox                ; diagonal upper-right (X+11..X+12, Y+6)
    add bx, 2
    inc dx
    mov cx, 1
    mov si, 7
    call DrawBox                ; vertical right edge (X+13, Y+7..Y+13)
    sub bx, 2
    add dx, 7
    mov cx, 2
    mov si, 1
    call DrawBox                ; diagonal bottom-right (X+11..X+12, Y+14)
    sub bx, 11
    inc dx
    mov cx, 11
    call DrawBox                ; bottom horizontal outline (X+0..X+10, Y+15)

    ; Fluffy white inner dome (color 15)
    sub dx, 10
    mov cx, 8
    mov si, 2
    mov al, 15
    call DrawBox                ; upper white fill (X+0..X+7, Y+5..Y+6)
    add dx, 2
    mov cx, 11
    mov si, 2
    call DrawBox                ; mid white fill (X+0..X+10, Y+7..Y+8)
    add dx, 2
    mov cx, 13
    mov si, 5
    call DrawBox                ; full body white (X+0..X+12, Y+9..Y+13)

    ; Bottom soft shadow (color 7)
    add dx, 5
    mov cx, 11
    mov si, 1
    mov al, 7
    call DrawBox

    pop dx
    pop bx
    jmp .dt_done

.t_bush_l:
    ; Background sky
    mov cx, 16
    mov si, 16
    call GetSkyColor
    call DrawBox

    ; Dark green / black foliage outline
    push bx
    push dx
    add bx, 8
    add dx, 5
    mov cx, 8
    mov si, 1
    xor al, al
    call DrawBox                ; top arch (X+8..X+15, Y+5)
    sub bx, 3
    inc dx
    mov cx, 3
    call DrawBox                ; diagonal (X+5..X+7, Y+6)
    sub bx, 2
    inc dx
    mov cx, 2
    call DrawBox                ; diagonal (X+3..X+4, Y+7)
    dec bx
    inc dx
    mov cx, 1
    mov si, 7
    call DrawBox                ; left edge (X+2, Y+8..Y+14)
    add bx, 3
    add dx, 7
    mov cx, 11
    mov si, 1
    call DrawBox                ; bottom ground seam (X+5..X+15, Y+15)

    ; Vibrant green inner bush (color 10)
    sub dx, 9
    add bx, 3
    mov cx, 8
    mov si, 2
    mov al, 10                  ; bright green
    call DrawBox
    sub bx, 3
    add dx, 2
    mov cx, 11
    mov si, 2
    call DrawBox
    sub bx, 2
    add dx, 2
    mov cx, 13
    mov si, 5
    call DrawBox

    ; Leaf highlights (lime green / yellow dot flower)
    add bx, 4
    sub dx, 1
    mov cx, 2
    mov si, 2
    mov al, 14                  ; yellow flower bud
    call DrawBox

    pop dx
    pop bx
    jmp .dt_done

.t_bush_m:
    ; Background sky
    mov cx, 16
    mov si, 16
    call GetSkyColor
    call DrawBox

    ; Dark rounded outline
    push bx
    push dx
    add bx, 4
    add dx, 2
    mov cx, 8
    mov si, 1
    xor al, al
    call DrawBox                ; top arch (X+4..X+11, Y+2)
    sub bx, 2
    inc dx
    mov cx, 2
    call DrawBox
    add bx, 10
    call DrawBox
    sub bx, 11
    inc dx
    mov cx, 1
    mov si, 2
    call DrawBox
    add bx, 13
    call DrawBox

    ; Vibrant green inner dome (color 10)
    sub bx, 9
    sub dx, 1
    mov cx, 8
    mov si, 1
    mov al, 10
    call DrawBox
    sub bx, 2
    inc dx
    mov cx, 12
    mov si, 2
    call DrawBox
    sub bx, 2
    add dx, 2
    mov cx, 16
    mov si, 9
    call DrawBox

    ; Dark green ground base shadow
    add dx, 9
    mov cx, 16
    mov si, 1
    mov al, COL_PIPE
    call DrawBox

    ; Two cute red flower blossoms with yellow centers!
    ; Blossom 1 at (BX+4, DX+6)
    sub dx, 8
    add bx, 4
    mov cx, 3
    mov si, 3
    mov al, 12                  ; red petals
    call DrawBox
    inc bx
    inc dx
    mov cx, 1
    mov si, 1
    mov al, 14                  ; yellow center
    call DrawBox

    ; Blossom 2 at (BX+10, DX+7)
    add bx, 5
    mov cx, 3
    mov si, 3
    mov al, 12                  ; red petals
    call DrawBox
    inc bx
    inc dx
    mov cx, 1
    mov si, 1
    mov al, 14                  ; yellow center
    call DrawBox

    pop dx
    pop bx
    jmp .dt_done

.t_bush_r:
    ; Background sky
    mov cx, 16
    mov si, 16
    call GetSkyColor
    call DrawBox

    ; Dark outline
    push bx
    push dx
    add dx, 5
    mov cx, 8
    mov si, 1
    xor al, al
    call DrawBox                ; top arch (X+0..X+7, Y+5)
    add bx, 8
    inc dx
    mov cx, 3
    call DrawBox
    add bx, 3
    inc dx
    mov cx, 2
    call DrawBox
    add bx, 2
    inc dx
    mov cx, 1
    mov si, 7
    call DrawBox                ; right edge (X+13, Y+8..Y+14)
    sub bx, 13
    add dx, 7
    mov cx, 11
    mov si, 1
    call DrawBox                ; bottom ground line (X+0..X+10, Y+15)

    ; Vibrant green inner bush (color 10)
    sub dx, 9
    mov cx, 8
    mov si, 2
    mov al, 10
    call DrawBox
    add dx, 2
    mov cx, 11
    mov si, 2
    call DrawBox
    add dx, 2
    mov cx, 13
    mov si, 5
    call DrawBox

    ; Yellow flower bud in foliage
    add bx, 6
    sub dx, 1
    mov cx, 2
    mov si, 2
    mov al, 14
    call DrawBox

    pop dx
    pop bx
    jmp .dt_done

.t_castle:
    mov al, 7                   ; light stone gray
    call DrawOutlinedBox
    push bx
    push dx
    add dx, 8
    mov cx, 16
    mov si, 1
    mov al, 0                   ; mortar line
    call DrawBox
    pop dx
    pop bx
    jmp .dt_done

.t_castle_top:
    mov cx, 16
    mov si, 16
    mov al, COL_SKY
    call DrawBox
    push bx
    push dx
    add dx, 8
    mov cx, 16
    mov si, 8
    mov al, 7                   ; stone base
    call DrawBox
    sub dx, 6
    mov cx, 4
    mov si, 6
    call DrawBox
    add bx, 12
    call DrawBox
    pop dx
    pop bx
    jmp .dt_done

.t_castle_door:
    mov al, 7
    call DrawOutlinedBox
    push bx
    push dx
    add bx, 3
    add dx, 2
    mov cx, 10
    mov si, 14
    mov al, 0                   ; black arched doorway
    call DrawBox
    pop dx
    pop bx
    jmp .dt_done

.dt_done:
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; ------------------------------------------------------------
; RenderLevel: draws visible map rows 1..11 into [fb_seg]
; ------------------------------------------------------------
RenderLevel:
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    ; Bottom 8px black border
    xor bx, bx
    mov dx, VISIBLE_H
    mov cx, SCREEN_W
    mov si, 8
    mov al, 0
    call DrawBox

    mov ax, [camera_x]
    mov cx, ax
    shr cx, 4
    and ax, 0Fh
    neg ax
    mov [rl_start_x], ax
    mov [rl_start_col], cx

    mov di, 1
.row_loop:
    cmp di, MAP_ROWS
    jge .rl_done

    mov si, di
    shl si, 6
    mov ax, di
    shl ax, 2
    sub si, ax
    add si, [rl_start_col]

    mov dx, di
    shl dx, 4

    mov bx, [rl_start_x]
    mov cx, VISIBLE_COLS + 1

.col_loop:
    mov al, [map_working + si]
    call DrawTile

    inc si
    add bx, TILE_SIZE
    loop .col_loop

    inc di
    jmp .row_loop

.rl_done:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret

rl_start_x      dw 0
rl_start_col    dw 0