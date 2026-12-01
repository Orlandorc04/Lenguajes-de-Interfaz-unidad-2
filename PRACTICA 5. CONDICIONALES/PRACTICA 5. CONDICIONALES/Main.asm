INCLUDE Irvine32.inc

.code
main PROC

    mov ebx, 1 

cicloWhile:
    cmp ebx, 100 

    jg fin 

    mov eax, ebx 
    call WriteDec 
    call Crlf 

    inc ebx 
    jmp cicloWhile 

fin:
    call Crlf 
    mov ebx, 1 

cicloDoWhile:

    mov eax, ebx 
    call WriteDec 
    call Crlf 

    inc ebx 
    cmp ebx, 100 

    jle cicloDoWhile 

    exit 
main ENDP

END main