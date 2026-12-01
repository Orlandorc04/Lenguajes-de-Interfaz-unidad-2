INCLUDE Irvine32.inc

.data
    msgIguales BYTE "Los numeros son iguales", 0
    msgDiferentes BYTE "Los numeros son diferentes", 0

.code
main PROC

    mov eax, 30 
    mov ebx, 30 

    cmp eax, ebx 

    je iguales 
    mov edx, OFFSET msgDiferentes 
    call WriteString 

    jmp fin 

iguales: 
    mov edx, OFFSET msgIguales 
    call WriteString 

fin: 
    exit 

main ENDP

END main