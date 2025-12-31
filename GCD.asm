.MODEL SMALL
.STACK 100H
.DATA
    MSG1 DB 0DH,0AH,'Enter First Number: $'
    MSG2 DB 0DH,0AH,'Enter Second Number: $'
    MSG3 DB 0DH,0AH,'Subtraction Result is: $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; -------------------------
    ; ASK FIRST NUMBER
    ; -------------------------
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

    MOV AH, 01H     ; read char
    INT 21H
    SUB AL, 30H     ; convert ASCII to number
    MOV BL, AL      ; BL = first number

    ; -------------------------
    ; ASK SECOND NUMBER
    ; -------------------------
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    SUB AL, 30H     ; convert ASCII to number
    MOV CL, AL      ; CL = second number

    ; -------------------------
    ; SUBTRACTION
    ; -------------------------
    SUB BL, CL      ; BL = BL - CL

    ; -------------------------
    ; DISPLAY RESULT
    ; -------------------------
    LEA DX, MSG3
    MOV AH, 09H
    INT 21H

    MOV AL, BL
    ADD AL, 30H     ; convert back to ASCII
    MOV DL, AL
    MOV AH, 02H
    INT 21H

    MOV AH,4CH
    INT 21H
MAIN ENDP
END MAIN
