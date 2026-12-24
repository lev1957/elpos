%L1UU ;ENCODE/DECODE UU CODING;YER;RTE-Jun 15 2000, 4:24:44 PM,BY: Eli Reidler
 ;
 ;----------------------------------------------------------------------------------------------------
 ;
UUE(STRING) ; will UUencode contents of STRING
 N (STRING)
UUE2 S OUTPUT=$C($L(STRING)+32) F P=1:3:$L(STRING) S CHRS3=$E(STRING,P,P+2) D UUE3
 S OUTPUT=$TR(OUTPUT," ","`")   ; change space chrs (6bit byte value 0 + 32) to ascii 96 (`)
UUEQ Q OUTPUT
 ;
UUE3 S CHRS3=CHRS3_$C(0,0)
 S X=$A(CHRS3)*256+$A(CHRS3,2)*256+$A(CHRS3,3)
 S B1=X\262144,X=X#262144,OUTPUT=OUTPUT_$C(B1+32)
 S B2=X\4096,X=X#4096,OUTPUT=OUTPUT_$C(B2+32)
 S B3=X\64,X=X#64,OUTPUT=OUTPUT_$C(B3+32)
 S B4=X,OUTPUT=OUTPUT_$C(B4+32)
UUE3Q Q
 ;
 ;----------------------------------------------------------------------------------------------------
 ;
 ; will decode contents of a UUencoded STRING
DEUUE(STRING) ;
 N $ZT S $ZT="ZG "_$ZL_":^%ZER"
 N (STRING)
 S STRING=$TR(STRING,"`"," ")
 S OUTPUT="" F P=2:4:$L(STRING) S CHRS4=$E(STRING,P,P+3) D DEUUE3
 S OUTPUT=$E(OUTPUT,1,$A(STRING)-32)
 Q OUTPUT
 ;
DEUUE3 S B1=$A(CHRS4)-32
 S B2=$A(CHRS4,2)-32
 S B3=$A(CHRS4,3)-32
 S B4=$A(CHRS4,4)-32
DEUUE4 S X=B1*64+B2*64+B3*64+B4
 S OUTPUT=OUTPUT_$C(X\65536),X=X#65536
 S OUTPUT=OUTPUT_$C(X\256),X=X#256
 S OUTPUT=OUTPUT_$C(X)
 Q
