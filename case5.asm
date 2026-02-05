
; memory range 40H–5FH is scanned
;  FFH values are removed
; valid data is shifted left
; remaining locations are filled with 00H
; R0 is used as read pointer
; R1 is used as write pointer

ORG 0000H

; initialize read and write pointers to start of memory block
MOV R0,#40H
MOV R1,#40H

; start scanning memory
loop:
MOV A,@R0        ; read data from memory location
CJNE A,#0FFH,store  ; if data is not FFH, store it

; if data is FFH, skip it
INC R0
CJNE R0,#60H,loop   ; continue until end of block
SJMP put            ; after scanning, fill remaining memory with 00H

; store valid data and move pointers
store:
MOV @R1,A        ; store valid data
INC R1           ; move wrt pointer
INC R0           ; move rd pointer
CJNE R0,#60H,loop   ; continue scanning

; fill unused locations with zero
put:
CLR A
MOV @R1,A        ; 00H in remaining space
INC R1
CJNE R1,#60H,PUT


SJMP $
END
