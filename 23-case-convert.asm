.model small
.stack 100h

.data                      ; Start data segment
string1 db 10,13,'Enter Your String : $'
upperstring db 10,13,'Uppercase : $'
lowerstring db 10,13,'Lowercase : $'

stringarr db 100 dup('$')  ; Buffer array to store input string (max 100 chars)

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

upper:
mov al, [si]               ; Load current character and stop if '$' is reached
cmp al, '$'
je displayupper

cmp al, 'a'                ; Skip if character is not lowercase ('a'-'z')
jb next1
cmp al, 'z'
ja next1

sub al, 20h                ; Convert lowercase to uppercase (ASCII - 32)
mov [si], al

next1:
inc si                     ; Move pointer to next character
jmp upper

displayupper:
lea dx, upperstring        ; Display uppercase label and converted string
mov ah, 9
int 21h

lea dx, stringarr
mov ah, 9
int 21h

lea si, stringarr          ; Reset SI back to the start of the string

lower:
mov al, [si]               ; Load current character and stop if '$' is reached
cmp al, '$'
je displaylower

cmp al, 'A'                ; Skip if character is not uppercase ('A'-'Z')
jb next2
cmp al, 'Z'
ja next2

add al, 20h                ; Convert uppercase to lowercase (ASCII + 32)
mov [si], al

next2:
inc si                     ; Move pointer to next character
jmp lower

displaylower:
lea dx, lowerstring        ; Display lowercase label and converted string
mov ah, 9
int 21h

lea dx, stringarr
mov ah, 9
int 21h

mov ah, 4ch                ; Exit program
int 21h

MAIN ENDP
END MAIN