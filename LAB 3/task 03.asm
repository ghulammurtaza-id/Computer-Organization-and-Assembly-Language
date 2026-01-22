;Question no 1
INCLUDE Irvine32.inc

.data
signedVal SDWORD -100
unsignedVal DWORD 200
tempHolder DWORD ?
userData BYTE "Ghulam Murtaza, K240720!", 0

.code
run PROC

mov tempHolder, 0Ah
mov eax, signedVal
mov ebx, unsignedVal
mov ecx, tempHolder

call DumpRegs

mov edx, OFFSET userData
call WriteString

exit
run ENDP

END run

;Question no 2

INCLUDE Irvine32.inc

.data
displayText BYTE "Ghulam Murtaza, K240720", 0

.code
showMessage PROC

mov edx, OFFSET displayText
call WriteString

exit
showMessage ENDP

END showMessage

;Question no 3
INCLUDE Irvine32.inc

.data
valueA DWORD 500
valueB DWORD 200

.code
sumValues PROC

mov eax, valueA
mov ebx, valueB
add eax, ebx

call WriteInt

exit
sumValues ENDP

END sumValues

;Question no 4

INCLUDE Irvine32.inc

.code
compute PROC

mov regB, 90
add regB, 5Ah
add regB, 01011010b
add regB, 66

call DumpRegs

exit
compute ENDP

END compute

;Question no 5
INCLUDE Irvine32.inc

.code
hexCalc PROC

mov eax, 30000h
add eax, 60000h
sub eax, 10000h

call WriteHex

exit
hexCalc ENDP

END hexCalc



;Question no 6
INCLUDE Irvine32.inc

.data
marksArray BYTE 8 DUP(5)
tempWords BYTE 5 DUP(?)

.code
dataProc PROC

exit
dataProc ENDP

END dataProc


