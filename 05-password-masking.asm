.model small
 
.stack 100h
 
.data
 
.code
 
mov ah, 7              ; Read 1st character without echo
int 21h
mov ah, 2              ; Display '*' (ASCII 42)
mov dl, 42
int 21h  

mov ah, 7              ; Read 2nd character without echo
int 21h
mov ah, 2              ; Display '*'
mov dl, 42
int 21h

mov ah, 7              ; Read 3rd character without echo
int 21h
mov ah, 2              ; Display '*'
mov dl, 42
int 21h

mov ah, 7              ; Read 4th character without echo
int 21h
mov ah, 2              ; Display '*'
mov dl, 42
int 21h  

mov ah, 4ch            ; Exit program
int 21h