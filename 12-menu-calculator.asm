.model small
.stack 100h

.data                      ; Start data segment
msg db 13,10,'Enter 1 for addition or 2 for multiplication or 3 to exit: $'
string1 db 13,10,'Enter first number: $'
string2 db 13,10,'Enter second number: $'
result db 13,10,'The result is: $'

.code
start:
    mov ax, @data          ; Initialize data segment
    mov ds, ax

main:
    lea dx, msg            ; Display main menu prompt
    mov ah, 9
    int 21h

    mov ah, 1              ; Read user choice
    int 21h

    cmp al, '1'            ; Jump to Addition if user entered '1'
    je Addition
                                                              
    cmp al, '2'            ; Jump to Multiplication if user entered '2'
    je Multiplication

    cmp al, '3'            ; Jump to Exit if user entered '3'
    je Exit

    jmp main               ; Repeat menu if invalid input

Addition:
    lea dx, string1        ; Prompt and read first number
    mov ah, 9
    int 21h

    call input
    mov bl, al

    lea dx, string2        ; Prompt and read second number
    mov ah, 9
    int 21h

    call input
    add al, bl             ; Add both numbers
    aam                    ; Adjust result into two unpacked BCD digits (AH = tens, AL = units)

    mov bh, ah             ; Store tens in BH and units in BL
    mov bl, al

    lea dx, result         ; Display result message and two-digit answer
    mov ah, 9
    int 21h

    call output
    call newline

    jmp main               ; Return to main menu

Multiplication:
    lea dx, string1        ; Prompt and read first number
    mov ah, 9
    int 21h

    call input
    mov bl, al

    lea dx, string2        ; Prompt and read second number
    mov ah, 9
    int 21h

    call input
    mul bl                 ; Multiply AL by BL
    aam                    ; Adjust result into two unpacked BCD digits (AH = tens, AL = units)

    mov bh, ah             ; Store tens in BH and units in BL
    mov bl, al

    lea dx, result         ; Display result message and two-digit answer
    mov ah, 9
    int 21h

    call output
    call newline

    jmp main               ; Return to main menu

input proc                 ; Procedure to read digit and convert ASCII to number
    mov ah, 1
    int 21h
    sub al, 30h
    ret
input endp

output proc                ; Procedure to display two-digit result (BH and BL)
    mov dl, bh
    add dl, 30h
    mov ah, 2
    int 21h

    mov dl, bl
    add dl, 30h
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