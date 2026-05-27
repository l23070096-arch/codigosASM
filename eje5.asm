.MODEL SMALL
.STACK 100h

.DATA
    mi_numero DB 5 ; Definimos el número 5 en la memoria

.CODE
MAIN PROC
    ; Inicializar segmento de datos
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, mi_numero ; Lee el dato desde la memoria a AL

    MOV DL, AL     
    ADD DL, '0'    ; Convertir a ASCII
    MOV AH, 02h    
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP
END MAIN