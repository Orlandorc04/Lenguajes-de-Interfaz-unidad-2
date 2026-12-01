INCLUDE Irvine32.inc

.data
    msg BYTE "Escribe un numero: ", 0
    incremento BYTE "Incremento: ", 0
    decremento BYTE "Decremento: ", 0

.code
main PROC

    mov edx, OFFSET msg 
    call WriteString 
    call ReadInt 
    mov ebx, eax 

    mov edx, OFFSET incremento 
    call WriteString 
    inc eax 
    call WriteInt 
    call Crlf 

    mov eax, ebx 

    mov edx, OFFSET decremento 
    call WriteString 
    dec eax 
    call WriteInt 
    call Crlf 
    exit 
main ENDP

END main