.model small
.stack 100h
.data
.code

mov ah, 1              ; Read first digit
int 21h
mov bl, al

mov dl, '+'            ; Display '+'
mov ah, 2
int 21h

mov ah, 1              ; Read second digit
int 21h
mov cl, al

mov dl, '='            ; Display '='
mov ah, 2
int 21h

mov dl, 10             ; New line (Line Feed)
mov ah, 2
int 21h

mov dl, 13             ; Carriage Return
mov ah, 2
int 21h

add bl, cl             ; Add both digits
sub bl, 60h            ; Convert ASCII sum to number
mov al, bl

aam                    ; Split result into tens (AH) and units (AL)
add ax, 3030h          ; Convert both digits to ASCII
mov bx, ax
mov dl, bh             ; Display tens digit
mov ah, 2
int 21h
mov dl, bl             ; Display units digit
int 21h

mov ah, 4ch            ; Exit program
int 21h
