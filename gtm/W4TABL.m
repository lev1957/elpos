W4TABL(STAM) ; [ 03.09.23 15:58 ] [ 14.06.16 07:16 ] [ 23.07.15 16:47 ] 
 ;;Q $$^W4GL("TABLs")
 ;;Q "^[$$^W3MAIN]W4TABL($$^%W1LNG)"
 Q "^[$$^W3MAIN]TABLs"
 ;
BG(STAM) Q "^[$$^W3MAIN]TABLs("
 ;
TBLNAME(GLOB0) ;
 N A S A=$G(@$$W4TABL@(GLOB0))
 Q $P(A,"\")
 ;
KEYNAME(GLOB0)
 N A S A=$G(@$$W4TABL@(GLOB0))
 Q $P(A,"\",2)
 ;
KEYSIZE(GLOB0) ;
 N A S A=$G(@$$W4TABL@(GLOB0))
 Q $P(A,"\",3)
 ;
KEYTYPE(GLOB0) ;
 N A S A=$G(@$$W4TABL@(GLOB0))
 N KT S KT=$P(A,"\",7)
 I KT="" S KT="E"
 Q KT
 ;
NAME(GLOB0,J) ;
 I '$G(J) N A S A=$G(@$$W4TABL@(GLOB0)) Q $P(A,"\",4)
 Q $P($G(@$$W4TABL@(GLOB0,J)),"\",1)
 ;
NAMESIZE(GLOB0) ;
 N A S A=$G(@$$W4TABL@(GLOB0))
 Q +$P(A,"\",5)
 ;
ENGNAME(GLOB0) ;
 I $G(GLOB0)="" Q 0
 N A S A=$G(@$$W4TABL@(GLOB0))
 Q $P(A,"\",8)["E"
 ;
LEN(GLOB0,J) ;
 N A S A=@$$W4TABL@(GLOB0)
 I '$G(J) Q $P(A,"\",5)
 Q $P($G(@$$W4TABL@(GLOB0,J)),"\",2)
 ;
TYP(GLOB0,J) ;
 I $G(GLOB0)="" Q ""
 N TYP
 I '$G(J) D  Q TYP
 .S TYP=$P($G(@$$W4TABL@(GLOB0)),"\",8)
 .I TYP="" S TYP=$S($$^%W1DIR="LTR":"E",1:"H")
 ;
 Q $P($G(@$$W4TABL@(GLOB0,J)),"\",3)
 ;
 ;
VLDPROG(GLOB0) ;
 N A S A=$G(@$$W4TABL@(GLOB0))
 Q $P(A,"\",9)
 ;
GL(GLOB0,J) ;
 N GL
 S GL=$P($G(@$$W4TABL@(GLOB0,J)),"\",4)
 Q GL
 ;
MUST(GLOB0,J) ;
 N VL
 S VL=$P($G(@$$W4TABL@(GLOB0,J)),"\",5)
 Q VL
 ;
DFLT(GLOB0,J) ;
 N VL
 S VL=$P($G(@$$W4TABL@(GLOB0,J)),"\",6)
 Q VL
 ;
COLDOP(GLOB0) ;
 Q $O(@$$W4TABL@(GLOB0,9999),-1)
 
 
