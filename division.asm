.MODEL SMALL
.STACK 100h
.CODE
MAIN PROC
    MOV AX, 8      ; Dividendo en AX
    MOV BL, 2      ; Divisor en BL
    DIV BL         ; Divide AX / BL. Cociente va a AL, residuo a AH

    MOV DL, AL     ; Tomamos el cociente (AL)
    ADD DL, '0'    ; Convertir a ASCII
    MOV AH, 02h    ; Imprimir
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN