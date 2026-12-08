.model small
.stack 100h

.data                      ; Start data segment
msg db 'Enter a digit (0-9): $'
invalid db 'Invalid input! Try again.$'

zero db 'ZERO$'
one db 'ONE$'
two db 'TWO$'
three db 'THREE$'
four db 'FOUR$'
five db 'FIVE$'
six db 'SIX$'
seven db 'SEVEN$'
eight db 'EIGHT$'
nine db 'NINE$'

.code

start:
    mov ax, @data          ; Initialize data segment
    mov ds, ax

main:
    lea dx, msg            ; Display input prompt
    mov ah, 9
    int 21h

    call input             ; Read single character from user

    cmp al, '0'            ; Match entered digit ('0'-'9') and jump to corresponding label
    je pzero
    cmp al, '1'
    je pone
    cmp al, '2'
    je ptwo
    cmp al, '3'
    je pthree
    cmp al, '4'
    je pfour
    cmp al, '5'
    je pfive
    cmp al, '6'
    je psix
    cmp al, '7'
    je pseven
    cmp al, '8'
    je peight
    cmp al, '9'
    je pnine
    
    call newline           ; Handle invalid input and prompt again
    lea dx, invalid
    mov ah, 9
    int 21h
    call newline
    jmp main

pzero:                     ; Load address of matching word string into DX
    lea dx, zero
    jmp display

pone:
    lea dx, one
    jmp display

ptwo:
    lea dx, two
    jmp display

pthree:
    lea dx, three
    jmp display

pfour:
    lea dx, four
    jmp display

pfive:
    lea dx, five
    jmp display

psix:
    lea dx, six
    jmp display

pseven:
    lea dx, seven
    jmp display

peight:
    lea dx, eight
    jmp display

pnine:
    lea dx, nine
    jmp display

display:
    push dx                ; Save string address before newline modifies DX
    call newline
    pop dx                 ; Restore string address and print the word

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