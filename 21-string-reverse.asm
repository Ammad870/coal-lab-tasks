.model small
.stack 100h

.data                      ; Start data segment
string1 db 10,13,'Enter Your String : $'
lengthstring db 10,13,'String Length : $'
reversestring db 10,13,'Reversed String : $'

stringarr db 100 dup('$')  ; Buffer array to store input string (max 100 chars)
len db 0                   ; Variable to store string length

.code
MAIN PROC

mov ax, @data              ; Initialize data segment
mov ds, ax

lea dx, string1            ; Display input prompt
mov ah, 9
int 21h

lea si, stringarr          ; Point SI to start of string array

Input:
mov ah, 1                  ; Read single character with echo
int 21h

cmp al, 13                 ; Stop reading if user presses Enter (ASCII 13)
je check

mov [si], al               ; Store character in array and move pointer forward
inc si
jmp Input

check:
mov byte ptr [si], '$'     ; Terminate stored string with '$'
lea si, stringarr          ; Reset SI back to the start of the string

again:
mov al, [si]               ; Check each character until '$' is reached
cmp al, '$'
je reverse

inc len                    ; Increment length counter and pointer
inc si
jmp again

reverse:
lea dx, lengthstring       ; Display string length label
mov ah, 9
int 21h

mov al, len                    ; Load length (for 0-99)
aam                        ; Split into tens (AH) and units (AL)
add ax, 3030h              ; Convert both digits to ASCII
mov bx, ax
mov dl, bh                 ; Display tens digit
mov ah, 2
int 21h
mov dl, bl                 ; Display units digit
int 21h

lea dx, reversestring      ; Display reversed string label
mov ah, 9
int 21h

lea si, stringarr          ; Point SI to the last character of the string
mov cl, len
mov ch, 0
add si, cx
dec si

print:
cmp cl, 0                  ; Stop when all characters are printed
je exit

mov dl, [si]               ; Print current character from end to start
mov ah, 2
int 21h

dec si                     ; Move pointer backward and decrement counter
dec cl
jmp print

exit:
mov ah, 4ch                ; Exit program
int 21h

MAIN ENDP
END MAIN