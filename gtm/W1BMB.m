W1BMB ; [ 20.03.23 09:34 ] [ 
 F I=1:1 Q:'$D(^BMB1(I))  D
 .S CD=$G(^BMB1(I,4))
 .S CD=$E(CD,$L(CD)-7,$L(CD)) Q:'CD
 .S MHAL=$G(^BMB1(I,5))
 .S $P(^MLPAR(CD,1),"\",10)=MHAL
 Q
 F I=1:1 Q:'$D(^BMB1(I))  D
 .S CD=$G(^BMB1(I,4))
 .S CD=$E(CD,$L(CD)-7,$L(CD)) Q:'CD
 .S NM=$$INVH^%L1FRM($G(^BMB1(I,3)))
 .S MH=$G(^BMB1(I,6))
 .S ^PAR(CD)=NM_"**"_MH
 Q
 ;
 ;
TV1 ;
 F I=1:1 Q:'$D(^BMB1(I))  D
 .S A=$G(^(I))
 .F J=1:1:$L(A,$C(9)) S B=$P(A,$C(9),J) D:J=3  S ^BMB1(I,J)=B
 ..I $E(B)="""" S B=$E(B,2,$L(B)-1)
 ..S B=$TR(B,TS1,TS0)
 Q
 ;
 ;
TV ;
 D ^%L1TS
 S FL="/home/gtmuser/bamb1.txt"
 O FL:(REWIND:READONLY)
 S I=0 K ^BMB1
 F  U FL R A Q:$ZEOF  D
 .S I=I+1
 .S ^BMB1(I)=$P(A,$C(13))
 C FL
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
