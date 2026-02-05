; Last four digits = 2044
;we will generate each digit separately using logical instructions
;and stored in different registers in hexadecimal form

ORG 0000H

;2 using ANL of 11 and 10
; 11 AND 10 = 10 (binary) = 02H
MOV A, #03H
ANL A, #02H
MOV R0, A        ; R0 = 02H

;0 using ANL of 11 and 00
; 11 AND 00 = 00 = 00H
MOV A, #03H
ANL A, #00H
MOV R1, A        ; R1 = 00H

;4 using ORL of 000 and 100
; 000 OR 100 = 100 = 04H
CLR A
ORL A, #04H
MOV R2, A        ; R2 = 04H

;4 again
CLR A
ORL A, #04H
MOV R3, A        ; R3 = 04H

SJMP $
END
