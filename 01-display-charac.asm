.model small
 
.stack 100h
 
.data
 
.code
 
mov dl, 42             ; Display '*' (ASCII 42)
mov ah, 2
int 21h  

mov dl, 36             ; Display '$' (ASCII 36)
int 21h

mov ah, 4ch            ; Exit program
int 21h