;Program 1 String Scan
INCLUDE Irvine32.inc

.data
MyString BYTE 'G7k*9^Q@Z1!',0
SearchMsg BYTE "Found at index (0-based): ",0
NoMatchMsg BYTE "Character not found!",0

.code
main PROC
    mov esi, OFFSET MyString
    mov al, '^'
    mov ecx, LENGTHOF MyString
    cld
    repne scasb
    jnz NotFoundLabel

    dec esi
    mov eax, esi
    sub eax, OFFSET MyString
    mov edx, OFFSET SearchMsg
    call WriteString
    call WriteDec
    call Crlf
    jmp DoneLabel

NotFoundLabel:
    mov edx, OFFSET NoMatchMsg
    call WriteString
    call Crlf

DoneLabel:
    exit
main ENDP

END main

;Program 2 String Compare
INCLUDE Irvine32.inc

.data
StringA BYTE "FAST123",0
StringB BYTE "FAST123",0
StringC BYTE "FAST321",0
StringD BYTE "FAST",0
EqualMsg BYTE "Strings match",0
MismatchMsg BYTE "Strings differ",0

.code
main PROC
    mov esi, OFFSET StringA
    mov edi, OFFSET StringB
    call CompareStrings
    call ShowResult

    mov esi, OFFSET StringA
    mov edi, OFFSET StringC
    call CompareStrings
    call ShowResult

    mov esi, OFFSET StringA
    mov edi, OFFSET StringD
    call CompareStrings
    call ShowResult

    exit
main ENDP

CompareStrings PROC
    cld
NextChar:
    lodsb
    mov bl, al
    mov al, [edi]
    cmp al, bl
    jne NotEqual
    cmp bl, 0
    jne NextChar
    mov al, 1
    ret
NotEqual:
    mov al, 0
    ret
CompareStrings ENDP

ShowResult PROC
    cmp al, 1
    je EqualLabel
    mov edx, OFFSET MismatchMsg
    call WriteString
    call Crlf
    ret
EqualLabel:
    mov edx, OFFSET EqualMsg
    call WriteString
    call Crlf
    ret
ShowResult ENDP

END main

;Program 3 String Reverse
INCLUDE Irvine32.inc

.data
Original BYTE "Assembly",0
Reverse BYTE SIZEOF Original DUP(?)

.code
main PROC
    mov esi, OFFSET Original
    mov edi, OFFSET Reverse
    call ReverseString

    mov edx, OFFSET Original
    call WriteString
    call Crlf
    mov edx, OFFSET Reverse
    call WriteString
    call Crlf

    exit
main ENDP

ReverseString PROC
    push esi
    mov ecx, 0
CountLength:
    cmp BYTE PTR [esi],0
    je LenDone
    inc esi
    inc ecx
    jmp CountLength
LenDone:
    pop esi
    add edi, ecx
    mov BYTE PTR [edi],0
    dec edi
reverseLoop:
    lodsb
    mov [edi], al
    dec edi
    loop reverseLoop
    ret
ReverseString ENDP

END main

;Program 4 Multiply Array
INCLUDE Irvine32.inc

.data
Nums DWORD 2,4,6,8,10,12,14,16,18,20
Factor DWORD 5

.code
main PROC
    mov esi, OFFSET Nums
    mov edi, esi
    mov ecx, LENGTHOF Nums
    cld

MultiplyLoop:
    lodsd
    mul Factor
    stosd
    loop MultiplyLoop

    mov esi, OFFSET Nums
    mov ecx, LENGTHOF Nums
DisplayLoop:
    lodsd
    call WriteDec
    mov al,' '
    call WriteChar
    loop DisplayLoop
    call Crlf

    exit
main ENDP

END main

;Program 5 Frequency Count
INCLUDE Irvine32.inc

.data
TextData BYTE "ABACADABEA",0
FreqTable DWORD 256 DUP(0)

.code
main PROC
    mov esi, OFFSET TextData
    mov edi, OFFSET FreqTable
    call BuildFreq
    call ShowFreq
    exit
main ENDP

BuildFreq PROC
    mov ecx,256
    xor eax,eax
    rep stosd
    mov esi, OFFSET TextData
CountLoop:
    lodsb
    cmp al,0
    je DoneCount
    movzx ebx, al
    shl ebx,2
    inc DWORD PTR [edi+ebx]
    jmp CountLoop
DoneCount:
    ret
BuildFreq ENDP

ShowFreq PROC
    mov esi, OFFSET FreqTable
    xor ecx, ecx
DisplayLoop:
    mov eax, [esi]
    cmp eax, 0
    je SkipDisplay
    mov al, cl
    call WriteChar
    mov al, ':'
    call WriteChar
    mov eax, [esi]
    call WriteDec
    mov al,' '
    call WriteChar
SkipDisplay:
    add esi,4
    inc cl
    cmp cl,256
    jb DisplayLoop
    call Crlf
    ret
ShowFreq ENDP

END main