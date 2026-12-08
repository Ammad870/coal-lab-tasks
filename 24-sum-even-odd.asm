.model small

.stack 100h

.data                      ; Start data segment
string1 DB 10,13, 'Enter first digit: $'
string2 DB 10,13, 'Enter second digit: $'
evenstring DB 10,13, 'Sum is even $'
oddstring DB 10,13, 'Sum is odd $'

.code
MOV AX, @data              ; Initialize data segment
MOV DS, AX

start:
LEA DX, string1            ; Display prompt for first digit
MOV AH, 9
INT 21h

MOV AH, 1                  ; Read first digit and convert ASCII to number
INT 21h
MOV BL, AL
SUB BL, 30h

LEA DX, string2            ; Display prompt for second digit
MOV AH, 9
INT 21h

MOV AH, 1                  ; Read second digit and convert ASCII to number
INT 21h
SUB AL, 30h

ADD AL, BL                 ; Add both digits
MOV AH, 0                  ; Clear AH before division

MOV BL, 10                 ; Divide sum by 10 to separate tens (AL) and units (AH)
DIV BL

MOV BL, AL                 ; Store tens digit in BL and units digit in BH/CH
MOV BH, AH
MOV CH, BH

AND BH, 1                  ; Check least significant bit (LSB) of units digit
CMP BH, 0                  ; If LSB is 0, sum is even
JE even

odd:
CALL newline
MOV DL, BL                 ; Display tens digit of sum
ADD DL, 30h
MOV AH, 2
INT 21h

MOV DL, CH                 ; Display units digit of sum
ADD DL, 30h
MOV AH, 2
INT 21h

LEA DX, oddstring          ; Display 'Sum is odd' message and repeat
MOV AH, 9
INT 21h
JMP start

even:
CALL newline
MOV DL, BL                 ; Display tens digit of sum
ADD DL, 30h
MOV AH, 2
INT 21h

MOV DL, CH                 ; Display units digit of sum
ADD DL, 30h
MOV AH, 2
INT 21h

LEA DX, evenstring         ; Display 'Sum is even' message and repeat
MOV AH, 9
INT 21h
JMP start

newline PROC               ; Procedure to print Line Feed and Carriage Return
 MOV DL, 10
 MOV AH, 2
 INT 21h
 
 MOV DL, 13
 MOV AH, 2
 INT 21h  
 RET
newline ENDP