.model small                   ; Define memory model as small (64KB code + 64KB data)
    .stack 100h                   ; Allocate 256 bytes (100h) for stack
   
    .data                         ; Data segment begins
    msg1 db 'Enter first digit: $'         ; Message to prompt for the first digit
    msg2 db 13, 10, 'Enter second digit: $' ; Message to prompt for the second digit (new line + carriage return)
    msg3 db 13, 10, 'Sum is: $'            ; Message to display before the result (new line + carriage return)
    num1 db ?                              ; Variable to store the first number
    num2 db ?                              ; Variable to store the second number
    result db ?                            ; Variable to store the result
   
    .code                         ; Code segment begins
    main:
    mov ax, @data             ; Load address of data segment into AX
    mov ds, ax                ; Initialize DS with the address in AX
   
    ; Display message 1
    lea dx, msg1              ; Load address of msg1 into DX
    mov ah, 09h               ; Function 09h: Display string
    int 21h                   ; DOS interrupt to display msg1
   
    ; Read first digit
    mov ah, 01h               ; Function 01h: Read character from keyboard
    int 21h                   ; DOS interrupt to read input into AL
    sub al, '0'               ; Convert ASCII character to numeric digit (e.g., '5' -> 5)
    mov num1, al              ; Store the numeric digit in num1
   
    ; Display message 2
    lea dx, msg2              ; Load address of msg2 into DX
    mov ah, 09h               ; Function 09h: Display string
    int 21h                   ; DOS interrupt to display msg2
   
    ; Read second digit
    mov ah, 01h               ; Function 01h: Read character from keyboard
    int 21h                   ; DOS interrupt to read input into AL
    sub al, '0'               ; Convert ASCII to numeric digit
    mov num2, al              ; Store the numeric digit in num2
   
    ; Add numbers
    mov al, num1              ; Load first number into AL
    add al, num2              ; Add second number to AL
    add al, '0'               ; Convert result from integer to ASCII for display
    mov result, al            ; Store ASCII result in result variable
   
    ; Display result message
    lea dx, msg3              ; Load address of msg3 into DX
    mov ah, 09h               ; Function 09h: Display string
    int 21h                   ; DOS interrupt to display msg3
   
    ; Display result
    mov dl, result            ; Load result into DL for printing
    mov ah, 02h               ; Function 02h: Display character in DL
    int 21h                   ; DOS interrupt to display result character
   
    ; Exit program
    mov ah, 4Ch               ; Function 4Ch: Terminate program
    int 21h                   ; DOS interrupt to terminate program
   
    end main                      ; Mark the end of program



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
