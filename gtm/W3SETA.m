W3SETA ; [ 22.01.16 16:44 ] [ 01.01.16 04:42 ] [ 02.09.10 11:42 ] 
 Q
NM(SET) ;
 I $G(SET)="" Q ""
 I '$L(SET) Q ""
 I $$SETHD(SET)="" Q ""
 Q $$SPA^%L1FRM($P($$SETHD(SET),"\"))
 ;
QN(SET) ;
 I $G(SET)="" Q ""
 I '$L(SET) Q ""
 I $$SETHD(SET)="" Q ""
 Q $$SPA^%L1FRM($P($$SETHD(SET),"\",2))
 ;
SET(SET) ;
 I $E(SET)="A" S SET=$E(SET,2,20)
 Q SET
 ;
SETHD(SET) ;
 S SET=$$SET(SET) I SET="" Q ""
 Q $G(@$$^W4GL("P1SETA")@(SET))
 ;
D(SET) ;
 S SET=$$SET(SET) I SET="" Q 0
 I $D(@$$^W4GL("P1SETA")@(SET))=11 Q 1
 Q 0
 
