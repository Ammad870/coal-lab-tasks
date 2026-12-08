.model small
.stack 100h

.data                      ; Start data segment
string1 db 13,10,'Enter 1 for forward or 2 for reverse: $'
string2 db 13,10,'Enter y to continue or e to exit: $'

.code

start:
    mov ax, @data          ; Initialize data segment
    mov ds, ax

main:
    lea dx, string1        ; Display main menu prompt
    mov ah, 9
    int 21h

    call input             ; Read user choice

    cmp al, '1'            ; Check if user entered '1' for forward loop
    je forward

    cmp al, '2'            ; Check if user entered '2' for reverse loop
    je backward

    jmp main               ; Repeat menu if invalid input

ask_again:
    lea dx, string2        ; Ask user to continue ('y') or exit ('e')
    mov ah, 9
    int 21h

    call input             ; Read user choice

    cmp al, 'y'            ; Restart main menu if 'y'
    je main

    cmp al, 'e'            ; Exit program if 'e'
    je Exit

    jmp ask_again          ; Repeat prompt if invalid input

forward:
    mov dl, '!'            ; Start from ASCII '!' and set loop counter to 15
    mov cx, 15

loop_forward:
    call output            ; Print current character and increment ASCII value
    inc dl
    loop loop_forward

    call newline           ; Move to next line and ask to continue/exit
    jmp ask_again

backward:
    mov dl, '/'            ; Start from ASCII '/' and set loop counter to 10
    mov cx, 10

loop_backward:
    call output            ; Print current character and decrement ASCII value
    dec dl
    loop loop_backward

    call newline           ; Move to next line and ask to continue/exit
    jmp ask_again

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

Exit:
    mov ah, 4Ch            ; Exit program
    int 21h

end start