.MODEL SMALL
.STACK 100h
.DATA
    mensaje DB 'Resultado: $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    ; Mostrar mensaje
    LEA DX, mensaje
    MOV AH, 09h
    INT 21h
    ; Suma
    MOV AL, 15
    ADD AL, 7      ; Resultado = 22
    ; Separar decenas y unidades
    MOV AH, 0
    MOV BL, 10
    DIV BL          ; AL = decenas, AH = unidades
    ; Imprimir decenas
    ADD AL, 30h
    MOV DL, AL
    MOV AH, 02h
    INT 21h
    ; Imprimir unidades
    MOV DL, AH
    ADD DL, 30h
    MOV AH, 02h
    INT 21h
    ; Salir
    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN