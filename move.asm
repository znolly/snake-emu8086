org 100h

start:
    mov byte ptr [row], 12 ;20
    mov byte ptr [col], 40 ;80
    jmp game_loop

row db 0
col db 0
key db 0

game_loop:
    mov dh, [row]
    mov dl, [col]
    mov ah, 02h
    mov bh, 0
    int 10h


    mov ah, 09h
    mov al, '*'
    mov bl, 0Eh
    mov cx, 1
    int 10h

wait_key:
    mov ah, 00h
    int 16h       

    mov [key], al      


    mov dh, [row]
    mov dl, [col]
    mov ah, 02h
    mov bh, 0
    int 10h

    mov ah, 09h
    mov al, ' '
    mov bl, 0Fh
    mov cx, 1
    int 10h

    mov al, [key] 

    cmp al, 'a'
    jb process_key
    cmp al, 'z'
    ja process_key
    sub al, 20h

process_key:
    cmp al, 'A'     
    je move_left
    cmp al, 'D'      
    je move_right
    cmp al, 'W'    
    je move_up
    cmp al, 'S'   
    je move_down

    jmp game_loop

move_left:
    dec byte ptr [col]
    jmp game_loop

move_right:
    inc byte ptr [col]
    jmp game_loop

move_up:
    dec byte ptr [row]
    jmp game_loop

move_down:
    inc byte ptr [row]
    jmp game_loop

end start
