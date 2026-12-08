.MODEL SMALL
.STACK 100H

.DATA                      ; Start data segment
    MSG DB 'Sum of first 10 natural numbers = $'

.CODE
MAIN PROC
    MOV AX, @DATA          ; Initialize data segment
    MOV DS, AX

    LEA DX, MSG            ; Display result message
    MOV AH, 09H
    INT 21H

    MOV CX, 10             ; Set loop counter to 10, start number at 1, and sum at 0
    MOV BX, 1
    MOV AX, 0

SUM_LOOP:
    ADD AX, BX             ; Add current number (BX) to sum (AX) and increment BX
    INC BX
    LOOP SUM_LOOP          ; Repeat 10 times

    MOV BL, 10             ; Divide sum (55) by 10 to separate tens and ones digits
    DIV BL
    MOV BH, AH             ; Save ones digit (remainder) in BH

    ADD AL, 30H            ; Convert tens digit (quotient) to ASCII and display
    MOV DL, AL
    MOV AH, 02H
    INT 21H

    MOV DL, BH             ; Convert ones digit to ASCII and display
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    MOV AH, 4CH            ; Exit program
    INT 21H
MAIN ENDP
END MAIN