.MODEL SMALL
.STACK 100h
.CODE
MAIN PROC
    MOV DL, 'X'    ; Cargamos directamente el carácter en DL
    MOV AH, 02h    ; Función para imprimir carácter
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN