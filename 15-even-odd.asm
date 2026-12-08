.model small
.stack 100h

.data                      ; Start data segment
    msg db 'Enter a Number: $'
    evenmsg db 'Even Number$'
    oddmsg db 'Odd Number$'

.code
    mov ax, @data          ; Initialize data segment
    mov ds, ax

    lea dx, msg            ; Display input prompt
    call output

    call input             ; Read single digit and convert ASCII to number
    sub al, 30h
    mov bl, al

    call newline           ; Move cursor to next line

    test bl, 01h           ; Check least significant bit (LSB) to test even/odd
    jz even                ; If zero flag is set (LSB = 0), jump to even

    lea dx, oddmsg         ; Display 'Odd Number' message
    call output
    jmp exit

even:
    lea dx, evenmsg        ; Display 'Even Number' message
    call output

exit:
    mov ah, 4ch            ; Exit program
    int 21h

input proc                 ; Procedure to read single character from user
    mov ah, 01h
    int 21h
    ret
input endp

output proc                ; Procedure to display string addressed by DX
    mov ah, 09h
    int 21h
    ret
output endp

newline proc               ; Procedure to print Carriage Return and Line Feed
    mov ah, 02h
    mov dl, 0dh
    int 21h

    mov dl, 0ah
    int 21h
    ret
newline endp