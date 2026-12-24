W4EXPORD(DT1,DT2) ; [ 23.02.22 18:22 ] [ 
 N (JB,%ARG,%REM,DT1,DT2) 
 S TMPORD=$$^W4TMPORD
 S FILE=$$DIR_"tmpexpord_"_DT1_"_"_DT2_"_"_JB
 C FILE:(DELETE)
 O FILE:(WRITE:NEWVERSION)
 F DT=DT1:1:DT2 D
 .S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  D
 ..U 0 W N,!
 ..K @TMPORD
 ..S A=$$^W4GETHZ(N)
 ..S HD=$G(@TMPORD)
 ..S ST=$TR($J("",100)," ",$C(9))
 ..F J=1:1:$L(HD,"~") S $P(ST,$C(9),J)=$P(HD,"~",J)
 ..S N1="" F  S N1=$O(@TMPORD@(N1)) Q:N1=""  I N1 D
 ...S B=$G(^(N1))
 ...F J=1:1:10 S $P(ST,$C(9),80+J)=$P(B,"~",J)
 ...U FILE W ST,!
 C FILE
 Q
 ;
DIR(STAM) ;
 Q "/tmp/"
 ;
 ;
READ ;
 S JB=1
 S DT1=$H-20,DT2=+$H
 S FILE=$$DIR_"tmpexpord_"_DT1_"_"_DT2_"_"_JB
 O FILE:(REWIND:READONLY)
 S N=0
 F  U FILE R A Q:$ZEOF  D
 .S N=N+1
 .U 0 W N," ",A,!! 
 C FILE
 Q
 
 
 
 
 
 
