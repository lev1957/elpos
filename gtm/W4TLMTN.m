W4TLMTN ; [ 06.04.23 21:13 ] [ 22.02.21 21:00 ] [ 18.12.18 06:30 ] 
 Q
LAST(STAM) ;
 N LAST
 S LAST=$O(@$$^W4GL("W4TLMTN")@(999999),-1)
 I LAST<0 S LAST=0
 Q LAST
 ;
SUM(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\")
 ;
HZM(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",2)
 ;
DTMH(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",3)
 ;
PAYERNAME(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",4)
 ;
PAYERTEL(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",5)
 ;
RCP(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",6)
 ;
HZMBIT(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",7)
 ;
PAID(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",8)
 ;
HZMPAID(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",9)
 ;
ODEFFROM(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",10)
 ;
DTTS(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",11)
 ;
CB(NOMTL) ;
 I $G(NOMTL)="" Q ""
 Q $P($G(@$$^W4GL("W4TLMTN")@(NOMTL)),"\",12)
 ;
PUT(NOMTL,RKV,VL) ;
 I '$G(NOMTL) Q
 I $G(RKV)="" Q
 I '$D(VL) Q
 I RKV="SUM" S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\")=VL
 I RKV="HZM" D
 .S VL=$$HZM^W4ORD(VL)
 .S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\",2)=VL
 I RKV="DTMH" S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\",3)=VL
 I RKV="PAYERNAME" S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\",4)=VL
 I RKV="PAYERTEL" S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\",5)=VL
 I RKV="RCP" S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\",6)=VL
 I RKV="HZMBIT" S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\",7)=VL
 I RKV="PAID" S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\",8)=VL
 I RKV="HZMPAID" D
 .S VL=$$HZM^W4ORD(VL)
 .S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\",9)=VL
 I RKV="ODEFFROM" S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\",10)=VL
 I RKV="DTTS" S $P(@$$^W4GL("W4TLMTN")@(NOMTL),"\",11)=VL
 Q
 ;
PC(HZM)
 N LAB,MAS
 S LAB="TLMTN"
 S MAS(1)="dpzn yelz    "
 I $G(ODEFTL) S MAS(1)="(scer) dpzn yelz"
 N GCOUP S GCOUP=$$GCOUPTLM^W4HZMST(HZM)
 S MAS(3)=GCOUP
 ;;S ^AA("W4TLMTN-PC","GCOUP")=GCOUP
 ;;S ^AA("W4TLMTN-PC","HZM")=HZM
 N TIME S TIME=$$MKRTIME^W4HZMST(HZM)
 I TIME?5N1",".E S TIME=$ZD(TIME,"DD.MM.YY  24:60")
 S MAS(5)=TIME
 S MAS(10)=$$GCOUPRCP^W4HZMST(HZM)
 S MAS(15)=$J($$GCOUPSUM^W4HZMST(HZM),2,2)
 S MAS("EHAD")=1
 S MAS("CUT")=1
 S MAS("HD")=1
 D ^W4CB
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
