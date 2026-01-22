;Program 1  Conditional Jump / Skip
INCLUDE Irvine32.inc

.data
msg1 BYTE "Welcome",0
msg2 BYTE "You should not see this",0
msg3 BYTE "Goodbye",0

.code
main PROC

    mov edx, OFFSET msg1
    call WriteString
    call Crlf

    jmp SkipMsg

    mov edx, OFFSET msg2
    call WriteString
    call Crlf

SkipMsg:
    mov edx, OFFSET msg3
    call WriteString
    call Crlf

    exit
main ENDP
END main

;Program 2 Loop Print Numbers
INCLUDE Irvine32.inc

.data

.code
main PROC

    mov ecx, 11
    mov eax, 5

PrintLoop:
    call WriteInt
    call Crlf
    inc eax
    loop PrintLoop

    exit
main ENDP
END main

;Program 3 Star Pattern
INCLUDE Irvine32.inc

.data
star BYTE "*",0
rows DWORD 5

.code
main PROC

    mov ecx, rows
    mov ebx, 1

Outer:
    mov eax, ecx
    mov ecx, ebx

Inner:
    mov edx, OFFSET star
    call WriteString
    loop Inner

    call Crlf
    inc ebx
    mov ecx, eax
    loop Outer

    exit
main ENDP
END main