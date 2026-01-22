;Program 1 AL Arithmetic 1
INCLUDE Irvine32.inc

.code
main PROC

    mov al, 7Fh
    sub al, 1h
    call DumpRegs

    exit
main ENDP
END main

;Program 2 AL Arithmetic 2
INCLUDE Irvine32.inc

.code
main PROC

    mov al, 7Fh
    sub al, 80h
    call DumpRegs

    exit
main ENDP
END main

;Program 3 Addresses of Variables
INCLUDE Irvine32.inc

.data
bVal BYTE 12h
wVal WORD 1234h
dVal DWORD 12345678h

.code
main PROC

    mov esi, OFFSET bVal
    call DumpRegs
    call Crlf

    mov esi, OFFSET wVal
    call DumpRegs
    call Crlf

    mov esi, OFFSET dVal
    call DumpRegs

    exit
main ENDP
END main

;Program 4 Access WORD inside DWORD
INCLUDE Irvine32.inc

.data
bVal BYTE 12h
wVal WORD 1234h
dVal DWORD 12345678h

.code
main PROC

    mov ax, WORD PTR [dVal + 2]
    movzx eax, ax
    call DumpRegs

    exit
main ENDP
END main

;Program 5  TYPE Operator Example
INCLUDE Irvine32.inc

.data
bVal BYTE 12h
wVal WORD 1234h
dVal DWORD 12345678h

.code
main PROC

    mov bx, TYPE bVal
    call DumpRegs
    call Crlf

    mov bx, TYPE wVal
    call DumpRegs
    call Crlf

    mov bx, TYPE dVal
    call DumpRegs

    exit
main ENDP
END main

Program 6 LENGTHOF / SIZEOF Arrays
INCLUDE Irvine32.inc

.data
bArr BYTE 10,20,30,40
wArr WORD 100h,200h,300h
dArr DWORD 5 DUP(0)
msgA BYTE "Length:",0
msgB BYTE "Size:",0

.code
main PROC

    mov edx, OFFSET msgA
    call WriteString
    mov ax, LENGTHOF bArr
    mov bx, LENGTHOF wArr
    mov cx, LENGTHOF dArr
    call DumpRegs
    call Crlf

    mov edx, OFFSET msgB
    call WriteString
    mov ax, SIZEOF bArr
    mov bx, SIZEOF wArr
    mov cx, SIZEOF dArr
    call DumpRegs

    exit
main ENDP
END main

;Program 7 Display Byte and Word Arrays
INCLUDE Irvine32.inc

.data
byteArr BYTE 11h,22h,33h
wordArr WORD 4444h,5555h,6666h
msgByte BYTE "Part A:",0
msgWord BYTE "Part B:",0

.code
main PROC

    mov edx, OFFSET msgByte
    call WriteString
    call Crlf
    mov esi, OFFSET byteArr
    mov ecx, 3
readByte:
    mov al, [esi]
    movzx eax, al
    call WriteHex
    call Crlf
    inc esi
    loop readByte

    call Crlf
    mov edx, OFFSET msgWord
    call WriteString
    call Crlf
    mov esi, OFFSET wordArr
    mov ecx, 3
readWord:
    mov ax, [esi]
    movzx eax, ax
    call WriteHex
    call Crlf
    add esi, 2
    loop readWord

    exit
main ENDP
END main

;Program 8 DWORD Array Access / TYPE
INCLUDE Irvine32.inc

.data
dArr DWORD 1000h,2000h,3000h,4000h
msg1 BYTE "2nd element:",0
msg2 BYTE "Last element:",0
msg3 BYTE "TYPE of array:",0

.code
main PROC

    mov edx, OFFSET msg1
    call WriteString
    mov esi, 1
    mov eax, dArr[esi*TYPE dArr]
    call WriteHex
    call Crlf

    mov edx, OFFSET msg2
    call WriteString
    mov esi, 3
    mov eax, dArr[esi*TYPE dArr]
    call WriteHex
    call Crlf

    mov edx, OFFSET msg3
    call WriteString
    mov eax, TYPE dArr
    call WriteDec
    call Crlf

    mov esi, 0
    mov ecx, 4
displayAll:
    mov eax, dArr[esi*TYPE dArr]
    call WriteHex
    call Crlf
    inc esi
    loop displayAll

    exit
main ENDP
END main