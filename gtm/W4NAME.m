W4NAME(%CDNM) ; [ 06.04.22 14:32 ] [ 05.04.22 13:53 ] [ 03.04.22 13:42 ] 
 I $G(%CDNM)="" Q ""
 S %CDNM=$$DOP(%CDNM)
 I %CDNM="00000" Q ""
 N NAME S NAME=""
 N MSDCUR S MSDCUR=$$GETP^%W1PRM("MSD")
 Q $G(@$$^W4GNAME@(%CDNM,1))
 ;
 ;
SHORT(%CDNM) ;
 I %CDNM="" Q ""
 S %CDNM=$TR($J(%CDNM,5)," ",0)
 N A,I,B S A=$G(@$$^W4GNAME@(%CDNM,1)),B=""
 S B=$$SPA^%L1FRM(A),B=$$SP1^%L1FRM(B)
 S B1=$P(B," ",$L(B," ")-1)
 S B2=$P(B," ",$L(B," "))
 S B=$E(B1,$L(B1))_" "_B2
 Q B
 ;
DOP(%CD) ;
 Q $TR($J(%CD,5)," ",0)
 
 
 
 
 
 
 
