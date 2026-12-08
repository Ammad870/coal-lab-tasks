.model small
.stack 100h

.data                      ; Start data segment
    strarr db 21 dup ('$') ; Buffer array to store input string (max 20 chars + '$')
    str2 db 'enter your num: $'
    
.code
    mov ax, @data          ; Initialize data segment
    mov ds, ax
    
Start:
    call newline           ; Move to next line
    
    lea dx, str2           ; Display input prompt
    mov ah, 9
    int 21h
    
    lea si, strarr         ; Point SI to start of array and set max limit to 20
    mov cx, 20
    
input_loop:
    mov ah, 1              ; Read single character with echo
    int 21h
    
    cmp al, 13             ; Stop reading if user presses Enter (ASCII 13)
    je Exit
    mov [si], al           ; Store character in array and increment pointer
    inc si
    
    loop input_loop
    
Exit: 
    mov byte ptr [si], '$' ; Terminate current string with '$' so old data doesn't print
    call newline
    lea dx, strarr         ; Display stored string/number
    mov ah, 9
    int 21h
    
    jmp Start              ; Repeat for next input
    
newline proc               ; Procedure to print Line Feed and Carriage Return
    mov dl, 10
    mov ah, 2
    int 21h  
        
    mov dl, 13
    mov ah, 2
    int 21h
    ret
newline endp