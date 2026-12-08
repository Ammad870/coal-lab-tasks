.model small
.stack 100h

.data                      ; Start data segment
msg db 'ASCII Values from A to Z:', '$'
equal db ' = $'

.code

start:
    mov ax, @data          ; Initialize data segment
    mov ds, ax

    lea dx, msg            ; Display header message
    mov ah, 9
    int 21h

    call newline           ; Move to next line

    mov bl, 65             ; Start with ASCII 65 ('A') and set counter to 26 letters
    mov cx, 26

again:
    mov dl, bl             ; Print current uppercase letter
    call output

    lea dx, equal          ; Print ' = ' separator
    mov ah, 9
    int 21h

    mov al, bl             ; Split 2-digit ASCII value into tens (AH) and units (AL)
    aam
    add ax, 3030h          ; Convert both digits to ASCII characters

    mov dl, ah             ; Save tens in DL and units in DH
    mov dh, al

    mov ah, 2              ; Print tens digit
    int 21h

    mov dl, dh             ; Print units digit
    mov ah, 2
    int 21h

    call newline           ; Move to next line

    inc bl                 ; Move to next character and repeat 26 times
    loop again

    mov ah, 4Ch            ; Exit program
    int 21h

input proc                 ; Procedure to read single character (optional/unused)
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