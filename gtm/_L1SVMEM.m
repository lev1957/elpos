%L1SVMEM ;       [ 28.09.05 09:15 ] [ 19.06.03 13:06 ] [ 22.10.01 12:55 PM ] [
SAVE N %FN S %FN="#SAVEMEM"_$J
 I $$^%L1ZOS(2,%FN)
 O %FN:(WRITE:NEWVERSION):1 E  Q
 U %FN ZWR  C %FN
 Q
REST ;;N %FN,A,A1,A2,ZT,SMB,OK,KV,J
 S %FN="#SAVEMEM"_$J
 N $ZT
 ;;S $ZT="ZG "_$ZL_":E"
 I $$^%L1ZOS(10,%FN)<0 Q
 O %FN:(REWIND:READONLY):1 E  Q
 U %FN F  R A Q:$ZEOF  D
 .S A1=$P(A,"=") I A1["(" S A1=$P(A,")=")_")"
 .S A2=$P(A,A1_"=",2,254)
 .I $E(A2)="""" S A2=$E(A2,2,$L(A2)-1)
 .S A2=$$RPL^%L1FRM(A2,"""""","""")
 .S @A1=A2
E C %FN Q
