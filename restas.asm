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

    ; Operación
    MOV BL, 30
    SUB BL, 12       ; Resultado = 18

    ; Preparar división
    MOV AX, 0
    MOV AL, BL
    MOV CL, 10
    DIV CL           ; AL = decenas, AH = unidades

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

    ; Salir del programa
    MOV AH, 4Ch
    INT 21h

MAIN ENDP
END MAIN
