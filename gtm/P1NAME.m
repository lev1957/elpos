P1NAME(%CDNM) ; [ 06/08/98  2:05 PM ]
 I %CDNM="" Q "?????"
 S %CDNM=$TR($J(%CDNM,5)," ",0)
 Q $G(^NAME(%CDNM,1))
SHORT(%CDNM) ;
 I %CDNM="" Q "?????"
 S %CDNM=$TR($J(%CDNM,5)," ",0)
 N A,I,B S A=$G(^NAME(%CDNM,1)),B=""
 S B=$$SPA^%L1FRM(A),B=$$SP1^%L1FRM(A)
 S B1=$P(A," ",$L(A," ")-1)
 S B2=$P(A," ",$L(A," "))
 S B=$E(B1,$L(B1))_" "_B2
 ;;F I=$L(A," "):-1:1 I $P(A," ",I)'="" S B=$P(A," ",I) Q
 Q B
