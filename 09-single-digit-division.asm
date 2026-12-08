.model small
.stack 100h
.data                  ; Start data segment
divRes db 10,13, "Your division is : $"
zeroMsg db 10,13, "Cannot divide by zero$"
.code

mov ah, 1              ; Read first digit (dividend)
int 21h
mov bh, al

mov dl, 2fh            ; Display '/' (ASCII 2Fh)
mov ah, 2
int 21h

mov ah, 1              ; Read second digit (divisor)
int 21h
mov bl, al

mov ax, @data          ; Initialize data segment
mov ds, ax

cmp bl, '0'            ; Check for divide by zero
je zero

lea dx, divRes         ; Display division message
mov ah, 09h
int 21h

mov al, bh             ; Convert both ASCII digits to numbers
sub al, 30h
sub bl, 30h

mov ah, 00h            ; Clear AH before 8-bit division
div bl                 ; Divide AX by BL (quotient in AL, remainder in AH)

mov dl, al             ; Convert quotient to ASCII and display
add dl, 30h
mov ah, 2
int 21h
jmp done

zero:
lea dx, zeroMsg        ; Display error message
mov ah, 09h
int 21h

done:
mov ah, 4ch            ; Exit program
int 21h
