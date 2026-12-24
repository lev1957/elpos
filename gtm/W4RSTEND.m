W4RSTEND(TMPORD,TMPORDO) ; [ 19.01.23 19:15 ] [ 14.10.18 18:35 ] [ 20.07.17 13:05 ] 
 N (JB,%ARG,TMPORD,TMPORDO)
 K @TMPORDO
 S HZM=$$GETP^%W1PRM("HZM")
 I HZM>0 S RES=$$^W4GETHZ(HZM,TMPORDO)
 S DT=$$^W4DZ
 ;
 F I=1:1 Q:'$D(@TMPORD@(I))  D
 .S A=$G(^(I))
 .S QN=$P(A,"~",5)
 .S CD=$P(A,"~",2) Q:'CD  Q:CD["-"
 .Q:$G(@$$^W4GL("PRTEND")@(DT,CD))'?1N.N
 .S RZN=$P($G(@TMPORDO@(I)),"~",5)-QN
 .D SET^W4ITEND(CD,RZN)
 K @TMPORDO
 ;
 I $$MM^W4PRM D
 .S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N K ^(N)
 .K ^[$$^W3MAIN]TMPORDB(JB)
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
