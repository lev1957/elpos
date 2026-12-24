W4ZMRKEX(%REPN,DAT1,DAT2,FMT) ; [ 08.07.26 13:35 ] [ 03.07.13 06:11 ] [ 10.06.13 11:01 ] 
 N (JB,%ARG,%REM,%REPN,FMT,TOT,DAT1,DAT2,SZ)
 D ^%L1TS
 S FMT=+$G(FMT)
 N DIR S DIR=$$DIRL^%W1PCEX
 N FL S FL=DIR_%REPN_$$^W4MYDVN
 I $G(TOT) S FL=FL_"S"
 S FLCSV=FL_"."_$$FMT^%W1PCEX(FMT)
 N A,B,I,J,RZD
 S RZD="*"
 C FLCSV:(DELETE)
 zsy "rm -f "_FLCSV
 O FLCSV:(REWIND:NEWVERSION:WRITE)
 U FLCSV
 ;
 ; ---------------------- BASIC REPORT ---------------------------
 W ",",$$W("fekix"),",",$$W("mi - Z"),",",$$W("jix`zn"),",",DAT1,",",$$W("jix`z cr"),",",DAT2,!!
 ;
 D KOTREP^W4ZMRK
 D PCKOT(ST)
 ;
 F I=1:1 Q:'$D(@$$^W4MAIN("S222")@(I))  D PCST(^(I))
 ;
 D STTOT^W4ZMRK
 D PCTOT(ST)
 ;
 ; -------------------------- PIDYON CREDIT  CARD REPORT ----------
 W !!,",",$$W("hexit")_","_$$W("iqihxk")_","_$$W("i`xy`"),",",$$W("jix`zn"),",",DAT1,",",$$W("jix`z cr"),",",DAT2,!!
 ;
 D KOTCA^W4ZMRK
 D PCKOT(ST)
 ;
 F I=1:1 Q:'$D(@$$^W4MAIN("S333")@(I))  D PCST(^(I))
 ;
 D STTOTCA^W4ZMRK("S333")
 D PCTOT(ST)
 I '$D(@$$^W4MAIN("S555")) G END
 ;
 ; -------------------------- KABALOT ------------------------------
 W !!,",",$$W("g""ec")_","_$$W("zelaw")_",",$$W("jix`zn"),",",DAT1,",",$$W("jix`z cr"),",",DAT2,!!
 ;
 D KOTKBL^W4ZMRK
 D PCKOT(ST)
 ;
 F I=1:1 Q:'$D(@$$^W4MAIN("S555")@(I))  D PCST(^(I))
 ;
 D STTOTKBL^W4ZMRK
 D PCTOT(ST)
 ;
 ;-------------------------- C-A KABALOT -----------------------------
 W !!,",",$$W("hexit")_","_$$W("iqihxk")_","_$$W("i`xy`")_","_$$W("zelawn")_","_$$W("jix`zn"),",",DAT1,",",$$W("jix`z cr"),",",DAT2,!!
 ;
 D KOTCA^W4ZMRK
 D PCKOT(ST)
 ;
 F I=1:1 Q:'$D(@$$^W4MAIN("S666")@(I))  D PCST(^(I))
 ;
 D STTOTCA^W4ZMRK("S666")
 D PCTOT(ST)
 ;
 ; -------------------------- MEGIRA ------------------------------
 W !!,",",$$W("g""ec")_","_$$W("dxibn")_",",$$W("jix`zn"),",",DAT1,",",$$W("jix`z cr"),",",DAT2,!!
 ;
 D KOTMG^W4ZMRK
 D PCKOT(ST)
 ;
 F I=1:1 Q:'$D(@$$^W4MAIN("S777")@(I))  D PCST(^(I))
 ;
 D STTOTMG^W4ZMRK
 D PCTOT(ST)
 ;
 ;-------------------------- C-A MEGIRA -----------------------------
 W !!,",",$$W("hexit")_","_$$W("iqihxk")_","_$$W("i`xy`")_","_$$W("dxibn")_","_$$W("jix`zn"),",",DAT1,",",$$W("jix`z cr"),",",DAT2,!!
 ;
 D KOTCA^W4ZMRK
 D PCKOT(ST)
 ;
 F I=1:1 Q:'$D(@$$^W4MAIN("S888")@(I))  D PCST(^(I))
 ;
 D STTOTCA^W4ZMRK("S888")
 D PCTOT(ST)
 ;
END ;
 C FLCSV
 Q
 ;
 ;
W(TXT) ;
 Q $$^%W1D2U(TXT)
 ;
PCKOT(ST) ;
 N J
 F J=$L(ST,":")-1:-1:2 D
 .W $$W($P(ST,":",J)) I J>2 W ","
 W !
 Q
 ;
PCST(A) ;
 N J,K,LAST S K=0
 S LAST=$L(A,"\")
 F J=LAST:-1:1 D
 .S K=K+1
 .;I K=1 W $P(A,"\",J),"," Q
 .I K<3 W $$^%W1D2U($$U2H^%L1FRM($P(A,"\",J))),"," Q
 .W $J($P(A,"\",J),2,2) W:K<LAST "," Q
 W !
 Q
 ;
PCTOT(ST) ;
 N J,K,LAST S K=0
 S LAST=$L(ST,"\")
 F J=$L(ST,"\"):-1:1 D
 .S K=K+1
 .I K=1 W $$^%W1D2U($$U2H^%L1FRM($P(ST,"\",J))),"," Q
 .I K=2 W $P(ST,"\",J),"," Q
 .W $J($P(ST,"\",J),2,2),"," Q
 W !
 Q
 
