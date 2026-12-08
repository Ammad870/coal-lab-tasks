.model small
.stack 100h

.data                  ; Start data segment
    first db  'Enter First number: $'
    second db 'Enter Second number: $'
    multi db 'Your Multiplication is: $'

.code
    mov ax, @data          ; Initialize data segment
    mov ds, ax

    lea dx, first          ; Display prompt for first number
    mov ah, 9
    int 21h

    call input             ; Read first digit and convert ASCII to number
    sub al, 30h
    mov bl, al
    
    call newline           ; Move cursor to next line
    lea dx, second         ; Display prompt for second number
    mov ah, 9
    int 21h

    call input             ; Read second digit and convert ASCII to number
    sub al, 30h

    mul bl                 ; Multiply AL by BL (2-digit result in AX)

    mov bl, 10             ; Divide product by 10 to separate tens and units
    div bl
    
    mov bl, al             ; Store tens digit (quotient) in BL
    mov bh, ah             ; Store units digit (remainder) in BH
    
    call newline           ; Move cursor to next line
    lea dx, multi          ; Display result message
    mov ah, 9
    int 21h
    
    mov dl, bl             ; Convert tens digit to ASCII and display
    add dl, 30h
    call output
    
    mov dl, bh             ; Convert units digit to ASCII and display
    add dl, 30h
    call output       
    
    mov ah, 4ch            ; Exit program
    int 21h
   
newline proc               ; Procedure to print Line Feed and Carriage Return
    mov dl, 10
    mov ah, 2
    int 21h
      
    mov dl, 13
    mov ah, 2
    int 21h
    ret
newline endp
                       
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