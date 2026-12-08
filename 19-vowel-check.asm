.model small
.stack 100h

.data                      ; Start data segment
msg db 'Enter a character: $'
vowel db 'It is a Vowel$'
consonant db 'It is a Consonant$'

.code

start:
    mov ax, @data          ; Initialize data segment
    mov ds, ax

    lea dx, msg            ; Display input prompt
    mov ah, 9
    int 21h

    call input             ; Read single character from user

    cmp al, 'A'            ; Check uppercase vowels (A, E, I, O, U)
    je is_vowel
    cmp al, 'E'
    je is_vowel
    cmp al, 'I'
    je is_vowel
    cmp al, 'O'
    je is_vowel
    cmp al, 'U'
    je is_vowel

    cmp al, 'a'            ; Check lowercase vowels (a, e, i, o, u)
    je is_vowel
    cmp al, 'e'
    je is_vowel
    cmp al, 'i'
    je is_vowel
    cmp al, 'o'
    je is_vowel
    cmp al, 'u'
    je is_vowel

    cmp al, 'A'            ; Check if character is an uppercase consonant ('A'-'Z')
    jb Exit
    cmp al, 'Z'
    jbe is_consonant

    cmp al, 'a'            ; Check if character is a lowercase consonant ('a'-'z')
    jb Exit
    cmp al, 'z'
    jbe is_consonant

    jmp Exit               ; Exit if character is not an alphabet

is_vowel:
    lea dx, vowel          ; Load vowel message address into DX
    jmp display

is_consonant:
    lea dx, consonant      ; Load consonant message address into DX

display:
    push dx                ; Save message address before newline modifies DX
    call newline
    pop dx                 ; Restore message address and print result
    mov ah, 9
    int 21h
    jmp Exit

input proc                 ; Procedure to read single character from user
    mov ah, 1
    int 21h
    ret
input endp

output proc                ; Procedure to display single character (optional/unused)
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

Exit:
    mov ah, 4Ch            ; Exit program
    int 21h

end start