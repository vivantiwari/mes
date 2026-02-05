;24070521133
;numbers are stored at 50H and 51H
;we will decrement both numbers together
;if both become zero at the same time numbers are equal
;if A becomes zero first A is smaller
;if B becomes zero first B is smaller and A is greater
;result stored at 54H

ORG 0000H

;copy numbers from 50H and 51H to temporary locations
MOV 02H, 50H
MOV 03H, 51H

;start comparing by decrementing both numbers
LOOP:
MOV A, 02H
JZ check_Azero

MOV A, 03H
JZ B_zero_first

;decrement both numbers together
DEC 02H
DEC 03H

;repeat loop
MOV A, #01H
JNZ LOOP

;if A becomes zero, check B
check_Azero:
MOV A, 03H
JZ both_zero

;A becomes zero first so A is smaller
MOV 54H, #0FFH
MOV A, #01H
JNZ end_prg

;if B becomes zero first then A is greater
B_zero_first:
MOV 54H, #01H
MOV A, #01H
JNZ end_prg

;if both numbers become zero together then numbers are equal
both_zero:
MOV 54H, #00H


end_prg:
SJMP $

END
