.model small
.stack 100h

.data                      ; Start data segment
msg db 'Enter your input: $'
vowelmsg db ' is a vowel$'
consonantmsg db ' is a consonant$'

.code
start:
    mov ax, @data          ; Initialize data segment
    mov ds, ax

main:
    call newline           ; Move to next line

    lea dx, msg            ; Display input prompt
    mov ah, 9
    int 21h

    call input             ; Read character and store in BL
    mov bl, al

    cmp al, 'a'            ; Check lowercase vowels (a, e, i, o, u)
    je Vowel
    cmp al, 'e'
    je Vowel
    cmp al, 'i'
    je Vowel
    cmp al, 'o'
    je Vowel
    cmp al, 'u'
    je Vowel

    cmp al, 'A'            ; Check uppercase vowels (A, E, I, O, U)
    je Vowel
    cmp al, 'E'
    je Vowel
    cmp al, 'I'
    je Vowel
    cmp al, 'O'
    je Vowel
    cmp al, 'U'
    je Vowel

    cmp al, 'A'            ; Uppercase consonants
    jb main
    cmp al, 'Z'
    jbe Consonant
    cmp al, 'a'            ; Lowercase consonants
    jb main
    cmp al, 'z'
    jbe Consonant
    jmp main
Vowel:
    mov dl, bl             ; Display character and vowel message
    call output

    lea dx, vowelmsg
    mov ah, 9
    int 21h

    jmp main               ; Repeat for next input

Consonant:
    mov dl, bl             ; Display character and consonant message
    call output

    lea dx, consonantmsg
    mov ah, 9
    int 21h

    jmp main               ; Repeat for next input

input proc                 ; Procedure to read single character from user
    mov ah, 1
    int 21h
    ret
input endp

output proc                ; Procedure to display single character in DL
    mov ah, 2
    int 21h
    ret
output endp

newline proc               ; Procedure to print Carriage Return and Line Feed
    mov dl, 13
    mov ah, 2
    int 21h

    mov dl, 10
    mov ah, 2
    int 21h
    ret
newline endp

end start