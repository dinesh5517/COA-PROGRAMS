; Program: Sum of N integers (multi-digit support) - corrected
.model small
.stack 100h

.data
    msg1 db 'Enter value of n: $'
    msg2 db 0Dh,0Ah,'Enter a number: $'
    msg3 db 0Dh,0Ah,'Sum = $'
    sum  dw 0
    n    db ?
    temp dw 0

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Ask for n
    lea dx, msg1
    mov ah, 09h
    int 21h

    mov ah, 01h        ; read single char for n
    int 21h
    sub al, '0'
    mov n, al

    mov cl, n          ; loop counter (CL)
    xor ax, ax
    mov sum, ax        ; sum = 0

input_loop:
    lea dx, msg2
    mov ah, 09h
    int 21h

    ; temp = 0
    xor ax, ax
    mov temp, ax

read_digits:
    mov ah, 01h
    int 21h            ; read one character into AL
    cmp al, 0Dh        ; Enter? (CR)
    je number_done

    sub al, '0'        ; convert ASCII -> digit (0..9)
    xor ah, ah         ; AX = digit as word
    mov di, ax         ; save digit in DI (16-bit) — DI won't be clobbered by MUL

    mov ax, temp       ; AX = current temp
    mov bx, 10
    mul bx             ; DX:AX = AX * BX  (temp * 10)
    add ax, di         ; AX = temp*10 + digit
    mov temp, ax       ; store updated temp++++

    jmp read_digits

number_done:
    mov ax, temp
    add sum, ax        ; sum += temp

    dec cl
    jnz input_loop

    ; Print result
    lea dx, msg3
    mov ah, 09h
    int 21h

    mov ax, sum
    call print_num

    mov ah, 4Ch
    int 21h
main endp

print_num proc
    mov bx, 10
    xor cx, cx

next_digit:
    xor dx, dx
    div bx         
    push dx
    inc cx
    test ax, ax
    jnz next_digit

print_loop:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop print_loop
    ret
print_num endp

end main
