W4KLOST ; [ 02.06.10 12:44 ] [ 15.05.10 09:43 ] [ 13.05.10 15:29 ]
 ;-------- HISHUV ITROT LEFI HAZMANOT
 ; INPUT: STRING, DAT0 , DAT2 ( DAT0 - DATA, NA KOT TREB. ITRA,DAT2 - TODAY)
 ; OUTPUT: ITRA0 - SOF JOM DAT0
 ;         ITRA1 - THILAT JOM DAT2 - TASHLUMIM HABAIM
 ;
 N (JB,%ARG,%REM,STRING,DAT0,DAT2,ITRA0,ITRA1)
 I $G(@$$^W4PRM@("ITRAHZ")) G BG
 S KLOSTP("HZ")="" S (ITRA0,ITRA1)=0
 I $G(DAT0) S ITRA0=$$CBH(STRING,$$^%L1DC(DAT0,4),$G(KLOSTP("PR")))
 I $G(DAT2) S ITRA1=$$CBH(STRING,$$^%L1DC(DAT2,4),1)
 K KLOSTP("HZ")
 Q
 ;
BG S ITRA0=0,ITRA1=0
 S DAT0=$$^W4DTL(DAT0),DAT2=$$^W4DTL(DAT2)
 N DAT00,DAT20
 S DAT00=$$CR^W4DTL(DAT0)
 S DAT20=$$CR^W4DTL(DAT2)
 N DT0,DT2
 S DT0=$$^%L1DC(DAT0,4)
 S DT2=$$^%L1DC(DAT2,4)
 N N,S,M0,M2,OK
 S M0=$$CRYYMM^W4DTL(DAT0)
 S M2=$$CRYYMM^W4DTL(DAT2)
 ;
 S N="" F  S N=$O(@$$^W4GL("KLF")@(STRING,"KPM",N)) Q:N=""  D
 .I N<M0 S ITRA0=ITRA0+^(N)-$P(^(N),"*",2)
 .I N<M2 S ITRA1=ITRA1+^(N)-$P(^(N),"*",2)
 ;
 ;
 S N=M0_"00"
 F  S N=$O(@$$^W4GL("KLF")@(STRING,"KP",N)) Q:N=""  I N?10N.N D
 .S S=$G(^(N)) Q:$$DT(N)>DT0  D
 ..S ITRA0=ITRA0+S
 ..W !,"DT="_$$DT(N)_" DT0="_DT0_" S="_S_" ITRA0="_ITRA0,!
 ;
 S N=M2_"00"
 F  S N=$O(@$$^W4GL("KLF")@(STRING,"KP",N)) Q:N=""  I N?10N.N D
 .S S=$G(^(N)) Q:$$DT(N)'<DT2  S ITRA1=ITRA1+S
 ;
 S N=$$CR^W4DTL(DAT2)_$S($D(KLOSTP):"0000",1:"")
 ;
 F  S N=$O(@$$^W4GL("KLF")@(STRING,"KP",N)) Q:N=""  Q:$$DT(N)>DT2  D
 .S S="\"_$G(^(N)) D BDK Q:'OK
 .S ITRA1=ITRA1+$P(S,"\",2)-$P(S,"\",1)
 ;
 S ITRA0=$J(ITRA0,2,2),ITRA1=$J(ITRA1,2,2)
 K KLOSTP Q:'$D(KLOST)
 N DAT21,DAT01
 S DAT21=$E(DAT2,5,6)_"."_$E(DAT2,3,4)_"."_$E(DAT2,1,2)
 S DAT01=$E(DAT0,5,6)_"."_$E(DAT0,3,4)_"."_$E(DAT0,1,2)
LOOK ;
 Q
 ;
BDK ;
 S OK=1 Q:'$D(KLOSTP("CD"))!'$D(KLOSTP("N"))
 I $D(@$$^W4GL("KLF")@(STRING,"KP",N,KLOSTP("CD"),KLOSTP("N"))) S OK=0 Q
 S N1=$O(@$$^W4GL("KLF")@(STRING,"KP",N,""))
 I N1'="" S N2=$O(@$$^W4GL("KLF")@(STRING,"KP",N,N1,"")) I N2'="" S S=^(N2)
 Q
 ;
CBH(LKH,DT,PR) ;-- ITRA LEFI HESBONIOT & KABALOT
 ;-- PR=1 - LAKAHAT BE HESHBON TASHLUMIM HABAIM
 ;   KLOSTP("CD") & KLOSTP("N") - SUG & NOM DOC PRI KOT NADO PREKR HISHUV
 ;-----------------------------------------------------------------------
 N D,DOC,NOM,HOV,END S HOV=0,END=0
 ;
 I $D(@$$^W4GL("KLPTCH")@(LKH))#2 S HOV=HOV+$P(^(LKH),"*")-$P(^(LKH),"*",2) ;-- PTIHA
 ;
 S D="" F  S D=$O(@$$^W4GL("KLF")@(LKH,"KP",D)) Q:D=""  D  Q:END
 .N DTK S DTK=$$DT(D)
 .I '$G(PR),DTK>DT Q
 .I '$G(PR),'$D(KLOSTP("CD"))!'$G(KLOSTP("N")),$D(KLOSTCP("<")),DTK'<DT Q
 .S DOC="" F  S DOC=$O(@$$^W4GL("KLF")@(LKH,"KP",D,DOC)) Q:DOC=""  D  Q:END
 ..S NOM="" F  S NOM=$O(@$$^W4GL("KLF")@(LKH,"KP",D,DOC,NOM)) Q:NOM=""  D  Q:END
 ...I '$G(PR),$D(KLOSTP("CD")),$G(KLOSTP("N")),DOC=KLOSTP("CD"),NOM=KLOSTP("N"),DTK'<DT S END=1 Q
 ...S A=$G(^(NOM)) I DOC="CB" D  Q
 ....S HOV=HOV-A
 ....S LASTPAYMDATE=$ZD(DTK,"DD.MM.YY")
 ....S LASTPAYMSUM=A
 ...
 ...I $G(PR)=1,DOC="H"!(DOC="TZ"),DTK>DT Q
 ...I DOC="H",$P(A,"\",2) S HOV=HOV+$P(A,"\",2) Q  ;-- JAD
 ...I DOC="H",$P(A,"\",3) S HOV=HOV+$P(A,"\",3) Q  ;-- OT
 ...I DOC="TZ",A S HOV=HOV-A Q
 ...I DOC="HZ",$D(KLOSTP("HZ")),$P(A,"\",2),'$P(A,"\") D
 ....I $D(@$$^W4GL("P1HL2")@(LKH,NOM))!$D(@$$^W4GL("P1HL3")@(LKH,NOM)) D  Q
 .....S HOV=HOV+$P(A,"\",2)
 Q HOV
 ;
DB(NOM,SUM,HOV) Q
 ;
DT(DAT) ;
 Q $$DT^W4DTL(DAT)
