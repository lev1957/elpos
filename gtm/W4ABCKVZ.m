W4ABCKVZ ; [ 02.12.21 08:53 ] [ 18.05.21 14:39 ] [ 22.10.20 14:41 ] 
 N A,IND,N,J,TMPABC
 N GL S GL=$G(W4ABC("GL"))
 I GL="" S GL="PARSUG"
 S TMPABC=$$TMPABC
 N GLOB S GLOB=$$^W4GL(GL)
 I $E(GL,1,3)="TMP" S GLOB=$$^W4MAIN(GL)
 K @TMPABC
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  S A=$G(^(N)) D
 .I GL="PARSUG",'$$^W4VWGR(N),$D(W4ABC("NOHIDE"))!$G(%ARG("NOVWHIDE")) Q
 .D SETABC(A,N) 
 Q
 ;
TMPABC(STAM) ;
 Q $$^W4MAIN("TMPABC")
 ;
SETABC(A,N) ;
 N J,IND
 S A=$P(A,"**")
 S A=$TR(A,"0123456789-/.*,""';$&!() ","")
 S A=$$SPA^%L1FRM(A)
 S A=$$HBR^%L1FRM(A,10)
 S IND=$$INV^%L1FRM(A)
 F J=1:1 Q:'$D(@TMPABC@(IND_J))
 S IND=IND_J
 S @TMPABC@(IND)=N
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
