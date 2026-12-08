.model small
.stack 100h
.data                  ; Start data segment
multi db 10, 13 ,'Your multiplication is: $'
badMsg db 10, 13 ,'First digit must be 1 to 9$'
num1 db ?
num2 db ?
.code

mov ax, @data          ; Initialize data segment
mov ds, ax

mov ah, 1              ; Read first digit
int 21h
cmp al, '0'            ; 0 - 1 would give a wrong result
je bad
dec al                 ; Decrement first digit by 1
mov num1, al
sub num1, 30h          ; Convert ASCII to number

mov dl, 'x'            ; Display 'x'
mov ah, 2
int 21h

mov ah, 1              ; Read second digit
int 21h
inc al                 ; Increment second digit by 2
inc al
mov num2, al
sub num2, 30h          ; Convert ASCII to number

lea dx, multi          ; Display result message
mov ah, 9
int 21h

mov al, num1           ; Multiply num1 and num2
mul num2

aam                    ; Split result into tens (AH) and units (AL)
add ax, 3030h          ; Convert both digits to ASCII
mov bx, ax
mov dl, bh             ; Display tens digit
mov ah, 2
int 21h
mov dl, bl             ; Display units digit
int 21h
jmp done

bad:
lea dx, badMsg         ; Display error message
mov ah, 9
int 21h

done:
mov ah, 4ch            ; Exit program
int 21h
