%L1TIP(%CM) ; [ 01.07.00  5:31 PM ] [ 10/18/2000  9:53 PM ] [ 04/27/99 12:31 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%CM) D ^%L1C
 X %chista U $P:(NOECHO:NOWRAP)
 S X1=18,X2=64,Y1=6,Y2=18
 S %SAY=" ... zrci m`d ++"_(Y1-2)_","_(X2-12)_",HH,I" X %XMSG
 S N=$G(^L1TIP(%CM)),%BS=0 F  S N=$O(^L1TIP(%CM,N)) S:N="" N=$O(^L1TIP(%CM,N))  D  Q:%BS
 .S %L1RBCL="" D ^%L1RBUA
 .K SSS F I=1:1 Q:'$D(^L1TIP(%CM,N,I))  K %CHAST S %FRAZA=^(I),%DLG=X2-X1-2 D DELG^%L1SCPC D
 ..F J=1:1 Q:'$D(%CHAST(1,J))  S SSS($O(SSS(""),-1)+1)=%CHAST(1,J)
 .F I=1:1 Q:'$D(SSS(I))  S %XX=X1,%YY=Y1+I-1 X %POSIC W %HBR,SSS(I)
 .S %GET="<ESC> - z`vl , <PGUP> - mcew jqn ,<ENTER> - jiyndl ++"_(Y2+1)_","_(X2+3)_",HH#++1,E,I" D ^%L1GET I ($G(%TO)="END") S %BS=1,^L1TIP(%CM)=$G(N)
 .I %TO="PGUP" S N=$O(^L1TIP(%CM,N),-1) S:N="" N=$O(^L1TIP(%CM,N),-1) S N=$O(^L1TIP(%CM,N),-1)
 Q
VV ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S %CM="MS"
VV1 X %chista I %CM="MTK" D  Q:%S=""  G:%S="<" VV1  S TIP=%S
 .S %S="" S %GET=" : xven xtqn ++3,70,HH#"_$G(MTKN)_"++5,E,I++++<F8> - mipekzn zbvd, <F7> mihixt zbvd++^PAR\\\\VP\/**" D ^%L1GET
 .I %TO="END" D  S %S="" Q
 ..S %GET="<F9> - mipekzn qitcdl" D N^%L1GET S:%TO="F9" %S=99 Q:%S'=99
 ..N N S N="" F  S N=$O(^L1TIP("MTK",N)) Q:N=""  D
 ...S MZR=N,MZR1=$G(^L1TIP("MTK",N))
 ...N I,N1 S I=0,N1="" F  S N1=$O(^L1TIP("MTK",N,N1)) Q:N1=""  D
 ....S I=I+1,^TEMP($P,I)=^(N1)
 ...S %SCRN="P1MTK"
 ...D ^%L1SCPC
 .;
 .I %TO="F8" K %L1 D HZGMTK Q
 .;
 .I %S,'$D(^L1TIP("MTK",%S)) D
 ..S MTKN=%S N %S
 ..K %Q S %Q("X")=24,%Q("Y")=5,%Q("Z")="xg` xvenn oekzn wizrdl " D ^%S2ASK
 ..Q:'YES
ZM ..S %GET=" : dwzrdl xven xtqn ++7,70,HH#++5,E,I++++<F8> - mipekzn zbvd" D ^%L1GET
 ..I %TO="F8" K %L1 S %L1("BE")=9 D HZGMTK
 ..Q:'%S  I '$D(^L1TIP(%CM,%S)) S %SAY=" ! miiw `l oekzn " X %XMSGV(1) G ZM
 ..I %S S MAC1="^L1TIP(%CM,%S)",MAC2="^L1TIP(%CM,MTKN)" D ^%S1GC1
 ..S %S="<"
 ;
 I %CM="MS" S %GET=" : tih xtqn ++3,70,HH#++3,E,I++++++^L1TIP(%CM)\\\\V" D ^%L1GET S TIP=%S I %TO="END" S %S=""
 Q:%S=""
 K ^S000($P)
 D RTI(TIP)
 K U,R,L,Y1,X1,U1,SAVE S %RMAX=79,%PRHBR=1,RL=79
 D ^%S2ERG1 ;;S %GETIN="k" S %GET=" ? xenyl" D N^%L1GET I %S'="k" K ^S000($P) G VV1
ZO S %GETIN=1,%GET=" 0 - "_$S(%CM="MTK":"oekzn",%CM="MS":"tih",1:"")_" lhal , 2 - xenyl `l , 1 - miepiy xenyl " D N^%L1GET
 I %TO="END" G ZO
 I %S=0 D IS^%L1GET G:'YES ZO K ^L1TIP(%CM,TIP) G VV1
 I %S=2 K ^S000($P) G VV1
 I %S'=1 W *7 G ZO
 I %CM="MTK" S SHEM=$P($G(^PAR(TIP)),"**") G SV
 S %GET=": my++20,70,HH#"_$G(^L1TIP(%CM,TIP))_"++22,H,I" D ^%L1GET
 S SHEM=%S
SV K ^L1TIP(%CM,TIP) F I=1:1 Q:'$D(^S000($P,I))  S ^L1TIP(%CM,TIP,I)=^S000($P,I),^L1TIP(%CM,TIP,I,"%TOP")=$G(^S000($P,I,"%TOP"))
 S ^L1TIP(%CM,TIP)=SHEM
 G VV1
RTI(TIP) K ^S000($P)
 Q:$G(TIP)=""
 N I,II
 F I=1:1 Q:'$D(^L1TIP(%CM,TIP,I))  D:'+$G(^L1TIP(%CM,TIP,I,"%TOP"))  S ^S000($P,I)=^L1TIP(%CM,TIP,I),^S000($P,I,"%TOP")=$G(^L1TIP(%CM,TIP,I,"%TOP"))
 .S SS=^L1TIP(%CM,TIP,I) F II=1:1:$L(SS) Q:$E(SS,II)'=" "
 .S ^L1TIP(%CM,TIP,I,"%TOP")=II-($E(SS,II)'=" ")
 Q
HZGMTK ;
 S MAC="^L1TIP(%CM)",%L1("EU")=2,%L1("BE")=6
 D ^%L1NU I FLAG'="" S %S="<" Q
 S %S=INDEX
 Q
