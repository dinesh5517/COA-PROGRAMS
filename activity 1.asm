.model small
.stack 100h
.data
hello db "hello world"

.code
start:
    mov ax, @data
    mov ds, ax
    mov es, ax           

    mov ah, 13h          
    mov al, 1            
    mov bh, 0            
    mov bl, 07h          
    mov dh, 5            
    mov dl, 5            
    mov cx, 11           
    mov bp, offset hello 
    int 10h              

    mov ah, 4Ch      
    int 21h
end start
