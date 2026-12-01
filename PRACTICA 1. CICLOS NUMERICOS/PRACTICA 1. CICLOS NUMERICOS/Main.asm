INCLUDE Irvine32.inc

.data

.code
main PROC
    mov ecx, 20

ciclo: 
    mov eax, ecx

    call WriteDec
    call Crlf
    loop ciclo

    exit
    
main ENDP

END main