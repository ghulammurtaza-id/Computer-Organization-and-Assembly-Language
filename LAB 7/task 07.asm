;Program 1 Bitwise Operations on AL, BL, CL
INCLUDE Irvine32.inc

.data
msg1 BYTE "Original values:",0
msg2 BYTE "AND result:",0
msg3 BYTE "OR result:",0
msg4 BYTE "XOR result:",0
msgOn BYTE "Bit 0 ON",0
msgOff BYTE "Bit 0 OFF",0
msgAL BYTE "AL = ",0
msgBL BYTE "BL = ",0
msgCL BYTE "CL = ",0

.code
main PROC
    mov al, 0A3h
    mov bl, 5Ch
    mov cl, 9Fh

    call Crlf
    mov edx, OFFSET msg1
    call WriteString
    call Crlf

    movzx eax, al
    mov edx, OFFSET msgAL
    call WriteString
    call WriteBin
    call Crlf

    mov edx, OFFSET msgBL
    call WriteString
    movzx eax, bl
    call WriteBin
    call Crlf

    mov edx, OFFSET msgCL
    call WriteString
    movzx eax, cl
    call WriteBin
    call Crlf

    mov edx, OFFSET msgAL
    call WriteString
    call Crlf
    mov al, 0A3h
    call ProcessReg

    mov edx, OFFSET msgBL
    call WriteString
    call Crlf
    mov al, 5Ch
    call ProcessReg

    mov edx, OFFSET msgCL
    call WriteString
    call Crlf
    mov al, 9Fh
    call ProcessReg

    exit
main ENDP

ProcessReg PROC
    and al, 55h
    mov edx, OFFSET msg2
    call WriteString
    call Crlf
    movzx eax, al
    call WriteBin
    call Crlf

    or al, 55h
    mov edx, OFFSET msg3
    call WriteString
    call Crlf
    movzx eax, al
    call WriteBin
    call Crlf

    xor al, 0FFh
    mov edx, OFFSET msg4
    call WriteString
    call Crlf
    movzx eax, al
    call WriteBin
    call Crlf

    test al, 1
    jz BitOff

BitOn:
    mov edx, OFFSET msgOn
    call WriteString
    call Crlf
    ret

BitOff:
    mov edx, OFFSET msgOff
    call WriteString
    call Crlf
    ret
ProcessReg ENDP

END main

;Program 2 Largest Number (Signed and Unsigned)
INCLUDE Irvine32.inc

.data
n1 SDWORD ?
n2 SDWORD ?
n3 SDWORD ?
maxU SDWORD ?
maxS SDWORD ?

msg1 BYTE "Enter first number: ",0
msg2 BYTE "Enter second number: ",0
msg3 BYTE "Enter third number: ",0
msgU BYTE "Largest unsigned = ",0
msgS BYTE "Largest signed = ",0

.code
main PROC
    mov edx, OFFSET msg1
    call WriteString
    call ReadInt
    mov n1, eax

    mov edx, OFFSET msg2
    call WriteString
    call ReadInt
    mov n2, eax

    mov edx, OFFSET msg3
    call WriteString
    call ReadInt
    mov n3, eax

    mov eax, n1
    cmp eax, n2
    jae UC1
    mov eax, n2
UC1:
    cmp eax, n3
    jae UC2
    mov eax, n3
UC2:
    mov maxU, eax

    mov eax, n1
    cmp eax, n2
    jge SC1
    mov eax, n2
SC1:
    cmp eax, n3
    jge SC2
    mov eax, n3
SC2:
    mov maxS, eax

    mov edx, OFFSET msgU
    call WriteString
    mov eax, maxU
    call WriteInt
    call Crlf

    mov edx, OFFSET msgS
    call WriteString
    mov eax, maxS
    call WriteInt
    call Crlf

    exit
main ENDP
END main

;Program 3  Count Non-Zero Inputs (Max 5)
INCLUDE Irvine32.inc

.data
cnt DWORD 0
msgP BYTE "Enter number (0 to stop): ",0
msgR BYTE "Total valid numbers: ",0
msgM BYTE " (Max 5 numbers)",0

.code
main PROC
    mov ecx, 5
LoopInput:
    mov edx, OFFSET msgP
    call WriteString
    call ReadInt
    cmp eax, 0
    je EndLoop
    inc cnt
    loopnz LoopInput
EndLoop:
    call Crlf
    mov edx, OFFSET msgR
    call WriteString
    mov eax, cnt
    call WriteDec
    mov edx, OFFSET msgM
    call WriteString
    call Crlf

    exit
main ENDP
END main

;Program 4 Condition Check (a > b && a < 100)
INCLUDE Irvine32.inc

.data
a SDWORD ?
b SDWORD ?
msgP BYTE "Enter two numbers (a,b): ",0
msgT BYTE "Condition True",0
msgF BYTE "Condition False",0

.code
main PROC
    mov edx, OFFSET msgP
    call WriteString
    call ReadInt
    mov a, eax
    call ReadInt
    mov b, eax

    mov eax, a
    cmp eax, b
    jle FalseC
    cmp eax, 100
    jge FalseC

    mov edx, OFFSET msgT
    call WriteString
    call Crlf
    jmp EndP

FalseC:
    mov edx, OFFSET msgF
    call WriteString
    call Crlf

EndP:
    exit
main ENDP
END main

;Program 5 While Loop Simulation
INCLUDE Irvine32.inc

.data
msgS BYTE "Starting EAX = 10",0
msgL BYTE "After subtraction: EAX = ",0
msgF BYTE "Loop ended. Final EAX = ",0
msgC BYTE " (EAX >= 0)",0

.code
main PROC
    mov eax, 10
    mov edx, OFFSET msgS
    call WriteString
    call Crlf
    call Crlf

WhileLoop:
    sub eax, 3
    mov edx, OFFSET msgL
    call WriteString
    call WriteInt
    mov edx, OFFSET msgC
    call WriteString
    call Crlf

    cmp eax, 0
    jge WhileLoop

    call Crlf
    mov edx, OFFSET msgF
    call WriteString
    mov eax, eax
    call WriteInt
    call Crlf

    exit
main ENDP
END main