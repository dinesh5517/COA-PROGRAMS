.model small
.stack 100h
.data
msg1 db 'Enter first digit: $'
msg2 db 13,10,'Enter second digit: $'
msg3 db 13,10,'You entered: $'
msg4 db 13,10,'Sum is: $'
num1 db ?
num2 db ?
sum db ?

.code
main proc
    mov ax, @data      ; Initialize data segment
    mov ds, ax

    ;--- Prompt for first digit ---
    lea dx, msg1
    mov ah, 09h
    int 21h

    mov ah, 01h         ; Read first character
    int 21h
    sub al, '0'         ; Convert ASCII to number
    mov num1, al

    ;--- Prompt for second digit ---
    lea dx, msg2
    mov ah, 09h
    int 21h

    mov ah, 01h         ; Read second character
    int 21h
    sub al, '0'
    mov num2, al

    ;--- Display entered numbers ---
    lea dx, msg3
    mov ah, 09h
    int 21h

    ; Display num1
    mov dl, num1
    add dl, '0'         ; Convert number to ASCII
    mov ah, 02h
    int 21h

    mov dl, ' '         ; Print space
    mov ah, 02h
    int 21h

    ; Display num2
    mov dl, num2
    add dl, '0'
    mov ah, 02h
    int 21h

    ;--- Calculate sum ---
    mov al, num1
    add al, num2
    mov sum, al

    ;--- Display sum ---
    lea dx, msg4
    mov ah, 09h
    int 21h

    mov dl, sum
    add dl, '0'         ; Convert number to ASCII
    mov ah, 02h
    int 21h

    ;--- Exit program ---
    mov ah, 4Ch
    int 21h
main endp
end main
