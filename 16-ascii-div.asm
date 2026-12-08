.model small
.stack 100h

.data                      ; Start data segment
    msg db 'ASCII values from A to Z:', '$'
    equal db ' = $'

.code
main proc
    mov ax, @data          ; Initialize data segment
    mov ds, ax

    lea dx, msg            ; Display header message
    call output
    call newline

    mov bl, 65             ; Start with ASCII 65 ('A')

again:
    mov dl, bl             ; Print current uppercase letter
    mov ah, 02h
    int 21h

    lea dx, equal          ; Print ' = ' separator
    call output

    mov al, bl             ; Convert and print numeric ASCII value
    call display_num

    call newline           ; Move to next line

    inc bl                 ; Move to next character and repeat until 91 ('Z' is 90)
    cmp bl, 91
    jne again

    mov ah, 4ch            ; Exit program
    int 21h
main endp

input proc                 ; Procedure to read single character (optional/unused)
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

display_num proc           ; Procedure to convert 8-bit number in AL to decimal and print
    xor ah, ah             ; Clear AH and divide by 10 to extract units digit
    mov cl, 10
    div cl

    mov ch, ah             ; Save units digit in CH
    xor ah, ah             ; Divide remaining value by 10 to separate hundreds and tens
    div cl

    mov dh, ah             ; Save tens digit in DH
    mov dl, al             ; Move hundreds digit into DL

    cmp dl, 0              ; Skip printing hundreds digit if it is 0
    je tens_done

    add dl, 30h            ; Convert hundreds digit to ASCII and print
    mov ah, 02h
    int 21h

tens_done:
    mov dl, dh             ; Convert tens digit to ASCII and print
    add dl, 30h
    mov ah, 02h
    int 21h

    mov dl, ch             ; Convert units digit to ASCII and print
    add dl, 30h
    mov ah, 02h
    int 21h

    ret
display_num endp

end main