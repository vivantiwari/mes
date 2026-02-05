;PRN - 1133
;Step 1.First will do square of 33 to get 1089.
;Step2 2.Then we will add 44 in 1089 to 1133.

ORG 0000H
;first we will store 21H(hexa decimal) in A and B
MOV A, #21H
MOV B, #21H
;multiply A and B , value will get stored in accumulator(A)
MUL AB
;we will get 0441H(1089 decimal) and now we will add 2CH(44 decimal) to get 1133
ADD A,#2CH

MOV R0,A
MOV R1,B
;R1=04H and R2=6DH which is equivalent to 1133
SJMP $
END

