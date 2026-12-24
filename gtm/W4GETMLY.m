W4GETMLY(PAR,DTIT,PR) ; ITRA ; [ 27.10.23 05:27 ] [ 13.10.16 08:20 ] [ 31.01.14 15:48 ] 
 N (JB,%ARG,PAR,DTIT,PR)
 S DTIT=$G(DTIT)
 I DTIT="" S DTIT=+$H
 I $L(DTIT)>5,DTIT["."!(DTIT["/") S DTIT=$$^%L1DC(DTIT,3)
 S PR=$G(PR)
 I PR="I" S PR=1
 I PR="O" S PR=2
 I PR="Z" S PR=3
 I PR="U" S PR=4
 ;
 N IT
 I $G(PAR)="" Q ""
 ;
 I '$G(DTIT) D  Q IT
 .N A S A=$G(@$$^W4GL("W4ML")@(PAR))
 .S IT=$$IT(A,PR)
 ;
 N SIT,GLMLY S SIT=0
 S GLMLY=$$^W4GL("W4MLY")
 S DT="" F  S DT=$O(@GLMLY@(DT)) Q:DT=""  Q:DT>DTIT  D
 .S SIT=SIT+$$IT($G(@GLMLY@(DT,PAR)),PR)
 Q SIT
 ;
 ;
IT(A,PR) ;
 I '$G(PR) Q $P(A,"*")+$P(A,"*",4)-$P(A,"*",2)-$P(A,"*",3)
 Q $P(A,"*",PR)
 
 
