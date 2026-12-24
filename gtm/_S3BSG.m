%S3BSG ;  [ 17.04.01  9:35 AM ] [ 04/03/98  7:54 AM ] [ 10/01/92  9:35 PM ]
 N %ECHO,%BE S %MSCH="$P(^(%ST),%R,%SCH)" G BEGROU
 ;-
DELAY I %OPT=65 F X=1:1:200
 Q
BEGGR ;
 I %SCH'>%KOLR,(%SCH'<1),MPOZ(%SCH)<80,%STR<25 S %XX=MPOZ(%SCH),%YY=%STR X %POSIC Q
 Q
PNS W %vverxe,%chists,"--LINE:",%ST S %OLDS=$S($D(^(%ST)):^(%ST),1:"") D BEGGR
 Q
STROKA ;
 W *13,%chists I $D(^(%ST)) F JJ=1:1:%KOLR Q:JJ>$L(^(%ST),%R)  I $P(^(%ST),%R,JJ)'="" S %XX=MPOZ(JJ),%YY=%STR X %POSIC W $P(^(%ST),%R,JJ)
 Q
NAZAD ;
 I %SCH>1 S %SCH=%SCH-1 D BEGGR
 Q
VPERED ;
 I %SCH<%KOLR S %SCH=%SCH+1 D BEGGR
 Q
VVERX ;
 I %ST=1 S %ST=0 W *13,%chists D VSTAV^%S3BSG1 Q
 S $P(^(%ST),%R,%SCH)=%S,%ST=%ST-1,%SCH=1,%S=$S($D(^(%ST)):$P(^(%ST),%R,%SCH),1:"") I %STR>1 S %STR=%STR-1 D PNS Q
 I %STR=1 D P S %SCH=1 D PNS
 Q
VNIZ ;
 S:%SCH'>%KOLR $P(^(%ST),%R,%SCH)=%S
 S %ST=%ST+1,%SCH=1,%S=$S($D(^(%ST)):$P(^(%ST),%R,%SCH),1:"")
 I %STR<23 S %STR=%STR+1 D PNS Q
 I %STR'<23 W ! D STROKA S %SCH=1 D PNS
 Q
VVERXE ;
 I %ST>%STR S %ST=%ST-%STR+1,%STR=1,%SCH=1 D PNS Q
 I %ST'>%STR  S %STR=%STR-%ST+1,%ST=1,%SCH=1 D PNS
 Q
 ;-
VVOD S %FLL=1,%FLV=1
 I %C>31&(%C<127) S %S=$C(%C)_$E(%S,2,$L(%S))
 S %LS=$S($D(MDLIN(%SCH,1)):MDLIN(%SCH,1),1:255) S:$D(MSIMB(%SCH))#10 CIST=MSIMB(%SCH)
 I $D(CIST)&(%C>31)&(%C<127) S %FLV=0 Q
 ;
VIZ ;
 I '$D(%LS) S %LS=8
 D ^%ZMSL
ENDCYC I $D(MDLIN(%SCH,2)) I ($L(%S)<%LS)&(MDLIN(%SCH,2)=1) W *7,%vverxe,"***FORMAT*** !" D BEGGR S %FL=0 G VIZ
 S $P(^(%ST),%R,%SCH)=%S S %SCH=%SCH+1
 Q
 ;-
BEGROU ;
 S %SCH=1,%ST=1,%PRFIN=0 K CIST S:'$D(%STR) %STR=1 D PSHAP
 I '$D(MPOZ) F I=1:1:8 S MPOZ(I)=I*10-9
 I $D(MDLIN)<10 F I=1:1:8 S MDLIN(I,1)=9
 F I=1:1 Q:'$D(MPOZ(I))
 S %KOLR=I-1 I '$D(%R) S %R="\"
 S:'$D(^MOTV($J,%ST)) ^(%ST)="" D BEGGR,P
 S %SCH=1,%ST=1 D PNS
CVV ;
 K %TO S %S=$S($D(^(%ST)):$P(^(%ST),%R,%SCH),1:"")
OBRVV ;
 S %D=0  R *%C I %C=13 S %SCH=%SCH+1 G ENDOBR
 I %C>31,%C<127 G M
 I %C=%DEL S %S=$E(%S,2,255),%FL=1 G M2
 I %C=27 R *%C1:0 D DELAY D:%C1<0 NAZAD G:%C1<0 ENDOBR R *%C2:0 S %D=%C1_%C2 D:$T(@%UPRCOD(%D))'="" @%UPRCOD(%D) G CVV
 I %C=0 D DELAY R *%C1:0 D DELAY R *%C2:0 I %C1>0 S %D="0"_%C1 D:$T(@%UPRCOD(%D))'="" @%UPRCOD(%D) G CVV
 I %C=9!(%C=25) S %PRFIN=1 G ENDOBR
 I %C=30 D LNAZAD^%S3BSG1 G CVV
 I %C=14 D LVPERED^%S3BSG1 G CVV
 I %C=16 S RAZD=%R D PEREST^%S3BSG1 G CVV
 I %C=4 S ^(%ST)=$P(^(%ST),%R,1,%SCH-1) S:%SCH>1 %SCH=%SCH-1 D STROKA,BEGGR G CVV
 I %C=20 F I=1:1:23-%STR Q:'$D(^(%ST+I))  ;  W %vniz
 I  S %STR=%STR+I-'$D(^(%ST+I)),%ST=%ST+I-'$D(^(%ST+I)),%SCH=1 D PNS G CVV ;          *** ‚ˆ‡ Š.
 I %C=21!(%C=22) D VSTAV^%S3BSG1:%C=22,UDAL^%S3BSG1:%C=21 G CVV
 I %C=26 D ZAP^%S3BSG1 G CVV
 I %C=18 D REST^%S3BSG1 G CVV
 I %C=27 S %PRFIN=1 G ENDOBR
 G:%C'>31 CVV
M S %FLL=1,%I=1
 I %C>31&(%C<127) S %A=$C(%C)
M2 S %LS=$S($D(MDLIN(%SCH,1)):MDLIN(%SCH,1),1:255)
 S:$D(MSIMB(%SCH))#10 CIST=MSIMB(%SCH)
 S %L=$L(%S) D VIZ
ENDOBR I %PRFIN S %XX=0,%YY=23 X %POSIC W ! G END
 I $G(%TO)="UP" S %S=$S($D(^(%ST)):$P(^(%ST),%R,%SCH),1:"") D VVERX G CVV
 I $G(%TO)="DW" S %S=$S($D(^(%ST)):$P(^(%ST),%R,%SCH),1:"") D VNIZ G CVV
 D:%SCH>%KOLR VNIZ D BEGGR G CVV
END K %SCH,CIST,%FL,%LS,%C,%D,%REG,%KOLR,%I,%I1,%J
 S %CL0=44 X %XCL
 Q  ;
 ;-
PRAVO G M
PGUP D LNAZAD^%S3BSG1 Q
PGDN D LVPERED^%S3BSG1 Q
ADDL D VSTAV^%S3BSG1 Q
DELL D UDAL^%S3BSG1 Q
SOOB W %vverxe s %pn=3 w %pravon,*7,TXT X %XCL D BEGGR
 Q
STR1 W %vverxe s %pn=3 X %pravon W *7
 Q
CHISTE D STR1  W " HOW MATH OF LINES DELETE ? <ALL> " R %COLUD X %XCL
 I %COLUD=0 D BEGGR Q
 I %COLUD="" S ^(%ST)=$P(^(%ST),%R,1,%SCH-1) F I=%ST+1:1 Q:'$D(^(I))  K ^(I)
 I %COLUD="" D BEGGR,P,PNS Q
 I %COLUD'?1N.N W *7,"   *** ERROR !" H 2 G CHISTE
 X "F I=%ST:1 Q:'$D(^(I+%COLUD))  S ^(I)=^(I+%COLUD) K ^(I+%COLUD)" S %SCH=1 D BEGGR,P,PNS
 Q
SBROS D SBROS^%S3BSG1 Q
P ;
 W *13 X %chiste F I=0:1:23-%STR Q:'$D(^(%ST+I))  D P1
 Q
P1 F JJ=1:1:%KOLR Q:JJ>$L(^(%ST+I),%R)  I $P(^(%ST+I),%R,JJ)'="" S %XX=MPOZ(JJ),%YY=%STR+I X %POSIC W $P(^(%ST+I),%R,JJ)
 Q
PSHAP G:$D(S1BDC) PSHAP1 G:'$D(KOD) EPS G:KOD="" EPS G:'$D(^SHP(KOD,1))#10 EPS
 W # F %STR=1:1 Q:'$D(^(%STR))  Q:$E(^(%STR))="R"  W !,^(%STR)
 I '$D(^(%STR)),$D(^(%STR-2)),^(%STR-2)[":",$D(MPOZ)<10 S MPOZ(0)=0 F I=1:1 S MPOZ(I)=$F(^(%STR-2),":",MPOZ(I-1)) Q:MPOZ(I)=0  S:I>1&('$D(MDLIN(I-1,1))) MDLIN(I-1,1)=MPOZ(I)-MPOZ(I-1)-1
 I  K MPOZ(I),MPOZ(I-1),MPOZ(0) F I=1:1 Q:'$D(MPOZ(I))  S MPOZ(I)=MPOZ(I)-1
 G EPS
PSHAP1 K MPOZ(0) S PZ=0 D @$S($D(KOD):"APAK+1^L1PAK",1:"APAK^L1PAK")
 I PZ D ^L1777 G PSHAP1
 G:'$D(^SHP(KOD,1))#10 EPS
 W # F %STR=1:1 Q:'$D(^(%STR))  Q:$E(^(%STR))="R"  W !,^(%STR)
 I '$D(^(%STR)),$D(^(%STR-2)),^(%STR-2)[":",$D(MPOZ)<10 S MPOZ(0)=0 F I=1:1 S MPOZ(I)=$F(^(%STR-2),":",MPOZ(I-1)) Q:MPOZ(I)=0  S:I>1&('$D(MDLIN(I-1,1))) MDLIN(I-1,1)=MPOZ(I)-MPOZ(I-1)-1
 I  K MPOZ(I),MPOZ(I-1),MPOZ(0) F I=1:1 Q:'$D(MPOZ(I))  S MPOZ(I)=MPOZ(I)-1 Q
 I '$D(^(%STR)),$D(^(%STR-2)),^(%STR-2)["!",$D(MPOZ)<10 S MPOZ(0)=0 F I=1:1 S MPOZ(I)=$F(^(%STR-2),"!",MPOZ(I-1)) Q:MPOZ(I)=0  S:I>1&('$D(MDLIN(I-1,1))) MDLIN(I-1,1)=MPOZ(I)-MPOZ(I-1)-1
 I  K MPOZ(I),MPOZ(I-1),MPOZ(0) F I=1:1 Q:'$D(MPOZ(I))  S MPOZ(I)=MPOZ(I)-1
EPS X %XCL Q
