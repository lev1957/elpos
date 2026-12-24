W3MSDG(MSD) ; [ 25.04.23 14:40 ] [ 02.10.18 07:21 ] [ 21.02.10 12:58 ] 
 I $G(MSD)="" Q ""
 N A S A=$$NAME
 I $L(A) Q $$H2U^%L1FRM(A)_$S($$DEMO^W3PRM(MSD):" DEMO",1:"")
 I $G(MSD) Q $G(^[$$^W3MAIN]W3MSD(MSD))_$S($$DEMO^W3PRM(MSD):" DEMO",1:"")
 Q $G(^[$$^W3MAIN]W3MSDRI(MSD))
 ;
1(MSD) ;
 I $G(MSD)="" Q ""
 Q $G(^[$$^W3MAIN]W3MSD(MSD,1))
 ;
1234(MSD) ;
 Q $P($$1(MSD),"~",4)
 ;
5(MSD) ;
 Q $P($$1(MSD),"~",5)
 ;
6(MSD) ;
 Q $P($$1(MSD),"~",6)
 ;
7(MSD) ;
 Q $P($$1(MSD),"~",7)
 ;
NAME(STAM)
 N NM S NM=$G(@$$^W4PL@("ESEK",1.5))
 S NM=$$SPA^%L1FRM(NM)
 I NM'?.P Q NM
 Q $G(@$$^W4PL@("ESEK",1))
 
