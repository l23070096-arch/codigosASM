.MODEL SMALL
.STACK 100h
.CODE
MAIN PROC
    MOV AL, 2      ; Multiplicando
    MOV BL, 4      ; Multiplicador
    MUL BL         ; AL = AL * BL. Ahora AL = 8

    MOV DL, AL     ; Mover a DL para imprimir
    ADD DL, '0'    ; Convertir a ASCII
    MOV AH, 02h    ; Imprimir
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN