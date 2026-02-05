;this is assembly language using indirect addressing mode
;program starts at 0000H
ORG 0000H

MOV R0, #30H

;this line access the location stored in R0
MOV A, @R0
SJMP $
;program ends
END
