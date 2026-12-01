INCLUDE Irvine32.inc

.data

.code

main PROC
    mov eax, 0
    mov ebx, 0
    mov ecx, 0
    mov edx, 0

    ; 1 - SHL: DESPLAZAR UNA POSICION A LA IZQUIERDA
    mov al, 10000000b ; Guarda el valor binario en AL
    shl al, 1 ; Desplaza 1 bit hacia la izquierda

    call DumpRegs ; Muestra el contenido de los registros
    call WriteBin ; Muestra el resultado en binario

    ; 2 - SHR: DESPLAZAR UNA POSICION A LA DERECHA
    mov al, 00001101b ; Guarda el valor binario en AL
    shr al, 1 ; Desplaza 1 bit hacia la derecha

    call DumpRegs ; Muestra el contenido de los registros
    call WriteBin ; Muestra el resultado en binario

    ; 3 - SAR: DESPLAZAMIENTO CON SIGNO
    mov al, -9 ; Guarda un numero negativo en AL
    sar al, 1 ; Desplaza 1 bit conservando el signo

    call DumpRegs ; Muestra el contenido de los registros
    call WriteBin ; Muestra el resultado en binario

    ; 4 - DESPLAZAMIENTO CON CONSTANTE
    mov al, 00001111b ; Guarda el valor binario en AL
    shl al, 2 ; Desplaza 2 bits hacia la izquierda

    call DumpRegs ; Muestra el contenido de los registros
    call WriteBin ; Muestra el resultado en binario

    ; 5 - DESPLAZAMIENTO CON CL
    mov al, 00010100b ; Guarda el valor binario en AL
    mov cl, 2 ; Guarda la cantidad de desplazamientos en CL
    shr al, cl ; Desplaza a la derecha la cantidad indicada por CL

    call DumpRegs ; Muestra el contenido de los registros
    call WriteBin ; Muestra el resultado en binario

    ; 6 - ROR, ROL, RCL, RCR

    ; ROR
    mov al, 10000001b ; Guarda el valor binario en AL
    ror al, 1 ; Rota 1 bit hacia la derecha

    call DumpRegs ; Muestra el contenido de los registros
    call WriteBin ; Muestra el resultado en binario

    ; ROL
    mov al, 10000001b ; Guarda el valor binario en AL
    rol al, 1 ; Rota 1 bit hacia la izquierda

    call DumpRegs ; Muestra el contenido de los registros
    call WriteBin ; Muestra el resultado en binario

    ; RCL
    clc ; Limpia el bit de acarreo
    mov al, 10000001b ; Guarda el valor binario en AL
    rcl al, 1 ; Rota a la izquierda utilizando el carry

    call DumpRegs ; Muestra el contenido de los registros
    call WriteBin ; Muestra el resultado en binario

    ; RCR
    clc ; Limpia el bit de acarreo
    mov al, 10000001b ; Guarda el valor binario en AL
    rcr al, 1 ; Rota a la derecha utilizando el carry

    call DumpRegs ; Muestra el contenido de los registros
    call WriteBin ; Muestra el resultado en binario

    exit ; Termina el programa
main ENDP

END main