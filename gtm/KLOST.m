KLOST ;                                       [ 01.03.23 14:32 ] [ 19.09.21 08:00 ] [ 04.11.03 17:12 ] 
 ; INPUT: STRING, DAT0 , DAT2 ( DAT0 - DATA, NA KOT TREB. ITRA,DAT2 - TODAY)
 ; OUTPUT: ITRA0 - SOF JOM DAT0
 ;         ITRA1 - THILAT JOM DAT2 - TASHLUMIM HABAIM
 ;
 I $G(^P1PRM("ITRAHZ")) G BG
 S KLOSTP("HZ")="" S (ITRA0,ITRA1)=0
 I $G(DAT0) S ITRA0=$$CBH(STRING,$$^%L1DC(DAT0,4),$G(KLOSTP("PR")))
 I $G(DAT2) S ITRA1=$$CBH(STRING,$$^%L1DC(DAT2,4),1)
 K KLOSTP("HZ")
 Q
BG S ITRA0=0,ITRA1=0 S DAT0=$E(DAT0,1,6),DAT2=$E(DAT2,1,6) N OK,N,S,M0,M2
 S N="" F  S N=$O(^KLF(STRING,"KPM",N)) Q:N=""  D
 .S M0=$E(DAT0,1,4) I M0<9000 S M0=M0+10000
 .S M2=$E(DAT2,1,4) I M2<9000 S M2=M2+10000
 .N N1 S N1=N I N1<9000 S N1=N+10000
 .I N1<M0 S ITRA0=ITRA0+^(N)-$P(^(N),"*",2)
 .I N1<M2 S ITRA1=ITRA1+^(N)-$P(^(N),"*",2)
 ;
 S N=$E(DAT0,1,4)_"00"
 F  S N=$O(^KLF(STRING,"KP",N)) Q:N=""  I N?6N D
 .S S=$G(^(N)) Q:$$^%L1DC($E(N,1,6),4)>$$^%L1DC(DAT0,4)  S ITRA0=ITRA0+S
 ;
 S N=$E(DAT2,1,4)_"00"
 F  S N=$O(^KLF(STRING,"KP",N)) Q:N=""  I N?6N D
 .S S=$G(^(N)) Q:$$^%L1DC($E(N,1,6),4)'<$$^%L1DC(DAT2,4)  S ITRA1=ITRA1+S
 ;
 S N=$E(DAT2,1,6)_$S($D(KLOSTP):"0000",1:"")
 F  S N=$O(^KLF(STRING,"KP",N)) Q:N=""  Q:$E(N,1,6)>DAT2  D
 .S S="\"_$G(^(N)) D BDK Q:'OK  S ITRA1=ITRA1+$P(S,"\",2)-$P(S,"\",1)
 ;
 S ITRA0=$J(ITRA0,2,2),ITRA1=$J(ITRA1,2,2)
 K KLOSTP Q:'$D(KLOST)
 N DAT21,DAT01
 S DAT21=$E(DAT2,5,6)_"."_$E(DAT2,3,4)_"."_$E(DAT2,1,2)
 S DAT01=$E(DAT0,5,6)_"."_$E(DAT0,3,4)_"."_$E(DAT0,1,2)
LOOK ;
 I DAT0'=DAT2 S %GET=$J(ITRA1,8,2)_" :"_DAT21_" jix`zl dxzi  "_$J(ITRA0,8,2)_" :"_DAT01_" jix`zl dxzi ++1,70,HH,I,R"
 E  S %GET=$J(ITRA0,8,2)_" :"_DAT01_" jix`zl dxzi ++1,50,HH,I,R"
 D ^%L1GET
 Q
BDK ;
 S OK=1 Q:'$D(KLOSTP("CD"))!'$D(KLOSTP("N"))
 I $D(^KLF(STRING,"KP",N,KLOSTP("CD"),KLOSTP("N"))) S OK=0 Q
 S N1=$O(^KLF(STRING,"KP",N,"")) I N1'="" S N2=$O(^KLF(STRING,"KP",N,N1,"")) I N2'="" S S=^(N2)
 Q
CBH(LKH,DT,PR) ;-- ITRA LEFI HESBONIOT & KABALOT
 ;-- PR=1 - LAKAHAT BE HESHBON TASHLUMIM HABAIM
 ;   KLOSTP("CD") & KLOSTP("N") - SUG & NOM DOC PRI KOT NADO PREKR HISHUV
 ;-----------------------------------------------------------------------
 N D,DOC,NOM,HOV,END S HOV=0,END=0
 ;
 I $D(^KLPTCH(LKH))#2 S HOV=HOV+$P(^(LKH),"*")-$P(^(LKH),"*",2) ;-- PTIHA
 ;
 S D="" F  S D=$O(^KLF(LKH,"KP",D)) Q:D=""  D  Q:END
 .N DTK S DTK=$$^%L1DC($$^%L1DC($E(D,1,6),1),3)
 .I '$G(PR),DTK>DT Q  ;-- ITRA HATHALATI
 .I '$G(PR),'$D(KLOSTP("CD"))!'$G(KLOSTP("N")),$D(KLOSTCP("<")),DTK'<DT Q
 .S DOC="" F  S DOC=$O(^KLF(LKH,"KP",D,DOC)) Q:DOC=""  D  Q:END
 ..S NOM="" F  S NOM=$O(^KLF(LKH,"KP",D,DOC,NOM)) Q:NOM=""  D  Q:END
 ...I '$G(PR),$D(KLOSTP("CD")),$G(KLOSTP("N")),DOC=KLOSTP("CD"),NOM=KLOSTP("N"),DTK'<DT S END=1 Q
 ...S A=$G(^(NOM)) I DOC="CB"!(DOC="TZ"&($P(A,"\",1)-$P(A,"\",2))) S HOV=HOV-A D DB(NOM,-A,HOV) Q
 ...I $G(PR)=1,DOC="H"!(DOC="TH"&($P(A,"\",1)-$P(A,"\",2))),$P(A,"\",2)>0!($P(A,"\",3)>0),DTK>DT Q
 ...I DOC="H"!(DOC="TH"&($P(A,"\",1)-$P(A,"\",2))),$P(A,"\",2) S HOV=HOV+$P(A,"\",2) D DB(NOM,$P(A,"\",2),HOV) Q  ;-- JAD
 ...;;I DOC="H",$P(A,"\",3),'$D(KLOSTP("HZ")) S HOV=HOV+$P(A,"\",3) D DB(NOM,$P(A,"\",3),HOV) Q  ;-- OT
 ...;;I DOC="HZ",$D(KLOSTP("HZ")),$P(A,"\",2) S HOV=HOV+$P(A,"\",2) D DB(NOM,$P(A,"\",2),HOV) Q
 ...I DOC="H",$P(A,"\",3) S HOV=HOV+$P(A,"\",3) D DB(NOM,$P(A,"\",3),HOV) Q  ;-- OT
 ...I DOC="HZ",$D(KLOSTP("HZ")),$P(A,"\",2),'$P(A,"\"),$D(^P1HL2(LKH,NOM)) S HOV=HOV+$P(A,"\",2) D DB(NOM,$P(A,"\",2),HOV) Q
 Q HOV
 ;
DB(NOM,SUM,HOV) I $G(^DEB) W !,NOM," ",$J(SUM,7,2)," ",HOV H 1
 Q
 ;
HOVHZ(LKH,D1,D2) ;
 N (JB,%ARG,%REM,LKH,D1,D2)
 S END=0,HOV=0
 S D="" F  S D=$O(^KLF(LKH,"KP",D)) Q:D=""  D  Q:END
 .I D'?10N Q
 .S DT=$$^%L1DC($E(D,1,6),4) I DT>D2 S END=1
 .I DT'<D1 D
 ..S NOM="" F  S NOM=$O(^KLF(LKH,"KP",D,"HZ",NOM)) Q:NOM=""  I NOM D
 ...S HOV=HOV+$P($G(^(NOM)),"\",2)
 Q HOV
 
 
