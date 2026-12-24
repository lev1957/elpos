W4SL ; [ 26.01.25 03:18 ] [ 23.01.25 13:15 ] [ 26.11.23 12:06 ] 
 Q
NM(SL) ; 
 I $G(SL)="" Q ""
 N NM S NM=$G(@$$^W4GL("P1SL")@(SL))
 Q NM
 ;
NMH2U(SL)
 I $G(SL)="" Q ""
 Q $$H2U^%L1FRM($$NM(SL))
 ;
TEL(SL) ; 
 I $G(SL)="" Q ""
 N A1 S A1=$G(@$$^W4GL("P1SL")@(SL,1))
 I $L($P(A1,"\"))>5 Q $P(A1,"\")
 Q $P(A1,"\",2)
 ;
OV(SL) ;
 I $G(SL)="" Q ""
 I $G(@$$^W4GL("P1SL")@(SL,"OV"))?1N.N Q $G(^("OV"))
 N A1 S A1=$P($G(@$$^W4GL("P1SL")@(SL,1)),"\")
 I $L(A1)<6,A1?1N.N Q $TR($J(A1,5)," ",0)
 N OV S OV=$$SL2OV^W4CLKVW(SL)
 Q OV
 ;
PRES(SL) ;
 N OV S OV=$$OV(SL) I 'OV,$$SLAU^W4PRM Q 0
 I $$SLAU^W4PRM,'$$GET1^W4LEVPR(OV,"PAIL") Q 0
 I OV,$G(@$$^W4GL("FILE")@(OV,"CIO"))="I",'$$OLDDATIN^W4HZGMLZ(OV) Q 1
 Q 0
 ;
CV(SL) 
 I $G(SL)="" Q ""
 N A S A=$G(@$$^W4GL("P1SL")@(SL,1))
 Q $P(A,"\",4)_":"_$P(A,"\",5)
 
 
 
 
 
