INCLUDE Irvine32.inc

.data
    numero BYTE "Escribe un numero: ", 0
    mensajeIntentar BYTE "Ingrese nuevamente un numero", 0
    mensajeCero BYTE "Programa terminado, se ingreso el 0", 0

.code

main PROC
    
ciclo:
    mov edx, OFFSET numero 
    call Crlf 
    call WriteString 

    call ReadInt 

    cmp eax, 0 

    je fin 

    mov edx, OFFSET mensajeIntentar 
    call Crlf 
    call WriteString 

    jmp ciclo 

fin:
    mov edx, OFFSET mensajeCero 
    call Crlf 
    call WriteString 

    exit 
main ENDP

END main