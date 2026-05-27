.MODEL SMALL
.STACK 100h
.CODE
MAIN PROC
    ; 1. Leer tecla
    MOV AH, 01h    ; Función para leer con eco
    INT 21h        ; Lo que tecleas queda en AL (Ya en ASCII)
    MOV BL, AL     ; Guardamos el carácter en BL temporalmente

    ; 2. Imprimir un separador '-'
    MOV DL, '-'
    MOV AH, 02h
    INT 21h

    ; 3. Imprimir un separador '>'
    MOV DL, '>'
    MOV AH, 02h
    INT 21h

    ; 4. Imprimir el número leído
    MOV DL, BL     ; Recuperamos el carácter
    MOV AH, 02h    ; Imprimir
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN