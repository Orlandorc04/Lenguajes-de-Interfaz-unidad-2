INCLUDE Irvine32.inc

.data

cantidadInicial DWORD 25
cantidadRecibida DWORD ?
existenciaActual DWORD ?
recepcion BYTE "Ingrese una cantidad (1-99): ",0
msgError BYTE "Cantidad recibida invalida",0
msg1 BYTE "Existencia inicial ",0
msg2 BYTE " + recepcion de ",0
msg3 BYTE " existencia actual ",0
msg4 BYTE " unidades",0
cadena BYTE 10 DUP(0)
buffer BYTE 3 DUP(0)

.code
main PROC

capturar:

    mov edx, OFFSET recepcion ; Prepara el mensaje para pedir la cantidad
    call WriteString ; Muestra el mensaje

    mov edx, OFFSET buffer ; Guarda donde se almacenara la entrada
    mov ecx, SIZEOF buffer ; Tamaño maximo de caracteres
    call ReadString ; Lee lo que escribe el usuario

    cmp eax, 0 ; Revisa si no escribio nada
    je error ; Si esta vacio muestra error

    cmp eax, 2 ; Revisa si escribio mas de 2 digitos
    ja error ; Si escribio mas de 2 muestra error

    mov bl, buffer[0] ; Guarda el primer caracter en BL

    cmp bl, '0' ; Revisa si es menor que 0
    jb error

    cmp bl, '9' ; Revisa si es mayor que 9
    ja error

    cmp eax, 1
    je unDigito

    mov bl, buffer[1] ; Guarda el segundo caracter en BL

    cmp bl, '0'  ; Revisa si es menor que 0
    jb error

    cmp bl, '9' ; Revisa si es mayor que 9
    ja error

    movzx eax, buffer[0] ; Toma el primer digito
    sub eax, '0' ; Lo convierte a numero

    mov ebx, 10 ; Guarda 10 en EBX
    mul ebx ; Multiplica por 10

    movzx ebx, buffer[1] ; Toma el segundo digito
    sub ebx, '0' ; Lo convierte a numero

    add eax, ebx ; Forma el numero completo
    jmp validarRango

unDigito:
    movzx eax, buffer[0] ; Toma el unico digito
    sub eax, '0' ; Lo convierte a numero

validarRango:
    cmp eax, 1 ; Revisa si es menor que 1
    jb error

    cmp eax, 99 ; Revisa si es mayor que 99
    ja error

    mov cantidadRecibida, eax ; Guarda la cantidad recibida
    mov eax, cantidadInicial ; Carga la existencia inicial
    add eax, cantidadRecibida ; Suma la cantidad recibida
    mov existenciaActual, eax ; Guarda la existencia actual

    ; MUESTRA LA EXISTNCIA INICIAL
    mov edx, OFFSET msg1
    call WriteString

    mov eax, cantidadInicial
    mov esi, OFFSET cadena
    call convertirDecimal

    mov edx, OFFSET cadena
    call WriteString

    ; MUESTRA LA CANTIDAD RECIBIDA
    mov edx, OFFSET msg2
    call WriteString

    mov eax, cantidadRecibida
    mov esi, OFFSET cadena
    call convertirDecimal

    mov edx, OFFSET cadena
    call WriteString

    ; MUESTRA LA EXISTENCIA ACTUAL
    mov edx, OFFSET msg3
    call WriteString

    mov eax, existenciaActual
    mov esi, OFFSET cadena
    call convertirDecimal

    mov edx, OFFSET cadena
    call WriteString

    mov edx, OFFSET msg4
    call WriteString

    call Crlf ; Realiza un salto de linea
    exit ; Termina el programa
error:

    mov edx, OFFSET msgError ; Prepara el mensaje de error
    call WriteString ; Muestra el mensaje
    call Crlf ; Realiza un salto de linea
    jmp capturar ; Vuelve a pedir la cantidad
main ENDP
convertirDecimal PROC

    mov ecx, 0 ; Contador de digitos
    mov ebx, 10 ; Divisor para obtener cada digito

convertirLoop:
    mov edx, 0 ; Limpia EDX antes de dividir
    div ebx ; Divide entre 10

    push edx ; Guarda el residuo en la pila
    inc ecx ; Cuenta un digito mas

    cmp eax, 0 ; Revisa si aun quedan digitos
    jne convertirLoop ; Si quedan, repite

cadenaLoop:
    pop edx ; Recupera un digito de la pila
    add dl, '0' ; Lo convierte a ASCII

    mov [esi], dl ; Guarda el caracter en la cadena
    inc esi ; Avanza a la siguiente posicion

    loop cadenaLoop ; Repite hasta terminar

    mov BYTE PTR [esi], 0 ; Agrega el fin de cadena

    ret ; Regresa al programa
convertirDecimal ENDP

END main