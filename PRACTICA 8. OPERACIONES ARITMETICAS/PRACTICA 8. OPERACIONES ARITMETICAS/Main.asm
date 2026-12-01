INCLUDE Irvine32.inc

.data
.code

main PROC

    mov eax, 60 
    mov ebx, 24 

    add eax, ebx 
    sub eax, 15 
    nop

    mov eax, 12 
    mov al, 253 

    add al, 4 
    nop

    mov eax, 0 
    mov al, 127 

    add al, 1 
    nop

    mov eax, 25 
    mov ebx, 5 

    mul ebx 
    nop

    mov eax, -7 

    imul eax, eax, 3 

    nop

    mov eax, 94854 
    mov ebx, 94854 

    mul ebx 
    nop

    mov eax, 130 
    mov edx, 0 

    mov ebx, 13 
    div ebx 
    nop

    mov eax, -130 
    cdq 

    mov ebx, 13 
    idiv ebx 
    exit 
main ENDP

END main