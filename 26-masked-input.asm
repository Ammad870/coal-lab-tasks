.model small

.stack 100h

.data                      ; Start data segment
stringarr db 21 dup ('$')  ; Buffer array to store user name (max 20 chars)
stringarr1 db 21 dup ('$') ; Buffer array to store registration number (max 20 chars)
string1 db 'Enter your name: $'
string2 db 'Enter your reg no: $'

.code
mov ax, @data              ; Initialize data segment
mov ds, ax

start:
call newline               ; Move to next line

lea dx, string1            ; Display prompt for name
mov ah, 9
int 21h

lea si, stringarr          ; Point SI to name array and set max limit to 20
mov cx, 20

input_loop:
mov ah, 7                  ; Read character without displaying (no echo)
int 21h

cmp al, 13                 ; Stop input if user presses Enter (ASCII 13)
je input2
mov [si], al               ; Store character in array and increment pointer
inc si

mov dl, '*'                ; Display '*' mask for each typed character
mov ah, 2
int 21h
loop input_loop

input2:
mov al, '$'                ; Terminate name string with '$'
mov [si], al        
call newline

lea dx, string2            ; Display prompt for registration number
mov ah, 9
int 21h

lea si, stringarr1         ; Point SI to reg no array and set max limit to 20
mov cx, 20

input_loop2:
mov ah, 7                  ; Read character without displaying (no echo)
int 21h

cmp al, 13                 ; Stop input if user presses Enter (ASCII 13)
je exit
mov [si], al               ; Store character in array and increment pointer
inc si

mov dl, '*'                ; Display '*' mask for each typed character
mov ah, 2
int 21h
loop input_loop2

exit:
mov al, '$'                ; Terminate reg no string with '$'
mov [si], al        
call newline
lea dx, stringarr          ; Display stored name
mov ah, 9
int 21h

call newline
lea dx, stringarr1         ; Display stored registration number
mov ah, 9
int 21h

jmp start                  ; Repeat the whole process

newline proc               ; Procedure to print Line Feed and Carriage Return
mov dl, 10
mov ah, 2
int 21h

mov dl, 13
mov ah, 2
int 21h
ret
newline endp