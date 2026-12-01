INCLUDE Irvine32.inc

.data
alarmaEncencida BYTE "Alarma encendida",0
alarmaApagada BYTE "Alarma apagada",0

; Estados de computadora:
; 0 - Computadora encendida
; 1 - Alarma encendida
; 2 - Computadora conectada a internet
; Estados: 0 = Apagado, 1 = Encendido

; Estado inicial: 0000 0101

.code
main PROC

    ; 1 - OPERACION AND: REVISAR SI LA ALARMA ESTA ENCENDIDA
    mov eax, 0 ; Limpia EAX para que inicie desde cero
    mov al, 00000101b ; Guarda el estado inicial en AL
    and al, 00000010b ; Revisa solamente el bit de la alarma mediante una mascara

    call WriteBin ; Muestra el resultado en binario

    nop

    ; 2 - OPERACION OR: ENCENDER LA ALARMA
    mov eax, 0 ; Limpia EAX para que vuelva a iniciar desde cero
    mov al, 00000101b ; Vuelve a cargar el estado inicial
    or al, 00000010b ; Enciende la alarma mediante el or en la mascara con la comparacion de bits

    call WriteBin ; Muestra el nuevo estado en binario

    nop

    ; 3 - OPERACION XOR: CAMBIAR EL ESTADO DE LA COMPUTADORA
    mov eax, 0 ; Limpia EAX para que vuelva a iniciar desde cero
    mov al, 00000101b ; Carga el estado inicial
    xor al, 00000001b ; Cambia el estado de la computadora

    call WriteBin ; Si estaba encendida se apaga y si estaba apagada se enciende
    call Crlf

    nop

    ; 4 - OPERACION TEST: REVISAR SI LA ALARMA ESTA ENCENDIDA
    mov eax, 0 ; Limpia EAX para que vuelva a iniciar desde cero
    mov al, 00000111b ; Estado con la alarma encendida

    test al, 00000010b ; Revisa si el bit de la alarma esta encendido mediante una mascara
    jz apagarAlarma ; Si el bit es igual a 0, salta a alarmaApagada

    mov edx, OFFSET alarmaEncencida ; Apunta el mensaje de alarma encendida
    call WriteString ; Muestra el mensaje de alarma encendida
    call Crlf ; Realiza salto de linea
    jmp fin ; Salta a fin

apagarAlarma:
    mov edx, OFFSET alarmaApagada ; Mensaje de alarma apagada
    call WriteString ; Muestra el mensaje de alarma encendida
    call Crlf ; Realiza salto de linea

fin:
    exit ; Termina el programa
main ENDP

END main