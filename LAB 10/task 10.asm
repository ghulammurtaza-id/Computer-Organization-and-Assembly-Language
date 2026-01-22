;Program 1 Multiply Three Numbers
INCLUDE Irvine32.inc

.data
numA DWORD 5
numB DWORD 7
numC DWORD 3

.code
main PROC
    push numC
    push numB
    push numA
    call MultiplyThree
    add esp, 12
    exit
main ENDP

MultiplyThree PROC
    push ebp
    mov ebp, esp

    mov eax, [ebp+8]
    mov ebx, [ebp+12]
    mul ebx
    mov ebx, [ebp+16]
    mul ebx

    call WriteDec
    pop ebp
    ret
MultiplyThree ENDP

END main

;Program 2 GCD with ESP display
INCLUDE Irvine32.inc

.data
numX DWORD ?
numY DWORD ?
msgInput1 BYTE "Enter first number: ",0
msgInput2 BYTE "Enter second number: ",0
msgGCD BYTE "GCD is: ",0
msgESP BYTE "ESP: ",0

.code
main PROC
    call InputNumbers
    exit
main ENDP

InputNumbers PROC
    mov edx, OFFSET msgESP
    call WriteString
    mov eax, esp
    call WriteHex
    call Crlf

    mov edx, OFFSET msgInput1
    call WriteString
    call ReadInt
    push eax

    mov edx, OFFSET msgInput2
    call WriteString
    call ReadInt
    push eax

    mov edx, OFFSET msgESP
    call WriteString
    mov eax, esp
    call WriteHex
    call Crlf

    call ComputeGCD
    ret
InputNumbers ENDP

ComputeGCD PROC
    push ebp
    mov ebp, esp

    mov eax, [ebp+12]
    mov ebx, [ebp+8]

    test eax, eax
    jns checkB
    neg eax
checkB:
    test ebx, ebx
    jns gcdLoop
    neg ebx

gcdLoop:
    cmp ebx,0
    je gcdDone
    xor edx, edx
    div ebx
    mov eax, ebx
    mov ebx, edx
    jmp gcdLoop

gcdDone:
    push eax
    call DisplayGCD
    pop eax

    pop ebp
    ret 8
ComputeGCD ENDP

DisplayGCD PROC
    push eax
    mov edx, OFFSET msgGCD
    call WriteString
    call WriteDec
    call Crlf
    pop eax
    ret
DisplayGCD ENDP

END main

;Program 3 Min and Max from Array
INCLUDE Irvine32.inc

.data
arrValues DWORD 45, 12, 67, 89, 34, 23, 90, 11, 56, 78
arrSize DWORD 10
msgMin BYTE "Minimum: ",0
msgMax BYTE "Maximum: ",0

.code
main PROC
    push OFFSET arrValues
    push arrSize
    call MinMax
    add esp, 8
    exit
main ENDP

MinMax PROC
    push ebp
    mov ebp, esp
    pushad

    mov esi, [ebp+12]
    mov ecx, [ebp+8]
    mov eax, [esi]
    mov ebx, [esi]
    add esi,4
    dec ecx

minMaxLoop:
    mov edx, [esi]
    cmp edx, eax
    jge checkMax
    mov eax, edx
    jmp next
checkMax:
    cmp edx, ebx
    jle next
    mov ebx, edx
next:
    add esi,4
    loop minMaxLoop

    mov edx, OFFSET msgMin
    call WriteString
    call WriteDec
    call Crlf

    mov eax, ebx
    mov edx, OFFSET msgMax
    call WriteString
    call WriteDec

    popad
    pop ebp
    ret
MinMax ENDP

END main

;Program 4 Square of Number using Local Variable
INCLUDE Irvine32.inc

.data
msgPrompt BYTE "Enter a number: ",0
msgResult BYTE "Square is: ",0

.code
main PROC
    call CalcSquare
    exit
main ENDP

CalcSquare PROC
    ENTER 4,0
    mov edx, OFFSET msgPrompt
    call WriteString
    call ReadInt

    mov [ebp-4], eax
    mul eax

    mov edx, OFFSET msgResult
    call WriteString
    call WriteDec
    call Crlf

    LEAVE
    ret
CalcSquare ENDP

END main

;Program 5  Factorial Using Recursion
INCLUDE Irvine32.inc

.data
msgPrompt BYTE "Enter number for factorial: ",0
msgResult BYTE "Factorial is: ",0

.code
main PROC
    mov edx, OFFSET msgPrompt
    call WriteString
    call ReadInt
    push eax
    call Factorial
    add esp,4
    mov edx, OFFSET msgResult
    call WriteString
    call WriteDec
    exit
main ENDP

Factorial PROC
    push ebp
    mov ebp, esp
    mov eax, [ebp+8]
    cmp eax,1
    jle base
    dec eax
    push eax
    call Factorial
    add esp,4
    mov ebx, [ebp+8]
    mul ebx
    jmp done
base:
    mov eax,1
done:
    pop ebp
    ret
Factorial ENDP

END main

;Program 6  Prime Checking and Largest Prime
INCLUDE Irvine32.inc

.data
nums DWORD 4 DUP(?)
isPrime BYTE 4 DUP(0)
msgInput BYTE "Enter number: ",0
msgPrime BYTE " is prime",0
msgNotPrime BYTE " is not prime",0
msgAllPrime BYTE "All prime, largest prime:",0
msgLargest BYTE "Largest prime: ",0

.code
main PROC
    mov ecx,4
    mov esi,OFFSET nums
inputLoop:
    mov edx, OFFSET msgInput
    call WriteString
    call ReadInt
    mov [esi], eax
    add esi,4
    loop inputLoop

    mov ecx,4
    mov esi,OFFSET nums
    mov edi,OFFSET isPrime
    mov ebx,0
checkLoop:
    push [esi]
    call PrimeCheck
    add esp,4
    mov [edi], al
    cmp al,1
    jne notPrime
    mov eax,[esi]
    call WriteDec
    mov edx, OFFSET msgPrime
    call WriteString
    call Crlf
    inc ebx
    jmp cont
notPrime:
    mov eax,[esi]
    call WriteDec
    mov edx, OFFSET msgNotPrime
    call WriteString
    call Crlf
cont:
    add esi,4
    inc edi
    loop checkLoop

    cmp ebx,4
    jne exitMsg
    mov edx, OFFSET msgAllPrime
    call WriteString
    call Crlf
    push OFFSET nums
    call LargestPrime
    add esp,4
exitMsg:
    INVOKE ExitProcess,0
main ENDP

PrimeCheck PROC
    push ebp
    mov ebp, esp
    mov eax,[ebp+8]
    cmp eax,2
    jl np
    je p
    test eax,1
    jz np
    mov ebx,3
    mov ecx,eax
primeLoop:
    mov eax,ecx
    xor edx,edx
    div ebx
    cmp edx,0
    je np
    mov eax,ebx
    mul ebx
    cmp eax,ecx
    jg p
    add ebx,2
    jmp primeLoop
p:
    mov al,1
    jmp done
np:
    mov al,0
done:
    pop ebp
    ret
PrimeCheck ENDP

LargestPrime PROC
    push ebp
    mov ebp, esp
    mov esi,[ebp+8]
    mov eax,[esi]
    mov ecx,3
lpLoop:
    add esi,4
    mov ebx,[esi]
    cmp ebx,eax
    jle cont
    mov eax,ebx
cont:
    loop lpLoop
    mov edx, OFFSET msgLargest
    call WriteString
    call WriteDec
    call Crlf
    pop ebp
    ret
LargestPrime ENDP

END main