INCLUDE Irvine32.inc

.data
arr1 DWORD 2,4,6,8,10
arr2 DWORD 1,4,6,9,10
n = LENGTHOF arr1

cntMatch DWORD 0
msg1 BYTE "Array1: ",0
msg2 BYTE "Array2: ",0
msg3 BYTE "Matching elements: ",0
sp BYTE " ",0

.code
main PROC
    mov edx, OFFSET msg1
    call WriteString
    mov esi, OFFSET arr1
    mov ecx, n
    call DispArr
    call Crlf

    mov edx, OFFSET msg2
    call WriteString
    mov esi, OFFSET arr2
    mov ecx, n
    call DispArr
    call Crlf

    mov esi, OFFSET arr1
    mov edi, OFFSET arr2
    mov ecx, n
    xor ebx, ebx

cmpLoop:
    mov eax, [esi]
    mov edx, [edi]
    cmp eax, edx
    jne skip
    inc ebx
skip:
    add esi, TYPE arr1
    add edi, TYPE arr2
    loop cmpLoop

    mov cntMatch, ebx
    mov edx, OFFSET msg3
    call WriteString
    mov eax, cntMatch
    call WriteDec
    call Crlf

    exit
main ENDP

DispArr PROC
dispLoop:
    mov eax, [esi]
    call WriteDec
    mov edx, OFFSET sp
    call WriteString
    add esi, TYPE arr1
    loop dispLoop
    ret
DispArr ENDP

END main
