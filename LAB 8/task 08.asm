;Program 1 Count Positive, Negative, Zero
INCLUDE Irvine32.inc

.data
msgP BYTE "Enter number ",0
msgC BYTE ": ",0
msgPos BYTE "Positive numbers: ",0
msgNeg BYTE "Negative numbers: ",0
msgZ BYTE "Zeros: ",0
nl BYTE 0Dh,0Ah,0

posCnt DWORD 0
negCnt DWORD 0
zeroCnt DWORD 0
curNum DWORD 1

.code
main PROC
    mov ecx,5
inputLoop:
    mov edx,OFFSET msgP
    call WriteString
    mov eax,curNum
    call WriteDec
    mov edx,OFFSET msgC
    call WriteString
    call ReadInt
    cmp eax,0
    jg isPos
    jl isNeg
    inc zeroCnt
    jmp next
isPos:
    inc posCnt
    jmp next
isNeg:
    inc negCnt
next:
    inc curNum
    loop inputLoop

    mov edx,OFFSET msgPos
    call WriteString
    mov eax,posCnt
    call WriteDec
    call Crlf

    mov edx,OFFSET msgNeg
    call WriteString
    mov eax,negCnt
    call WriteDec
    call Crlf

    mov edx,OFFSET msgZ
    call WriteString
    mov eax,zeroCnt
    call WriteDec
    call Crlf

    exit
main ENDP
END main

;Program 2 Stack Push/Pop Numbers
INCLUDE Irvine32.inc

.data
msgP BYTE "Enter number ",0
msgC BYTE ": ",0
msgPush BYTE " [Pushed]",0
msgPop BYTE " [Popped]",0
msgRev BYTE "Reversed order: ",0
nl BYTE 0Dh,0Ah,0
cur DWORD 1

.code
main PROC
    mov ecx,5
pushLoop:
    mov edx,OFFSET msgP
    call WriteString
    mov eax,cur
    call WriteDec
    mov edx,OFFSET msgC
    call WriteString
    call ReadInt
    push eax
    mov edx,OFFSET msgPush
    call WriteString
    call Crlf
    inc cur
    loop pushLoop

    call Crlf
    mov edx,OFFSET msgRev
    call WriteString
    call Crlf

    mov ecx,5
popLoop:
    pop eax
    call WriteInt
    mov edx,OFFSET msgPop
    call WriteString
    call Crlf
    loop popLoop

    exit
main ENDP
END main

;Program 3 Find Largest and Smallest Using Stack
INCLUDE Irvine32.inc

.data
msgIn BYTE "Enter number: ",0
msgMax BYTE "Largest: ",0
msgMin BYTE "Smallest: ",0

.code
main PROC
    mov edx,OFFSET msgIn
    call WriteString
    mov ecx,5
readLoop:
    call ReadInt
    push eax
    loop readLoop

    pop eax
    mov ebx,eax
    mov esi,eax

    mov ecx,4
chkLoop:
    pop eax
    cmp eax,ebx
    jle chkMin
    mov ebx,eax
    jmp nxt
chkMin:
    cmp eax,esi
    jge nxt
    mov esi,eax
nxt:
    loop chkLoop

    mov edx,OFFSET msgMax
    call WriteString
    mov eax,ebx
    call WriteInt
    call Crlf

    mov edx,OFFSET msgMin
    call WriteString
    mov eax,esi
    call WriteInt
    call Crlf

    exit
main ENDP
END main

;Program 4 Count Vowels and Consonants
INCLUDE Irvine32.inc

.data
msgIn BYTE "Enter word: ",0
msgV BYTE "Vowels: ",0
msgC BYTE "Consonants: ",0
nl BYTE 0Dh,0Ah,0
buf BYTE 50 DUP(0)
vCnt DWORD 0
cCnt DWORD 0

.code
main PROC
    mov edx,OFFSET msgIn
    call WriteString
    mov edx,OFFSET buf
    mov ecx,SIZEOF buf
    call ReadString

    mov esi,edx
    mov ecx,eax
pushLoop:
    movzx ebx,BYTE PTR [esi]
    push ebx
    inc esi
    loop pushLoop

    mov ecx,eax
popLoop:
    pop ebx
    cmp bl,'a'
    jl conv
    sub bl,32
conv:
    cmp bl,'A'
    jl skip
    cmp bl,'Z'
    jg skip
    cmp bl,'A'
    je vowel
    cmp bl,'E'
    je vowel
    cmp bl,'I'
    je vowel
    cmp bl,'O'
    je vowel
    cmp bl,'U'
    je vowel
    inc cCnt
    jmp skip
vowel:
    inc vCnt
skip:
    loop popLoop

    mov edx,OFFSET msgV
    call WriteString
    mov eax,vCnt
    call WriteDec
    call Crlf
    mov edx,OFFSET msgC
    call WriteString
    mov eax,cCnt
    call WriteDec
    call Crlf

    exit
main ENDP
END main

;Program 5 Factorial Using Stack Recursion
INCLUDE Irvine32.inc

.data
msgIn BYTE "Enter number: ",0
msgRes BYTE "Factorial: ",0

.code
main PROC
    mov edx,OFFSET msgIn
    call WriteString
    call ReadInt
    cmp eax,0
    jl done
    je zero_case
    push eax
    call fact
    add esp,4
    jmp display
zero_case:
    mov eax,1
display:
    mov edx,OFFSET msgRes
    call WriteString
    call WriteDec
done:
    exit
main ENDP

fact PROC
    push ebp
    mov ebp,esp
    mov eax,[ebp+8]
    cmp eax,1
    jle base
    dec eax
    push eax
    call fact
    add esp,4
    mov ebx,[ebp+8]
    mul ebx
    jmp donef
base:
    mov eax,1
donef:
    pop ebp
    ret
fact ENDP
END main