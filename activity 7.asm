.model small
.stack 100h
.data
nameMsg db "Name   : Your Name$"
rollMsg db 0Dh,0Ah, "Roll   : RollNumber$"
classMsg db 0Dh,0Ah, "Class  : Class$"
newline db 0Dh,0Ah, "$"     ; empty line

.code
start:
    mov ax, @data      ; initialize data segment
    mov ds, ax

    ; Print Name
    mov ah, 09h
    lea dx, nameMsg
    int 21h

    ; Print empty line
    mov ah, 09h
    lea dx, newline
    int 21h

    ; Print Roll Number
    mov ah, 09h
    lea dx, rollMsg
    int 21h

    ; Print empty line
    mov ah, 09h
    lea dx, newline
    int 21h

    ; Print Class
    mov ah, 09h
    lea dx, classMsg
    int 21h

    ; Print empty line
    mov ah, 09h
    lea dx, newline
    int 21h

    ; Exit program
    mov ah, 4Ch
    int 21h
end start
