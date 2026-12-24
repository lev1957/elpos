W4DTLM(DT) ; HAZAGAT TLUSHEY MATANA BE DOH SGIRAT YOM [ 11.07.17 16:27 ] [ 15.09.16 10:03 ] [ 10.03.16 06:25 ] 
 N (JB,%REM,%ARG,DT,DISP,NZ,P1X)
 D ^W4IN,^%L1TS D ^W4MDPPC S SM=5
 ;
 D CRVRM
 ;
 S ST="" D W
 I $$HB D
 .S ST="   "_$$^%L1DC(DT,1)_" - l mipetew yenin g""ec" D W
 .S ST="-----------------------------------" D W
 .S ST="   mekq  :   oetew 'qn  : dpnfd 'qn" S PRKOT=1 D W K PRKOT
 .S ST="-----------------------------------" D W
 I '$$HB D
 .S ST="   "_$$PCTX("REPZCOUP")_" "_$$^%L1DC(DT,1) D W
 .S ST=$TR($J("",30)," ","-")
 .S ST="  "_$$PCTX("ORDER",5)_" : "_$$PCTX("COUPNUMBER",12)_" : "_$$PCTX("SUM",8)_"  " S PRKOT=1 D W K PRKOT
 ..S ST=$TR($J("",30)," ","-")
 ;
 S HZM="" F  S HZM=$O(@VRM@(HZM)) Q:HZM=""  D
 .S TL="" F  S TL=$O(@VRM@(HZM,TL)) Q:TL=""  D
 ..S A=$G(^(TL)),TL1=TL
 ..I TL<0  S TL1=$S($$HB:"'vig ",1:"Out")_" "_$J(-TL,7)
 ..I $$HB S ST=$J($P(A,"\",2),7,2)_" : "_$J(TL1,12)_" : "_$J($P(A,"\"),7)
 ..I '$$HB S ST=$J($P(A,"\"),7)_" : "_$J(TL1,12)_" : "_$J($P(A,"\",2),7,2)
 ..D W
 ;
 S ST="------------------------------------" D W
 I $$HB S ST=$J(SUM,7,2)_" : "_$J(COL,8)_": mipetew k""dq " D W
 I '$$HB S ST=$$PCTX("TOTALCOUP")_" : "_$J(COL,8)_" : "_$J(SUM,7,2) D W
 S ST="" D W
 I +$G(P1X)'=2,'$G(DISP) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 K @VRM Q
 ;
W ;
 S:'$D(NZ) NZ=0 D ^W4PCST(ST,$G(DISP))
 Q
 ;
 ;
CRVRM ;
 S VRM=$$^W4MAIN("VRM")
 K @VRM
 ;
 S (COL,SUM)=0
 S TL="" F  S TL=$O(@$$^W4GL("W4TLMTN")@(TL)) Q:TL=""  D
 .Q:$$DTTS^W4TLMTN(TL)'=DT
 .S PAID=$$PAID^W4TLMTN(TL) Q:'PAID
 .S HZM=$$HZMPAID^W4TLMTN(TL)
 .S @VRM@(HZM,TL)=HZM_"\"_PAID
 .S COL=COL+$S(PAID>0:1,1:-1)
 .S SUM=SUM+PAID
 Q
 ;
HB(STAM) ; 
 Q $$^%W1HB 
 ; 
PCTX(KEY,L) 
 Q $$^W4PCTX(KEY,$G(L))
 
 
 
 
 
 
