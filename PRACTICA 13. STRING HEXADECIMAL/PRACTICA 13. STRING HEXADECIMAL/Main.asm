INCLUDE Irvine32.inc

.data
    valorOriginal DWORD 12AB34CDh
    bufferHex     BYTE 9 DUP(0)

.code
main PROC
    mov eax, 12AB34CDh
    mov ecx, 8
    mov esi, 7

conv_loop:
    push eax
    and eax, 0Fh
    
    cmp al, 9
    jbe es_num
    
    add al, 'A' - 10
    jmp almacenar

es_num:
    add al, '0'

almacenar:
    mov bufferHex[esi], al
    pop eax
    shr eax, 4
    dec esi
    loop conv_loop

    mov edx, OFFSET bufferHex
    call WriteString
    call Crlf

    exit
main ENDP

END main