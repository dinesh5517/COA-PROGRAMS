;  Write an assembly program to design a basic calculator
.model small
.stack 100h
.data
    msg1 db 'Enter first digit: $'
    msg2 db 13, 10, 'Enter second digit: $'
    msg3 db 13, 10, 'Enter operator (+, -, *, /): $'
    msg4 db 13, 10, 'Result is: $'
    errMsg db 13, 10, 'Invalid operator!$'
    num1 db ?
    num2 db ?
    result db ?
    operator db ?

.code
main:
    mov ax, @data
    mov ds, ax

    ; Prompt for first digit
    lea dx, msg1
    mov ah, 09h
    int 21h

    ; Read first digit
    mov ah, 01h
    int 21h
    sub al, '0'        ; Convert ASCII to integer
    mov num1, al

    ; Prompt for second digit
    lea dx, msg2
    mov ah, 09h
    int 21h

    ; Read second digit
    mov ah, 01h
    int 21h
    sub al, '0'
    mov num2, al

    ; Prompt for operator
    lea dx, msg3
    mov ah, 09h
    int 21h

    ; Read operator
    mov ah, 01h
    int 21h
    mov operator, al

    ; Perform operation
    mov al, num1
    mov bl, num2

    ; Check operator
    cmp operator, '+'
    je add_op
    cmp operator, '-'
    je sub_op
    cmp operator, '*'
    je mul_op
    cmp operator, '/'
    je div_op

    ; Invalid operator
    lea dx, errMsg
    mov ah, 09h
    int 21h
    jmp exit

add_op:
    add al, bl
    jmp display_result

sub_op:
    sub al, bl
    jmp display_result

mul_op:
    mul bl          ; AL = AL * BL
    jmp display_result

div_op:
    cmp bl, 0
    je div_error
    xor ah, ah      ; Clear AH before division
    div bl          ; AL = AL / BL
    jmp display_result

div_error:
    lea dx, errMsg
    mov ah, 09h
    int 21h
    jmp exit

display_result:
    add al, '0'      ; Convert result to ASCII
    mov result, al

    ; Show result
    lea dx, msg4
    mov ah, 09h
    int 21h

    mov dl, result
    mov ah, 02h
    int 21h

exit:
    mov ah, 4Ch
    int 21h
end main
