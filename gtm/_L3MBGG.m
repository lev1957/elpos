%L3MBGG ; [ 12.03.09 13:05 ] [ 12.02.07 14:15 ] [ 30.12.03 12:19 ]
 I $P(%MBG("FNC"),"\",J)[%TO&(%TO'="") Q
 N SHGG,COLGG S SHGG=SH,COLGG=COLG S JOLD=J
 N FILE,SH,SCH,YOLD,XOLD,SHOLD,SCHOLD,Y000,%YYYY,%XX,%YY
 N X1,X2,Y1,Y2,%L1SCS,COLS,STRING,%RZDF,%GGSOLD
 S %L1SCS="" K %PL
 S (STRING,%GGSOLD)=%S,FILE=$P(%MBG("GLOB"),"\",J)
 S:$E(FILE)'="^" FILE="^"_FILE I FILE["(" S %SC("ST")="" G END
 S %RZDF=$P(%MBG("RZDF"),"\/",J)
 S FILE(1)=$P(%MBG("D"),"\",J),FILE(2)=$P(%MBG("NLN"),"\",J),FILE(3)=$P(%MBG("TOPB"),"\",J)
 S:FILE(1)="" FILE(1)=8 S:FILE(2)="" FILE(2)=30 S:FILE(3)="" FILE(3)=8
 I $G(%TO)="F6"!($G(%TO)="F7")!((%GGSOLD="*")!(%GGSOLD="?")&($G(%TO)="")) D SAVE D  D REST G END
 .S FLAG=""
 .S:STRING="*"&($G(%TO)="") %TO="F7",%GGSOLD="" S:STRING="?"&($G(%TO)="") %TO="F6",%GGSOLD=""
 .D @$S($G(%TO)="F7":"DAFUS^%L3MBGS",1:"POISK^%L3MBGS") I $G(FLAG)'=""!'$D(STRING) S %SC("ST")="" Q
 .S (@$P(%MBG("O"),"\",JOLD),%GGSOLD)=STRING D VRB
 I @$P(%MBG("O"),"\",J)="",$P(%MBG("NEW"),"\",J)="Y",$P(%MBG("FNC"),"\",J)'[%TO!(%TO="") S %SC("ER")="" G END
 I @$P(%MBG("O"),"\",J)="",$P(%MBG("NEW"),"\",J)="Y" G END
 I @$P(%MBG("O"),"\",J)="",$P(%MBG("VRB"),"\",J)?1U.E S @$P(%MBG("VRB"),"\",J)="" G END
 ;
 I @$P(%MBG("O"),"\",J)'="",@$P(%MBG("O"),"\",J)'=0 D  G:$D(%SC("ER"))!$D(%SC("ST")) END D VRB G END
 .I '($D(@(FILE_"(STRING)")))#2 D  Q
 ..I $P(%MBG("CREAT"),"\",J)?.P,$P(%MBG("CHECK"),"\",J)'?.P S %SC("ER")="" Q
 ..I $P(%MBG("CREAT"),"\",J)?.P,$P(%MBG("CHECK"),"\",J)?.P Q
 ..K %L1GET S %GET="<F9> - miwdl . miiw `l" D N^%L1GET S:%TO="F9" %S=99 I %S'=99 D  Q
 ...I $P(%MBG("NEW"),"\",J)="Y" S %SC("ER")="" Q
 ...S %SC("ST")="" D VRB Q
 ..N GLOB,%PROG,RZD,NSNAME,TB,DL,SG
 ..S GLOB=$P($E(FILE,2,20),"(") S %SC("ST")="" I $D(^TABLs(GLOB)) D SAVE D  D REST Q
 ...I $G(%SCRN)'="",$D(^TABLs(GLOB,"PROG",%SCRN)) S %PROG=^(%SCRN) N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%PROG,STRING,GLOB) D ^%L1C S:$G(^TABLs(GLOB,"KEY"))?."%"1U.E @^("KEY")=$G(STRING) D PROGSET,@%PROG Q
 ...I $D(^TABLs(GLOB,"PROG")) D  Q
 ....S %PROG=^("PROG") ;;N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%PROG,STRING,GLOB) D ^%L1C S:$G(^TABLs(GLOB,"KEY"))?."%"1U.E @^("KEY")=$G(STRING) D PROGSET,@%PROG Q
 ....I $D(^TABLs(GLOB,"UCI")) S %PROG=%PROG_"["_^("UCI")_"]"
 ....S:$G(^TABLs(GLOB,"KEY"))?."%"1U.E @^("KEY")=$G(STRING)
 ....D ^%L1CALL(%PROG,$G(%SCRN),$G(^TABLs(GLOB,"KEY")))
 ...N FILE D I^%L1TABL
 ..D SAVE S NSNAME=$P(%MBG("NS"),"\",J) D ^%L1SCS D REST I $G(%TO)="END" S %SC("ST")="" Q
 ..S (@$P(%MBG("O"),"\",JOLD),%GGSOLD)=STRING
END S J=JOLD S %TO="",%S=%GGSOLD
 Q
PROGSET ;
 S %PROG("STRING")=$G(STRING)
 Q
SAVE D:'$D(%TYPCRT) ^%L1C I %TYPCRT="PC" D GET^%VIDEO("olds",0,1,80,25,2) Q
 I $E(%TYPCRT,1,3)="VT5",'$D(%NOVIDEO) W $C(27,91),";;;;;;;2$v" S %SC("TO")="PL" Q
 Q
REST D:'$D(%TYPCRT) ^%L1C ;
 I %TYPCRT="PC",'$L($G(%SCRN)) D PUT^%VIDEO("olds",0,1,80,25,2) K olds S %SC("TO")="PL" Q
 I $E(%TYPCRT,1,3)="VT5",'$D(%NOVIDEO) W $C(27,91),";;;;2;;;$v" S %SC("TO")="PL" Q
 I $L($G(%RESTPRG)) X %RESTPRG Q
 I $L($G(%SCRN)) N J,STRING,FILE,%SCNC K %L1SCBEG D A^%L1SC
 Q
VRB ;
 Q:$D(%SC("ER"))!($G(%SC("ST"))="ER")
 Q:$P(%MBG("VRB"),"\",J)'?1U.E
 I @$P(%MBG("O"),"\",J)="" S @$P(%MBG("VRB"),"\",J)="" Q
 N VRB S VRB=$G(@(FILE_"(STRING)")) I %RZDF'="" S VRB=$P(VRB,%RZDF)
 S @$P(%MBG("VRB"),"\",J)=VRB
 I '$D(%SC("ER")),$G(%SC("ST"))'="ER" F JJ=1:1:COLGG S $P(@(%REFH1_"SHGG)"),RZD,JJ)=$G(@$P(%MBG("O"),"\",JJ))
 Q
