.model small
.stack 100h
.data                  ; Start data segment
mulRes db 10,13, "Your multiplication is : $"
.code

mov ah, 1              ; Read first digit from user
int 21h
mov bh, al

mov dl, 78h            ; Display 'x' (ASCII 78h)
mov ah, 2
int 21h

mov ah, 1              ; Read second digit from user
int 21h
mov bl, al

mov ax, @data          ; Initialize data segment
mov ds, ax

lea dx, mulRes         ; Display multiplication message
mov ah, 09h
int 21h

mov al, bh             ; Convert both ASCII digits to numbers
sub al, 30h
sub bl, 30h

mul bl                 ; Multiply AL by BL (result in AL)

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
