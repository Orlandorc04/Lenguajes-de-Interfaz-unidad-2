INCLUDE Irvine32.inc

.data
.code
main PROC

    mov eax, 40 
    push eax 

    nop

    mov eax, 0 
    pop ebx 

    nop

    mov eax, 10 
    push eax 

    mov eax, 20 
    push eax 

    mov eax, 30 
    push eax 

    nop

    pop eax 
    pop ebx 
    pop ecx 

    nop

    mov eax, 100 
    mov ebx, 200 

    push eax 
    push ebx 

    pop ebx 
    pop eax 

    nop

    mov eax, 50 
    mov ebx, 100 

    call aumentarDiez 

    nop

    exit
main ENDP
aumentarDiez PROC

    add eax, 10 

    ret 

aumentarDiez ENDP
END main