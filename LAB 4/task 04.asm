;Program 1 Signed Multiplication
INCLUDE Irvine32.inc

.data
res SDWORD ?
X SDWORD 26
Y SDWORD 30
Z SDWORD 40

.code
mulProc PROC

    mov eax, X
    mov ebx, Y
    sub ebx, Z
    imul ebx
    call WriteInt

    exit
mulProc ENDP
END mulProc

;Program 2 Byte/Word/Dword Conversion
INCLUDE Irvine32.inc

.data
bVal BYTE 25
wVal WORD 1200h
dVal DWORD ?

.code
convProc PROC

    mov AL, bVal
    mov AX, wVal
    movzx eax, AX
    mov dVal, eax
    call WriteHex

    exit
convProc ENDP
END convProc

;Program 3 Symbolic Constants Addition
INCLUDE Irvine32.inc

COUNT = 5
LIMIT EQU 10

.data
total DWORD ?

.code
addProc PROC

    mov AX, COUNT
    add AX, LIMIT
    inc AX
    movzx eax, AX
    mov total, eax
    call WriteDec

    exit
addProc ENDP
END addProc

;Program 4 Signed/Unsigned Equation
INCLUDE Irvine32.inc

.data
a SBYTE -15
b BYTE 25
c WORD ?

.code
eqProc PROC

    movsx ax, a
    movzx bx, b
    add ax, bx
    sub ax, 5
    mov c, ax
    movsx eax, ax
    call WriteDec

    exit
eqProc ENDP
END eqProc

;Program 5 Hex Equation with Constants
INCLUDE Irvine32.inc

x = 12h
y = 14h
z = 5h
w = 10h

.data
hexRes DWORD ?

.code
hexProc PROC

    mov eax, x
    add eax, y
    mov ecx, z
    add ecx, w
    sub eax, ecx
    mov hexRes, eax
    call WriteHex

    exit
hexProc ENDP
END hexProc

;Program 6 Swap Two Words
INCLUDE Irvine32.inc

.data
A WORD 1234h
B WORD 5678h

.code
swapProc PROC

    mov AX, A
    mov BX, B
    xchg AX, BX
    mov A, AX
    mov B, BX
    movzx eax, A
    movzx ebx, B
    call DumpRegs

    exit
swapProc ENDP
END swapProc

;Program 7 Move Signed/Unsigned to Registers
INCLUDE Irvine32.inc

.data
sVal SBYTE -50
uVal BYTE 200

.code
regProc PROC

    movzx eax, uVal
    movsx ebx, sVal
    call DumpRegs

    exit
regProc ENDP
END regProc

;Program 8 Negation Equation
INCLUDE Irvine32.inc

.data
Vx DWORD 25
Vy DWORD 15
Vz DWORD 40
negRes SDWORD ?

.code
negProc PROC

    mov eax, Vx
    add eax, Vy
    sub eax, Vz
    neg eax
    mov negRes, eax
    call WriteHex

    exit
negProc ENDP
END negProc

;Program 9 Symbolic Constants Addition
INCLUDE Irvine32.inc

MAX = 100
MIN EQU 10

.data
valMax DWORD MAX
valMin DWORD MIN
sumRes DWORD ?

.code
sumProc PROC

    mov eax, valMax
    add eax, valMin
    mov sumRes, eax
    call WriteInt

    exit
sumProc ENDP
END sumProc