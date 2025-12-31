.model small            ; Small memory model
.stack 100h             ; 256-byte stack

.data
    msg1 db 'Enter first 2-digit number: $'    
    msg2 db 0Dh, 0Ah, 'Enter second 2-digit number: $'
    msg3 db 0Dh, 0Ah, 'Sum is: $'              

.code
main:
    mov ax, @data       ; Load data segment
    mov ds, ax          

    ; ---- First number input ----
    mov ah, 09h        
    lea dx, msg1        
    int 21h            

    mov ah, 01h         ; Read tens digit
    int 21h            
    sub al, 30h        
    mov ah, 0          
    mov bl, 10          
    mul bl              ; AX = tens * 10
    mov si, ax          

    mov ah, 01h         ; Read ones digit
    int 21h
    sub al, 30h        
    mov ah, 0          
    add si, ax          ; SI = full first number

    ; ---- Second number input ----
    mov ah, 09h        
    lea dx, msg2        
    int 21h            

    mov ah, 01h         ; Read tens digit
    int 21h
    sub al, 30h        
    mov ah, 0          
    mov bl, 10          
    mul bl              ; AX = tens * 10
    mov di, ax          

    mov ah, 01h         ; Read ones digit
    int 21h
    sub al, 30h        
    mov ah, 0          
    add di, ax          ; DI = full second number

    ; ---- Add the two numbers ----
    add si, di          

    ; ---- Display result ----
    mov ah, 09h        
    lea dx, msg3        
    int 21h            

    mov ax, si          
    mov bx, 10          
    xor cx, cx          

store_digits:          
    xor dx, dx          
    div bx              
    push dx            
    inc cx              
    cmp ax, 0          
    jne store_digits    

print_digits:          
    pop dx              
    add dl, 30h        
    mov ah, 02h        
    int 21h            
    loop print_digits  

    mov ah, 4Ch        
    int 21h
