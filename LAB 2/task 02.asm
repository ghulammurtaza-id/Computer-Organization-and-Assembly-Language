;ALL Questions 
;Question no 1


;part1
INCLUDE Irvine32.inc

.data
totalResult DD ?
val1 DWORD 25
val2 DWORD 47
val3 DWORD 88
val4 DWORD 64
val5 DWORD 120h
val6 DWORD 27o
subValue DWORD 0Ah
userInfo BYTE "Ghulam Murtaza, K240720!", 0

.code
run PROC

mov eax, val1
add eax, val2
add eax, val3
add eax, val4
add eax, val5
add eax, val6
sub eax, subValue
mov totalResult, eax
call WriteInt

mov edx, OFFSET userInfo
call WriteString

exit
run ENDP

END run

;part 2

INCLUDE Irvine32.inc

.data
resultValue DD ?
numA DWORD 95
numB DWORD 31
numC DWORD 240
numD DWORD 125
userInfo BYTE "Ghulam Murtaza", 0

.code
run PROC

mov eax, numA
sub eax, numB
add eax, numC
sub eax, numD
mov resultValue, eax
call WriteInt

mov edx, OFFSET userInfo
call WriteString

exit
run ENDP

END run

;part 3
INCLUDE Irvine32.inc

.data
totalSum DD ?
val1 DWORD 101110b
val2 DWORD 50Ah
val3 DWORD 67
val4 DWORD 1010001b
val5 DWORD 0Fh
userInfo BYTE "Ghulam Murtaza", 0

.code
run PROC

mov eax, val1
add eax, val2
add eax, val3
add eax, val4
add eax, val5
mov totalSum, eax
call WriteInt

mov edx, OFFSET userInfo
call WriteString

exit
run ENDP

END run


;part 4
INCLUDE Irvine32.inc

.data
resultSum DD ?
numA DWORD 11010110b
numB DWORD 9C4h
numC DWORD 220
numD DWORD 18
numE DWORD 1011110b
numF DWORD 0Dh
numG DWORD 12
userInfo BYTE "Ghulam Murtaza, K240720!", 0

.code
run PROC

mov eax, numA
sub eax, numB
add eax, numC
add eax, numD
add eax, numE
sub eax, numF
add eax, numG
mov resultSum, eax
call WriteInt

mov edx, OFFSET userInfo
call WriteString

exit
run ENDP

END run


;part 5

INCLUDE Irvine32.inc

.data
finalResult DD ?
value1 DWORD 111b
value2 DWORD 12
value3 DWORD 1F3h
value4 DWORD 745o
userInfo BYTE "Ghulam Murtaza!", 0

.code
run PROC

mov eax, value1
sub eax, value2
add eax, value3
sub eax, value4
mov finalResult, eax
call WriteInt

mov edx, OFFSET userInfo
call WriteString

exit
run ENDP

END run



;Question no 2

;part1

INCLUDE Irvine32.inc

.data
resultValue DD ?
regA DWORD 0Ah
num1 DWORD 3
regB DWORD 12o
regC DWORD 110b
num2 DWORD 12h
num3 DWORD 45o
num4 DWORD 89
userInfo BYTE "Ghulam Murtaza, K240720!", 0

.code
run PROC

mov eax, regA
mov ebx, regB
mov ecx, regC

mov edx, eax
add edx, num1
add edx, ebx
sub edx, ecx
add edx, num2
sub edx, num3
add edx, num4

mov eax, edx
mov resultValue, eax
call WriteInt

mov edx, OFFSET userInfo
call WriteString

exit
run ENDP

END run

;part 2

INCLUDE Irvine32.inc

.data
finalResult DD ?
valA DWORD 4C2h
regB DWORD 20
valB DWORD 72o
valC DWORD 55
valD DWORD 11101011b
valE DWORD 180
userInfo BYTE "Ghulam Murtaza, K240720!", 0

.code
run PROC

mov ebx, regB
mov eax, valA
sub eax, ebx
add eax, valB
add eax, valC
sub eax, valD
add eax, valE

mov finalResult, eax
call WriteInt

mov edx, OFFSET userInfo
call WriteString

exit
run ENDP

END run

;part 3
INCLUDE Irvine32.inc

.data
finalOutput DD ?
startVal DWORD 6F1h
initReg DWORD 1010b
addVal1 DWORD 92
addVal2 DWORD 47o
subVal DWORD 11011001b
addVal3 DWORD 6Ch
userData BYTE "Ghulam Murtaza, K240720!", 0

.code
calculate PROC

mov eax, initReg
mov ebx, startVal
sub ebx, eax
add ebx, addVal1
add ebx, addVal2
sub ebx, subVal
add ebx, addVal3

mov eax, ebx
call WriteInt

mov edx, OFFSET userData
call WriteString

exit
calculate ENDP

END calculate

;part 4
INCLUDE Irvine32.inc

.data
finalResult DD ?
baseVal DWORD 101011010110b
addHex DWORD 3Ah
subOct DWORD 64o
regBVal DWORD 27o
regDVal DWORD 0110b
addConst DWORD 5
userData BYTE "Ghulam Murtaza, K240720!", 0

.code
calculate PROC

mov ebx, regBVal
mov edx, regDVal

mov ecx, baseVal
add ecx, addHex
sub ecx, subOct
add ecx, ebx
sub ecx, edx
add ecx, addConst

mov eax, ecx
call WriteInt

mov edx, OFFSET userData
call WriteString

exit
calculate ENDP

END calculate
