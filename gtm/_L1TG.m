%L1TG ; TEUR GLOBALIM [ 07/04/94  4:55 PM ]
 N STR,NAME,STR,RZD,MN,I,VR,ER,%HBRY
Z X %chista S %SAY=" ["_$$^%L1ZU(0)_"]  GLOBAL DESCRIPTION " X %XMSGV
 S %GET=" GLOBAL NAME:++7,20,EE#++8,E,I++++++^tg\\\\V" D ^%L1GET Q:%S=""!($G(%TO)="END")  S %NG=%S
 S MN=1,NAMEOLD="",STROLD="",NAMEOLD1="" K ^tg1($P)
 I '$D(^tg(%NG,"REF")) K %Q S %Q("Z")=" DO YOU WANT COPY DESCRIPTION FROM ^SCR" D ^%S1ASK I YES D ^%L1TGC
 I $D(^tg(%NG)) S MAC1="^tg(%NG)",MAC2="^tg1($P)" D ^%S1GC1
P D PODVAL S %L1GET="",HZG=1 D ZN K %L1GET S HZG=0 D ZN I %TO="END" S:MN'>1 MN=2 S MN=MN-1 G P ; G:$G(%TO)="END" END
 K %L1GET D:NAME=""&(NAMEOLD'="") KILL G:NAME="" END G:RZD="" END
 F I=1:1:$L(STR,RZD) S VR=$P(STR,RZD,I) I VR?."%"1U.E S ^tg1($P,"NAME",VR,"REF")="$P($G(^"_%NG_"("_NAME_")),"""_RZD_""","_I_")" S ^tg1($P,"NAME",VR,"REF1")="$P(^"_%NG_"("_NAME_"),"""_RZD_""","_I_")" ;*** LEV 24.04.94
 D
 .N NAME1,NAME2,NAME3 S NAME1=NAME,NAME3=""
 .F I=1:1:$L(NAME1,",") S NAME2=$P(NAME1,",",I) I NAME2?1U.E,$D(^tg1($P,"NAME",NAME2)) S NAME3=NAME3_NAME2_","
 .S NAME3=$E(NAME3,1,$L(NAME3)-1)
 .S ^tg1($P,"KEY")=NAME3
 S ^tg1($P,"REF",MN)=NAME
 S ^tg1($P,"REF",MN,"STR")=STR
 S ^tg1($P,"REF",MN,"RZD")=RZD
 S MN=MN+1 G P
END D IS^%L1GET I YES K ^tg(%NG) S MAC1="^tg1($P)",MAC2="^tg(%NG)" D ^%S1GC1
 K ^tg1($P) D TABL G Z
 ;
ZN S NAME=$G(^tg1($P,"REF",MN)),NAMEOLD=NAME
 I NAME="",NAMEOLD1'="" S NAME=NAMEOLD1_","
 S %GET="INDEX STRING "_MN_"++"_FSTY_",2,EE#"_NAME_"++40,E,I" D ^%L1GET G:HZG ZD
 S:%TO="PGUP" %TO="END" I $G(%TO)="END"!($G(%TO)="PGDW"),'$D(^tg1($P,"NEW")) Q
 S NAME=%S I NAME="" Q
 S:$E(NAME,$L(NAME))="," NAME=$E(NAME,1,$L(NAME)-1)
 S NAMEOLD1=NAME
 F I=1:1 Q:'$D(^tg1($P,"REF",I))  I ^(I)=NAME,I'=MN S MN=I G ZN
ZD S RZD=$G(^tg1($P,"REF",MN,"RZD"))
 S %GET="DELIMITER ++"_FSTY_",60,EE#"_RZD_"++2,E,I" D ^%L1GET G:HZG ZL K %L1GET
 I $G(%TO)="END"!(%S="") G ZN
 S RZD=$TR(%S," ","")
ZL S STR=$G(^tg1($P,"REF",MN,"STR")),STROLD=STR
ZL1 S %SAY="STRUCTURE ++"_(FSTY+1)_",3,EE#" X %XMSG
 S %Y1=FSTY+2,%Y2=FSTY+3,%X1=2,%X2=78 S %S=STR D ^%L1WE K %X1,%Y1,%X2,%Y2 Q:HZG
 I $G(%TO)="END"!(%S="") G ZD
 S STR=%S
 S ER=0 F I=1:1:$L(STR,RZD) S VR=$P(STR,RZD,I) I VR'="",VR'?1U.U.N.U.N D TER S ER=1 Q
 G:ER ZL1 K ^tg1($P,"NEW")
 Q
PODVAL S FSTY=1
 ; I FSTY'=FSTYOLD D VSVALL^%L1SF
 ; S FSTYOLD=FSTY
 S %XX=0 F II=0:1:4 S %YY=FSTY+II X %POSIC W %chists
 S Y1=FSTY,X1=1,Y2=FSTY+5,X2=80 D ^%L1RBUA
 Q
TER W *7 S %SAY=" d ` i b y " X %XMSGV H 2 Q
KILL ;
 F I=1:1:$L(STROLD,RZD) S VR=$P(STROLD,RZD,I) I VR'?.P,$D(^tg1($P,"NAME",VR)) K ^tg1($P,"NAME",VR,"REF") K ^tg1($P,"NAME",VR,"REF1")
 D
 .N NAME1,NAME2,NAME3 S NAME1=NAMEOLD,NAME3=""
 .F I=1:1:$L(NAME1,",") S NAME2=$P(NAME1,",",I) I NAME2?1U.E,$D(^tg1($P,"NAME",NAME2)) S NAME3=NAME3_NAME2_"," K ^tg1($P,"NAME",NAME2,"KEY")
 .S NAME3=$E(NAME3,1,$L(NAME3)-1)
 .I NAME3'="" S NAME2=$P(NAME3,",",$L(NAME3,",")) Q:NAME2=""
 .F IR=1:1 Q:'$D(^tg1($P,"NAME",NAME2,"KEY",IR))
 .K ^tg1($P,"NAME",NAME2,"KEY",IR)
 K ^tg1($P,"REF",MN)
 K ^tg1($P,"REF",MN,"STR")
 K ^tg1($P,"REF",MN,"RZD")
 Q
TABL ;------------------------------------------------------
 K ^MBG($P) N A S A="" X %chista
 F I=1:1 S A=$O(^tg(%NG,"NAME",A)) Q:A=""  D
  .N PRM
  .S PRM=$G(^tg(%NG,0,A))
  .S ^MBG($P,I)=A_"\"_$P(PRM,";")_"\"_+$P(PRM,";",2)_$S($P(PRM,";",2)[".":".",1:"")_"\"_$S($P(PRM,";",2)["H":"H",$P(PRM,";",2)["D":"D",1:"E")_"\"_$G(^tg(%NG,0,A,"FILE"))_"\"_$G(^tg(%NG,0,A,"OUT"))_"\"_$G(^tg(%NG,0,A,2))
  S %SAY=" g""eca micew xe`z " X %XMSGV
  D INIT D ^%L1MBG
  D IS^%L1GET I 'YES K ^MBG($P) Q  ;G 2
  K OUT
  F I=1:1 Q:'$D(^MBG($P,I))  D
  .S ST=^(I),A=$P(ST,"\") Q:A=""  K ^tg(%NG,0,A)
  .N %TTIP S %TTIP=$P(ST,"\",4)
  .S ^tg(%NG,0,A)=$P(ST,"\",2)_";"_$P(ST,"\",3)_$S(%TTIP="N":",2",1:"")_$S(%TTIP="H":"H",%TTIP="D":"D",1:"")
  .I $P(ST,"\",5)'="" S ^tg(%NG,0,A,"FILE")=$S($P(ST,"\",5)'["^":"^",1:"")_$P(ST,"\",5)
  .I $P(ST,"\",6)'="" S ^tg(%NG,0,A,"OUT")=$P(ST,"\",6),OUT($P(ST,"\",6))="" I $P(ST,"\",7)'="" S ^tg(%NG,0,A,2)=$P(ST,"\",7)
  K ^MBG($P)
  ;S FLD="" F I=1:1:$L(COD,"*") S A=$P(COD,"*",I) I A'="",'$D(OUT(A)) S FLD=FLD_A_"*"
  ;S ^tg(%NG,"FLD")=$E(FLD,1,$L(FLD)-1)
  Q
INIT S NPG=1,PG(1)=0,RZD="\" K %MBG
 S %MBG("VGR0")=3,%MBG("VGR")=4
 F J=1:1 Q:$E($T(SCREEN+J),2)="Q"  S %MBG("PAR",J)=$T(SCREEN+J)
 S %MBG("REF")="^MBG($P"
 S %REFH1=%MBG("REF")
 S %REFHS="^MBG($P,SH)"
 S %MBG("STEP")=2
 Q
SCREEN ;
KOD ;(lbp`)cew;72;8;E;#@S %MBG("NEW",%MBG("F","KOD"))=1## <ESC> - d`ivi
SHEM ;(zixar) my;62;20;H;#@S %MBG("NEW",%MBG("F","SHEM"))=1##
DL ;jxe`;40;4;E;#@S %MBG("NEW",%MBG("F","DL"))=1##
TYP ;beq;34;1;E;#@S %MBG("NEW",%MBG("F","TYP"))=1## D - jix`z , H - ixar , E - zilbp` , N - ixnep "
FILE ;uaew;28;8;E;### oezp xe`z `vnp dti` ,zilbp`a uaew my
BEN ; dpyin ;18;8;E;#@S %MBG("NEW",J)=1#I %MBG("O",J)?.P!(%MBG("O",J-1)'?.P) S %MBG("OU",J+1)=1 K %MBG("NEW",J)#(zilbp`) oezp xe`zl dpzyn my
SUG ; dpyn zxcbdl MUMPS zcewt ;+72;65;E;###
 Q
