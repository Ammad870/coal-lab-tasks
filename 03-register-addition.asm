.model small
.stack 100h
.data
.code

mov al, 5              ; Load 5 into AL and 6 into BL
mov bl, 6

add al, bl             ; Add BL to AL (5 + 6 = 11)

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
