.MODEL SMALL
.STACK 100h
.CODE
MAIN PROC
    MOV DL, 9      ; Cargamos el valor numérico 9 (no imprimible directamente)
    ADD DL, '0'    ; Le sumamos '0' para que se vuelva el carácter ASCII '9'
    
    MOV AH, 02h    ; Imprimir
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN