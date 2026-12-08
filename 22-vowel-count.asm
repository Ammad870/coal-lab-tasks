.model small
.stack 100h

.data                      ; Start data segment
string1 db 10,13,'Enter Your String : $'
vowelstring db 10,13,'Vowels : $'
consonantstring db 10,13,'Consonants : $'

stringarr db 100 dup('$')  ; Buffer array to store input string (max 100 chars)
v db 0                     ; Counter variable for vowels
c db 0                     ; Counter variable for consonants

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
mov al, [si]               ; Load current character and stop if '$' is reached
cmp al, '$'
je display

cmp al, 'A'                ; Convert uppercase to lowercase for checking
jb check_letter
cmp al, 'Z'
ja check_letter
add al, 20h
check_letter:
cmp al, 'a'                ; Skip spaces, digits and symbols
jb again2
cmp al, 'z'
ja again2
cmp al, 'a'                ; Check if character is a lowercase vowel (a, e, i, o, u)
je vowel
cmp al, 'e'
je vowel
cmp al, 'i'
je vowel
cmp al, 'o'
je vowel
cmp al, 'u'
je vowel

jmp consonant              ; Otherwise treat as consonant

vowel:
inc v                      ; Increment vowel counter
jmp again2

consonant:
inc c                      ; Increment consonant counter
jmp again2

again2:
inc si                     ; Move pointer to next character and repeat
jmp again

display:
lea dx, vowelstring        ; Display vowels count label and value
mov ah, 9
int 21h

mov al, v                      ; Load vowel count
aam                        ; Split into tens (AH) and units (AL)
add ax, 3030h              ; Convert both digits to ASCII
mov bx, ax
mov dl, bh                 ; Display tens digit
mov ah, 2
int 21h
mov dl, bl                 ; Display units digit
int 21h

lea dx, consonantstring    ; Display consonants count label and value
mov ah, 9
int 21h

mov al, c                      ; Load consonant count
aam                        ; Split into tens (AH) and units (AL)
add ax, 3030h              ; Convert both digits to ASCII
mov bx, ax
mov dl, bh                 ; Display tens digit
mov ah, 2
int 21h
mov dl, bl                 ; Display units digit
int 21h

mov ah, 4ch                ; Exit program
int 21h

MAIN ENDP
END MAIN