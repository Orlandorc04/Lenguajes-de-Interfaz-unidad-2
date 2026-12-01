 INCLUDE Irvine32.inc

 .data
    nombreArchivo BYTE "Inventario.txt", 0
    texto BYTE "125", 0
    archivoHandle DWORD ?

    mensajeExito BYTE "Archivo guardado correctamente.", 0
    mensajeError BYTE "No se pudo guardar el archivo.", 0
    
.code
main PROC
    ; 1. Crear archivo txt.
    mov edx, OFFSET nombreArchivo
    call CreateOutputFile

    cmp eax, INVALID_HANDLE_VALUE
    je error

    mov archivoHandle, eax

    ; 2. Escribir caracteres en archivo txt.
    mov eax, archivoHandle
    call CloseFile

    test eax, eax
    jz error

    mov edx, OFFSET mensajeExito
    call WriteString
    jmp fin

errorEscritura:
    mov eax, archivoHandle
    call CloseFile
error:
    mov edx, OFFSET mensajeError
    call WriteString
fin:
    exit
    
main ENDP

END main