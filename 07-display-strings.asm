.model small

.stack 100h

.data      ; Start data segment
nme db 'Name : Syed Ammad Jaffri$'   
regno db 10,13,'Reg ID : XXXXXXX$'    
sems db 10,13, 'Semester/Section : 3-E$'      

.code 
mov ax,@data           ; Load data segment address
mov ds,ax              ; Initialize data segment

lea dx, nme            ; AX ki jagah DX use karein
mov ah,9               ; Select DOS display-string function
int 21h                ; Display name

lea dx, regno          ; AX ki jagah DX use karein
mov ah,9
int 21h    

lea dx, sems           ; AX ki jagah DX use karein
mov ah,9
int 21h

mov ah, 4ch            ; Program exit karne ke liye
int 21h