%S3BSG1 ; [ 10/01/92  8:04 PM ]
VSTAV Q:%STR=23  F %LASTI=1:1 Q:'$D(^(%LASTI))
 S %LASTI=%LASTI-1
 F I=%LASTI:-1:%ST+1 S ^(I+1)=^(I)
 S %ST=%ST+1 S:%ST>1 %STR=%STR+1 S ^(%ST)="",%SCH=1 W %vniz D P,PNS^%S3BSG
 Q
UDAL F I=%ST:1 Q:'$D(^(I+1))  S ^(I)=^(I+1)
 K ^(I) D P S %SCH=1 D PNS^%S3BSG
 Q
SBROS S ^(%ST)=%OLDS D STROKA^%S3BSG,BEGGR^%S3BSG
 Q
LNAZAD Q:%ST'>%STR  S %ST=%ST-%STR-19 S:%ST<0 %ST=1 S %SCH=1,%STR=1 D:%ST=1 PSHAP^%S3BSG S %V=^MOTV($J,1) D BEGGR^%S3BSG,P,PNS^%S3BSG
 Q
LVPERED I %ST'<%STR Q:'$D(^(%ST-%STR+21))  S %ST=%ST+21-%STR,%STR=1,%SCH=1 D BEGGR^%S3BSG,P,PNS^%S3BSG Q
 I %ST<%STR Q:'$D(^(21-%STR+%ST))  S %ST=21-%STR+%ST,%STR=1,%SCH=1 D BEGGR^%S3BSG,P,PNS^%S3BSG
 Q
ZAP K %Z W %vverxe,%chists,"   HOW MATH LINE TO SAVE ? <1> "
 R %COLS S:%COLS="" %COLS=1 I %COLS'?1N.N W *7,"   *** Ž˜ˆŠ€ !" G ZAP
 F J=1:1:%COLS Q:'$D(^(%ST+J-1))  S %Z(J)=^(%ST+J-1)
 S %Z=J-'$D(^(%ST+J-1))  D PNS^%S3BSG
 Q
REST I $D(%Z)'=11 S TXT="HASN'T ARRAY !" D SOOB^%S3BSG Q
 I %Z'?1N.N!(%Z'>0) S TXT="ARRAY ISN'T GOOD !" D SOOB^%S3BSG Q
 F J=%ST:1 Q:'$D(^(J))
 F J=J+%Z-1:-1:%ST+%Z+1 S ^(J)=^(J-%Z)
 F J=1:1:%Z S ^(%ST+J)=%Z(J)
 D P,PNS^%S3BSG
 Q
SOOB W %vverxe,%chists,!,%vverx,?5,*7,TXT D BEGGR
 Q
STR1 W %vverxe,%chists,!,%vverx,?5
 Q
P ;
 W *13 X %chiste F I=0:1:23-%STR Q:'$D(^(%ST+I))  D P1
 Q
P1 F JJ=1:1:%KOLR Q:JJ>$L(^(%ST+I),%R)  I $P(^(%ST+I),%R,JJ)'="" S %XX=MPOZ(JJ),%YY=%STR+I X %POSIC W $P(^(%ST+I),%R,JJ)
 Q
PSHAP Q:'$D(KOD)  Q:'$D(^SHP(KOD,1))#10
 W # F %STR=1:1 Q:'$D(^(%STR))  Q:$E(^(%STR))="R"  W !,^(%STR)
 I '$D(^(%STR)),$D(^(%STR-2)),^(%STR-2)[":",$D(MPOZ)<10 S MPOZ(0)=0 F I=1:1 S MPOZ(I)=$F(^(%STR-2),":",MPOZ(I-1)) Q:MPOZ(I)=0  S:I>1&('$D(MDLIN(I-1,1))) MDLIN(I-1,1)=MPOZ(I)-MPOZ(I-1)-1
 I  K MPOZ(I),MPOZ(I-1),MPOZ(0) F I=1:1 Q:'$D(MPOZ(I))  S MPOZ(I)=MPOZ(I)-1
 Q
PEREST ;
 S NEWROU="%S3BSG1" S NEWNEW="GRAF,LINE,NGRAF,NG,LINE1" X XNEW1
 S ERP=0 I $D(^MOTV($J,1))
 W %vverxe,%chists R " GRAF NUMBER  > ",NGRAF I NGRAF="" G EPER
 K NG F I=1:1:$L(NGRAF,",") S NG(I)=$P(NGRAF,",",I) I NG(I)'?1N,NG(I)'?2N,'$D(MPOZ(NG(I))) S ERP=1
 I ERP W *7,"   ???" G PEREST
 F I=1:1 Q:'$D(^(I))  S LINE=^(I),LINE1="" D PE1 G PER1
PE1 F J=1:1 Q:'$D(NG(J))  S GRAF=$P(LINE,RAZD,NG(J)) S LINE1=LINE1_GRAF_RAZD
 S ^(I)=LINE1 K LINE
 S NEWROU="%S3BSG1" X XNEW2
 Q
PER1 S %ST=%ST-%STR+1,%STR=1,%SCH=1 S:%ST<0 %ST=1
 D PSHAP^%S3BSG S %V=^MOTV($J,1)
 D BEGGR^%S3BSG,P,PNS^%S3BSG,BEGGR^%S3BSG
EPER
 Q
