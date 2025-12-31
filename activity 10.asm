.model small
.stack 100h

.data
    msg1 db "Enter a single-digit integer (0-9): $"
    msg2 db 0Dh,0Ah, "Enter a character: $"
    msg3 db 0Dh,0Ah, "You entered -> Integer: $"
    msg4 db "  Character: $"
   
    intVal db ?       ; to store integer
    charVal db ?      ; to store character

.code
main proc
    mov ax, @data
    mov ds, ax

    ; === Read Integer ===
    mov ah, 09h         ; display msg1
    lea dx, msg1
    int 21h

    mov ah, 01h         ; input a character (digit)
    int 21h
    sub al, 30h         ; convert ASCII -> number
    mov intVal, al      ; store integer

    ; === Read Character ===
    mov ah, 09h         ; display msg2
    lea dx, msg2
    int 21h

    mov ah, 01h         ; input a character
    int 21h
    mov charVal, al     ; store character

    ; === Display Output ===
    mov ah, 09h
    lea dx, msg3        ; print "You entered -> Integer:"
    int 21h

    mov al, intVal
    add al, 30h         ; convert number back to ASCII
    mov dl, al
    mov ah, 02h
    int 21h

    mov ah, 09h
    lea dx, msg4        ; print "Character:"
    int 21h

    mov dl, charVal     ; print stored character
    mov ah, 02h
    int 21h

    ; === Exit Program ===
    mov ah, 4Ch
    int 21h
main endp
end main