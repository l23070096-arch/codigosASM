.MODEL SMALL
.STACK 100h
.CODE
MAIN PROC
    ; 1. Leer el primer número
    MOV AH, 01h
    INT 21h
    SUB AL, '0'
    MOV BL, AL     ; BL = Primer número

    ; 2. Leer el operador (+, -, *, /)
    MOV AH, 01h
    INT 21h
    MOV BH, AL     ; BH = Carácter del operador

    ; 3. Leer el segundo número
    MOV AH, 01h
    INT 21h
    SUB AL, '0'
    MOV CL, AL     ; CL = Segundo número

    ; Imprimir el signo '='
    MOV DL, '='
    MOV AH, 02h
    INT 21h

    ; =======================================================
    ; ENRUTADOR DE OPERACIONES
    ; =======================================================
    CMP BH, '+'
    JE OP_SUMA

    CMP BH, '-'
    JE OP_RESTA

    CMP BH, '*'
    JE OP_MULT

    CMP BH, '/'
    JE OP_DIV

    JMP TERMINAR   ; Si es otro carácter, sale

    ; =======================================================
    ; SECCIONES DE ARITMÉTICA
    ; =======================================================
OP_SUMA:
    MOV AL, BL
    ADD AL, CL     ; AL = BL + CL
    JMP MOSTRAR_RESULTADO

OP_RESTA:
    CMP BL, CL     ; ¿El primer número es menor que el segundo?
    JGE RESTA_NORMAL
    
    ; Si es menor (ej. 2-6), imprimimos el signo menos '-'
    MOV DL, '-'
    MOV AH, 02h
    INT 21h
    
    ; Volvemos el resultado positivo restando al revés: CL - BL
    MOV AL, CL
    SUB AL, BL
    JMP MOSTRAR_RESULTADO

RESTA_NORMAL:
    MOV AL, BL
    SUB AL, CL     ; AL = BL - CL
    JMP MOSTRAR_RESULTADO

OP_MULT:
    MOV AL, BL
    MUL CL         ; AX = AL * CL (El resultado queda en AL)
    JMP MOSTRAR_RESULTADO

OP_DIV:
    CMP CL, 0      ; Evitar división entre cero
    JE TERMINAR
    MOV AH, 0
    MOV AL, BL
    DIV CL         ; AL = AL / CL (Cociente en AL)
    JMP MOSTRAR_RESULTADO

    ; =======================================================
    ; DESGLOSE Y DESPLIEGUE EN PANTALLA
    ; =======================================================
MOSTRAR_RESULTADO:
    CMP AL, 10     ; ¿El resultado es de un solo dígito? (menor a 10)
    JL UN_DIGITO

    ; Si tiene dos dígitos (ej: 15)
    MOV AH, 0      ; Limpiamos AH para dividir AX
    MOV CH, 10
    DIV CH         ; AX / 10 -> AL = Cociente (Decenas), AH = Residuo (Unidades)
    
    MOV DH, AH     ; Guardamos las unidades en DH temporalmente
    MOV DL, AL     ; Movemos las decenas a DL
    ADD DL, '0'    ; Convertimos decenas a ASCII
    MOV AH, 02h    ; Imprimir decenas
    INT 21h
    
    MOV DL, DH     ; Recuperamos las unidades en DL
    ADD DL, '0'    ; Convertimos unidades a ASCII
    MOV AH, 02h    ; Imprimir unidades
    INT 21h
    JMP TERMINAR

UN_DIGITO:
    MOV DL, AL
    ADD DL, '0'    ; Conversión ASCII simple
    MOV AH, 02h
    INT 21h

TERMINAR:
    MOV AH, 4Ch    ; Volver a DOS de forma segura
    INT 21h
MAIN ENDP
END MAIN