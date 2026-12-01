INCLUDE Irvine32.inc

.data

.code
main PROC
	mov eax, 5
	
	jmp continuar
	mov eax, 10

	continuar: 
	call DumpRegs
	exit 
main ENDP

END main