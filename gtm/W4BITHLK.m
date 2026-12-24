W4BITHLK(HZMBIT) ; [ 29.06.22 21:19 ] [ 30.06.21 08:02 ] [ 16.06.21 12:39 ] 
 N (JB,%ARG,%REM,HZMBIT)
 S TMPD=$$^W4MAIN("TMPD")
 S TMPN=$$^W4MAIN("TMPN") K @TMPN
 S TMPORD=$$^W4TMPORD
 ;
 S RES=$$^W4GETHZ(HZMBIT) 
 ;
 S HD=$G(@TMPORD)
 F J=4,8,9,11,12,17,19,20,21,24,26,29,33,34,37,44,45,46,54,55,60,62,67:1:99 D
 .S $P(HD,"~",J)=""
 ;
 S K=0,SH0=0
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I $E(N)?1N D
 .S A=$G(^(N))
 .I $P(A,"~")=0 S SH0=SH0+1
 .Q:'$D(@TMPD@(N))
 .S QN=-$G(^(N)) Q:'QN
 .S K=K+1
 .S $P(A,"~",5)=QN
 .S $P(A,"~",7)=HZMBIT_" dpnfdn lehia"
 .S @TMPN@(K)=A
 ;
 K @TMPORD
 S @TMPORD=HD
 M @TMPORD=@TMPN
 S HZM=$$^W4NEWHZ(JB)
 ;
 S @$$^W4GL("P1MLZ")@(HZM)=$G(@$$^W4GL("P1MLZ")@(HZMBIT))
 S SIBA=$$GET^W4TMPANS("DEL","CAUSEDEL")
 S SIBA=$$RPL^%L1FRM(SIBA,"%20"," ")
 S SIBA1=$P(SIBA,"::",2)
 S SIBA=$P(SIBA,"::")
 N SIBA11 S SIBA11="[ "_HZMBIT_" dpnfdn lehia ] "_SIBA1
 D PUT^W4TMPANS("DEL","CAUSEDEL",SIBA_"::"_SIBA11)
 D SIBA^W4HZBIT
 ;
 D SETHR2HZBIT(HZMBIT,HZM)
 S @$$^W4ORD@(HZM,"BITHLK")=$H
 ;
 K @TMPORD
 K @TMPD
 Q HZM
 ;
 ;
SETHR2HZBIT(HZMBIT,HZM) ;
 N A,N,RES,QN,P1HZOP
 S RES=$$^W4GETHZ(HZMBIT) 
 S N="" F  S N=$O(@$$^W4TMPORD@(N)) Q:N=""  I $E(N)?1N D
 .S A=$G(^(N))
 .S QN=$G(@TMPD@(N)) Q:'QN
 .D
 ..I QN'=1 S $P(A,"~",7)=HZM_" dpnfd - elhea mihixt "_QN Q
 ..I QN=1 S $P(A,"~",7)="! "_HZM_" dpnfd - lhea hixt " Q
 .S @$$^W4TMPORD@(N)=A
 ;
 S P1HZOP="UPDCLOSE"
 N R S R=$$^W4NEWHZ(JB,HZMBIT,1)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
