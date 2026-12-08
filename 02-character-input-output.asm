.model small
 
.stack 100h
 
.data
 
.code
 
mov ah, 1              ; Read single character from user
int 21h 

mov dl, al             ; Display the entered character
mov ah, 2
int 21h

mov ah, 4ch            ; Exit program
int 21h