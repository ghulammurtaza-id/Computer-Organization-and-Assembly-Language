INCLUDE Irvine32.inc

.data
info BYTE "Ghulam Murtaza", 0

.code
start PROC
    mov edx, OFFSET info
    call WriteString

    exit
start ENDP

END start
