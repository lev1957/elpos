%S1SRV ; [ 25.02.05 13:11 ] [ 27.08.04 18:49 ] [ 09.08.04 09:56 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
BG X %chista K ^TMPS111($J)
 D KOT
 S ^TMPS111($J,1)=$J("",SM)_KAV
 S ^TMPS111($J,2)=$J("",SM)_KOT
 S ^TMPS111($J,3)=$J("",SM)_KAV
 D STR1
 S ^TMPS111($J,4)=$J("",SM)_STR1
 S ^TMPS111($J,5)=""
 D STR2
 S ^TMPS111($J,6)=$J("",SM)_STR2
 W !
 ZSY "uptime" X %XCL
 W !
 F I=1:1:6 W !,^TMPS111($J,I)
 R *A:10 Q:A=13!(A=25)  G BG
 Q
KOT ;
 S KOT=" SERVER "
 S J=0 K MP
 S MP(0)=80
 S N="" F  S N=$O(^[%L3GLD]devi2(N)) Q:N=""  I $E(N,1,2)="ws",J<6 D
 .S L=$L(^(N),"/")
 .S J=J+1,KOT=" "_$J(N,5)_" "_$J($P(^(N),"/",L-1,L),5)_" |"_KOT
 .S MP(J)=MP(J-1)-12
 S SM=80-$L(KOT)\2
 I SM<0 S SM=0
 S KAV=$TR($J("",$L(KOT))," ","-")
 Q
STR1 ;
 S STR1=""
 K MD
 S N="",J=0 F  S N=$O(^[%L3GLD]devi2(N)) Q:N=""  I $E(N,1,2)="ws",J<6 D
 .S J=J+1
 .I $D(^CRDTCHT(N)) S MD(J)=$J($P(^(N),"\",2),5)_" "_$$T^%L1TIME(+$E(^(N),6,10)+$G(^SYNCTIME(N,"SMT")))_" "_$$SIMAN($E(^CRDTCHT(N),1,5)_","_+$E(^(N),6,10),N)
 .I '$D(^CRDTCHT(N)) S MD(J)=$J("",6)_"-"_$J("",6)
 F J=1:1 Q:'$D(MD(J))  S STR1=MD(J)_" "_STR1
 S STR1=STR1_" TOUCH"
 Q
STR2 ;
 S STR2=""
 K MD
 S N="",J=0 F  S N=$O(^[%L3GLD]devi2(N)) Q:N=""  I $E(N,1,2)="ws",J<6 D
 .S J=J+1
 .I $D(^P1VIDEO(N)) D
 ..S MD(J)=$S($D(^P1VIDEO(N,"$J")):$J(^("$J"),5),1:$J("",5))
 ..S MD(J)=MD(J)_" "_$S($D(^P1VIDEO(N,"TIME")):$J($$T^%L1TIME($P(^("TIME"),",",2)+$G(^SYNCTIME(N,"SMT"))),5),1:$J("",5))
 ..S MD(J)=MD(J)_" "_$$SIMAN($G(^P1VIDEO(N,"TIME")),N)
 .
 .I '$D(^CRDTCHT(N)) S MD(J)=$J("",6)_"-"_$J("",6)
 F J=1:1 Q:'$D(MD(J))  S STR2=MD(J)_" "_STR2
 S STR2=STR2_" VIDEO"
 Q
SIMAN(H,POS) ;
 I $P(H,",")-$G(^SYNCTIME(POS,"SMD"))'=+$H Q "-"
 I $P($H,",",2)-$G(^SYNCTIME(POS,"SMT"))-$P(H,",",2)>20 Q "-"
 I $P($H,",",2)-$G(^SYNCTIME(POS,"SMT"))-$P(H,",",2)<-20 Q "-"
 Q "+"
