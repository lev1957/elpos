W4SHBT ; [ 02.12.26 11:04 ] [ 
 S FL="/home/gtmuser/shbt27.csv"
 O FL:(REWIND:READONLY)
 S I=0
 K ^AAA
 F  U FL R A Q:$ZEOF  D
 .U 0 
 .S I=I+1
 .F J=1:1:$L(A,";") S ^AAA(I,J)=$P($P(A,";",J),$C(13))
 C FL
;
 S I=1 F  S I=$O(^AAA(I)) Q:I=""  D
 .S DAT=$G(^AAA(I,3)) Q:'DAT
 .S DTIN=$$^%L1DC(DAT,3)
 .S ^SHB(DTIN)=$G(^AAA(I,4))
 .S DAT=$G(^AAA(I,5)) Q:'DAT
 .S DTOU=$$^%L1DC(DAT,3)
 .S ^SHBEX(DTOU)=$G(^AAA(I,6))







