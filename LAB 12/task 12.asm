;Program 1 Character Search in String
INCLUDE Irvine32.inc

.data
txtStr BYTE "FASTCODE",0
searchChar BYTE 'C'
foundFlag BYTE 0
msgFound BYTE "Char exists!",0
msgMissing BYTE "Char missing!",0

.code
main PROC
    mov foundFlag,0
    mov esi, OFFSET txtStr
    mov al, searchChar

nextCh:
    mov bl,[esi]
    cmp bl,0
    je endSearch
    cmp bl,al
    jne skipCh
    mov foundFlag,1
    jmp endSearch
skipCh:
    inc esi
    jmp nextCh

endSearch:
    cmp foundFlag,1
    jne notFound
    mov edx,OFFSET msgFound
    call WriteString
    call Crlf
    jmp done
notFound:
    mov edx,OFFSET msgMissing
    call WriteString
    call Crlf
done:
    exit
main ENDP

END main

;Program 2 Count Character Occurrences
INCLUDE Irvine32.inc

.data
inputStr BYTE "HELLOWORLD",0
targetChar BYTE 'L'
counter DWORD 0
msgA BYTE "Char '",0
msgB BYTE "' appears ",0
msgC BYTE " times.",0

.code
main PROC
    mov counter,0
    mov esi, OFFSET inputStr
    mov al, targetChar

countLoop:
    mov bl,[esi]
    cmp bl,0
    je endCount
    cmp bl,al
    jne nextChar
    inc counter
nextChar:
    inc esi
    jmp countLoop

endCount:
    mov edx,OFFSET msgA
    call WriteString
    mov al,targetChar
    call WriteChar
    mov edx,OFFSET msgB
    call WriteString
    mov eax,counter
    call WriteDec
    mov edx,OFFSET msgC
    call WriteString
    call Crlf
    exit
main ENDP

END main

;Program 3 Reverse String
INCLUDE Irvine32.inc

.data
revStr BYTE "CODEFAST",0
msgRev BYTE "Reverse: ",0

.code
main PROC
    mov esi,OFFSET revStr
    mov ecx,0
countLen:
    cmp BYTE PTR [esi],0
    je gotLen
    inc ecx
    inc esi
    jmp countLen
gotLen:
    mov esi,OFFSET revStr
    lea edi,[esi+ecx-1]
reverseLoop:
    cmp esi,edi
    jae showRev
    mov al,[esi]
    mov bl,[edi]
    mov [esi],bl
    mov [edi],al
    inc esi
    dec edi
    jmp reverseLoop
showRev:
    mov edx,OFFSET msgRev
    call WriteString
    mov edx,OFFSET revStr
    call WriteString
    call Crlf
    exit
main ENDP

END main

;Program 4 Multiply Array
INCLUDE Irvine32.inc

.data
numbers DWORD 3,6,9,12,15
factor DWORD 4
msg BYTE "Array multiplied: ",0

.code
main PROC
    mov esi,OFFSET numbers
    mov edi,esi
    mov ecx,LENGTHOF numbers
    cld

multLoop:
    lodsd
    mul factor
    stosd
    loop multLoop

    mov esi,OFFSET numbers
    mov ecx,LENGTHOF numbers
dispLoop:
    lodsd
    call WriteDec
    mov al,' '
    call WriteChar
    loop dispLoop
    call Crlf
    exit
main ENDP

END main

;Program 5 Character Frequency Count
INCLUDE Irvine32.inc

.data
sampleTxt BYTE "ABBACCDDEE",0
freqTbl DWORD 256 DUP(0)

.code
main PROC
    mov esi,OFFSET sampleTxt
    mov edi,OFFSET freqTbl

clrFreq:
    mov ecx,256
    xor eax,eax
    rep stosd

countFreq:
    lodsb
    cmp al,0
    je showFreq
    movzx ebx,al
    shl ebx,2
    inc DWORD PTR [edi+ebx]
    jmp countFreq

showFreq:
    mov esi,OFFSET freqTbl
    xor ecx,ecx
dispFreq:
    mov eax,[esi]
    cmp eax,0
    je skip
    mov al,cl
    call WriteChar
    mov al,':'
    call WriteChar
    mov eax,[esi]
    call WriteDec
    mov al,' '
    call WriteChar
skip:
    add esi,4
    inc cl
    cmp cl,256
    jb dispFreq
    call Crlf
    exit
main ENDP

END main