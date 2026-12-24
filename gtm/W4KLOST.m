W4KLOST ; [ 28.03.24 15:15 ] [ 19.09.21 08:30 ] [ 05.11.20 16:35 ] 
 ;-------- HISHUV ITROT LEFI HAZMANOT
 ; INPUT: STRING, DAT0 , DAT2 ( DAT0 - DATA, NA KOT TREB. ITRA,DAT2 - TODAY)
 ; OUTPUT: ITRA0 - SOF JOM DAT0
 ;         ITRA1 - THILAT JOM DAT2 - TASHLUMIM HABAIM
 ;
 N (JB,%ARG,%REM,STRING,DAT0,DAT2,ITRA0,ITRA1)
 S KLOSTP("HZ")="" S (ITRA0,ITRA1)=0
 I $G(DAT0) S ITRA0=$$CBH(STRING,$$^%L1DC(DAT0,4),$G(KLOSTP("PR")))
 I $G(DAT2) S ITRA1=$$CBH(STRING,$$^%L1DC(DAT2,4),1)
 K KLOSTP("HZ")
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
 S (LASTPAYMDATE,LASTPAYMSUM)="&nbsp;"
 I $G(LKH)="" Q ""
 ;
 S DT=$$^%L1DC(DT,3)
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
 ....I $G(%ARG("CBAD")),DTK>$$^%L1DC($G(%ARG("CBAD")),3) Q
 ....S HOV=HOV-A
 ....D DEB(DOC,NOM,A,HOV)
 ....S LASTPAYMDATE=$ZD(DTK,"DD.MM.YY")
 ....S LASTPAYMSUM=A
 ...
 ...I $G(PR)=1,DOC="H"!(DOC="TZ"),DTK>DT Q
 ...I $G(PR)=2,DOC="H",DTK>DT Q
 ...I DOC="H",$P(A,"\",2) S HOV=HOV+$P(A,"\",2) D DEB(DOC,NOM,$P(A,"\",2),HOV) Q  ;-- JAD
 ...I DOC="H",$P(A,"\",3) S HOV=HOV+$P(A,"\",3) D DEB(DOC,NOM,$P(A,"\",3),HOV) Q  ;-- OT
 ...I DOC="TZ" S HOV=HOV-$S($P(A,"\",3):$P(A,"\",3),1:A) D DEB(DOC,NOM,A,HOV) Q
 ...I DOC="HZ",$D(KLOSTP("HZ")),$P(A,"\",2),'$P(A,"\") D
 ....I $D(@$$^W4GL("P1HL2")@(LKH,NOM))!$D(@$$^W4GL("P1HL3")@(LKH,NOM)) D  Q
 .....S HOV=HOV+$P(A,"\",2) D DEB(DOC,NOM,$P(A,"\",2),HOV)
 ....I $D(@$$^W4GL("P1HL4")@(LKH,NOM)) D  Q
 .....S HOV=HOV+$P(A,"\",2) D DEB(DOC,NOM,+$P(A,"\",2),HOV)
 Q HOV
 ;
DEB(DOC,NOM,SUM,HOV) ;
 ;;W "DOC="_DOC_"  NOM="_NOM_"  SUM="_SUM_"  HOV="_HOV,!
 Q
 ;
DT(DAT) ;
 Q $$DT^W4DTL(DAT)
 ;
HOVHZ(LKH,D1,D2) ;
 N (JB,%ARG,%REM,LKH,D1,D2)
 S END=0,HOV=0
 S D="" F  S D=$O(^KLF(LKH,"KP",D)) Q:D=""  D  Q:END
 .I D'?12N Q
 .S DT=$$^%L1DC($E(D,3,8),4) I DT>D2 S END=1 Q
 .I DT'<D1 D
 ..S NOM="" F  S NOM=$O(^KLF(LKH,"KP",D,"HZ",NOM)) Q:NOM=""  I NOM D
 ...S HOV=HOV+$P($G(^(NOM)),"\",2)
 Q HOV
 ;
HOVHZH(LKH,D1,D2) ;
 N (JB,%ARG,%REM,LKH,D1,D2)
 S HOV=0
 F D=D1:1:D2 D
 .S N="" F  S N=$O(@$$^W4ORD@(N)) Q:N=""  D
 ..I '$D(@$$^W4ORD@(N,"CB","ASR")) Q 
 ..S N1="" F  S N1=$O(@$$^W4ORD@(N,"CB","ASR",N1)) Q:N1=""  I N1 D
 ...S A=$G(^(N1))
 ...S LK=$P(A,"*") Q:$TR(LK,"-","")'=$TR(LKH,"-","")
 ...S HOV=HOV+$P(A,"*",4)
 Q HOV
 
 
