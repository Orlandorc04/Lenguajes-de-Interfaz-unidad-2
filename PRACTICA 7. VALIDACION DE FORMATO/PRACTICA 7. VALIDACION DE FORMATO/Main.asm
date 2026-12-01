INCLUDE Irvine32.inc

.data
    cadena BYTE "Escribe una cadena (ejemplo TEC-123): ", 0
    msgValido BYTE "Cadena valida", 0
    msgInvalido BYTE "Cadena invalida", 0
    MAX = 20
    stringIn BYTE MAX+1 DUP(?)

.code
main PROC
    mov edx, OFFSET cadena 
    call WriteString 

    mov edx, OFFSET stringIn 
    mov ecx, MAX 
    call ReadString 

    cmp eax, 7 
    jne cadenaInvalida 

    mov esi, 0 
    mov ecx, 3 

validarLetras:
    mov al, stringIn[esi] 
    cmp al, 'A' 
    jl cadenaInvalida 

    cmp al, 'Z' 
    jg cadenaInvalida 

    inc esi 
    loop validarLetras 

    mov al, stringIn[3] 
    cmp al, '-' 
    jne cadenaInvalida 

    mov esi, 4 
    mov ecx, 3 

validarNumeros:
    mov al, stringIn[esi] 

    cmp al, '0' 
    jb cadenaInvalida 

    cmp al, '9' 
    ja cadenaInvalida 

    inc esi 
    loop validarNumeros 

    jmp cadenaValida 

cadenaValida:
    mov edx, OFFSET msgValido 
    call WriteString 
    jmp fin 

cadenaInvalida:
    mov edx, OFFSET msgInvalido 
    call WriteString 

fin:
    call Crlf 
    exit 
main ENDP

END main