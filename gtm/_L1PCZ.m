%L1PCZ ;      [ 10.09.09 22:33 ] [ 06.09.09 06:57 ] [ 09.06.09 12:38 ]
  N COD,COLPR,A,FLD,OUT
  I '$D(%POSIC) D ^%L1C
  X %chista N %ECHO S %HBRY=""
  S %SAY=" zegec llegn " X %XMSGV
ZD S %GET=" g""ec cew ++2,70,HH#"_$G(%REPN)_"++6,E,I++++++^rep" D ^%L1GET Q:%S=""!($G(%TO)="END")
  S %REPN=%S I $D(^rep(%REPN))=11 G ZN
  K %Q S %Q("Z")=" xg` gecn wizrdl ",%Q("X")=10,%Q("Y")=3 D ^%S2ASK I YES D
 .S %GET=" dwzrdl gec cew ++3,34,HH,,,C#++6,E,I++++++^rep" D ^%L1GET Q:%S=""!(%TO="END")
 .N %REPN1 S %REPN1=%S
 .S MAC1="^rep(%REPN1)",MAC2="^rep(%REPN)" D ^%S1GC1
ZN S %RNAME=$G(^rep(%REPN)) S %GET=" g""ec xe`z ++2,50,HH#"_%RNAME_"++30,H,I" D ^%L1GET G:$G(%TO)="END" ZD
  S (%RNAME,^rep(%REPN))=%S
  S %GLOB1=$G(^rep(%REPN,"GLOB1"))
Z1 S %GET="GLOBAL START:++3,1,EE#"_%GLOB1_"++40,E,I" D ^%L1GET G:%S=""!($G(%TO)="END") ZN
  S %GLOB1=%S I $E(%GLOB1)'="^" S %GLOB1="^"_%GLOB1
  S ^rep(%REPN,"GLOB1")=%GLOB1
  S %GLOB2=$G(^rep(%REPN,"GLOB2"))
Z2 S %GET="GLOBAL FINISH:++4,1,EE#"_%GLOB2_"++60,E,I" D ^%L1GET G:%S=""!($G(%TO)="END") Z1
  S %GLOB2=%S I $E(%GLOB2)'="^" S %GLOB2="^"_%GLOB2
  I %GLOB2'[$E(%GLOB1,1,$L(%GLOB1)-1) X %XMSGV("ER") G Z2
  S ^rep(%REPN,"GLOB2")=%GLOB2
  S (%S,COD)=$G(^rep(%REPN,"COD"))
Z3 S %SAY="VARIABLE LIST:++5,1,EE#" X %XMSG
  N %X1,%X2,%Y1,%Y2 S %X1=5,%X2=75,%Y1=6,%Y2=7 D ^%L1WE
  Q:$D(%L1GET)
  K ^MBG($P) N A,FLD
  S COD=%S,^rep(%REPN,"COD")=COD
  I $D(^rep(%REPN,0))<10 D 1,2,3,4 G %L1PCZ
  D 1 S COD=^rep(%REPN,"COD")
Z4 D  G:%S=""!($G(%TO)="END") Z5 D @%S G Z4
  .F I=1:1:$L(COD,"*") S A=$P(COD,"*",I) Q:A=""  Q:$E(A)="x"  S COLPR=I
  .S %XX=0,%YY=8 X %POSIC,%chiste
  .S %GET=" 4 - zexcbd , 3 - dpeilr zxzek , 2 - miizenk mipezp , 1 - micew ++8,70,HH#++1,E,I"
  .D ^%L1GET
  Q
Z5 S %Q("Z")=" CONDENSED ",%Q("U")=$S($G(^rep(%REPN,"LPT"))="S":"Y",1:"N")
 D ^%S1ASK S ^rep(%REPN,"LPT")=$S(YES:"S",1:"B")
 G ZD
1 N COD,GLOB2,I,A
 S COD=^rep(%REPN,"COD") K ^MBG($P)
 S GLOB2=^rep(%REPN,"GLOB2")
 F I=1:1:$L(COD,"*") S A=$P(COD,"*",I) Q:A=""  Q:$E(A)="x"  S COLPR=I D
  .N PRM
  .S PRM=$G(^rep(%REPN,0,A))
  .;COD\SHEM\DL\SUG
  .S ^MBG($P,I)=A_"\"_$P(PRM,";")_"\"_+$P(PRM,";",2)_$S($P(PRM,";",2)[".":".",1:"")_"\"_$S($P(PRM,";",2)["H":"H",$P(PRM,";",2)["D":"D",1:"E")
  .;FILE\OUT\DL\MUMPS\SHEIL\SET
  .I ","_$P($P(GLOB2,")"),"(",2)_","[(","_A_",") S ^rep(%REPN,0,A,"SET")=1
  .S ^MBG($P,I)=^MBG($P,I)_"\"_$G(^rep(%REPN,0,A,"FILE"))_"\"_$G(^rep(%REPN,0,A,"OUT"))_"\"_$S($D(^("M2")):^("M2"),1:"")_"\"_$G(^("SH"),1)_"\"_+$G(^("SET"))
  S %SAY=" g""eca micew xe`z ++9,50,HH,I,,C" X %XMSG
  D INIT D ^%L1MBG
  S %GETIN="k" D IS1^%L1GET I 'YES K ^MBG($P) Q  ;G 2
  K OUT
  F I=1:1 Q:'$D(^MBG($P,I))  D
  .S ST=^(I),A=$P(ST,"\") Q:A=""  K ^rep(%REPN,0,A)
  .S ^rep(%REPN,0,A)=$P(ST,"\",2)_";"_$P(ST,"\",3)_$S($P(ST,"\",4)="H":"H",$P(ST,"\",4)="D":"D",1:"")
  .I $P(ST,"\",5)'="" S ^rep(%REPN,0,A,"FILE")=$S($P(ST,"\",5)'["^"&($E($P(ST,"\",5))'="+"):"^",1:"")_$P(ST,"\",5)
  .I $P(ST,"\",6)'="" D  S:$P(ST,"\",7)'="" ^rep(%REPN,0,A,"M2")=$P(ST,"\",7) S:$P(ST,"\",9)'="" ^rep(%REPN,0,A,"SET")=$P(ST,"\",9) Q
  ..S ^rep(%REPN,0,A,"OUT")=$P(ST,"\",6)
  ..S OUT($P(ST,"\",6))=""
  .I $P(ST,"\",7)'="" S ^rep(%REPN,0,A,"M2")=$P(ST,"\",7)
  .I $P(ST,"\",8)'="" S ^rep(%REPN,0,A,"SH")=$P(ST,"\",8)
  .I $P(ST,"\",9)'="" S ^rep(%REPN,0,A,"SET")=$P(ST,"\",9)
  K ^MBG($P)
  S FLD="" F I=1:1:$L(COD,"*") S A=$P(COD,"*",I) I A'="",'$D(OUT(A)) S FLD=FLD_A_"*"
  S ^rep(%REPN,"FLD")=$E(FLD,1,$L(FLD)-1)
  Q
2 S COD=^rep(%REPN,"COD") K ^MBG($P)
  F I=1:1:$L(COD,"*") S A=$P(COD,"*",I) Q:A=""  Q:$E(A)="x"  S COLPR=I
  Q:COLPR'<$L(COD,"*")
  S JJ=0
  F I=COLPR+1:1:$L(COD,"*") S A=$P(COD,"*",I) Q:A=""  D
  .N PRM
  .S PRM=$G(^rep(%REPN,0,A))
  .S JJ=JJ+1 S ^MBG($P,JJ)=$P(PRM,";")_"\"_$P($P(PRM,";",2),",")_"\"_+$P($P(PRM,";",2),",",2)_"\"_$P($G(^rep(%REPN,"SIK")),"*",JJ)
  S %SAY=" g""eca miizenk mipezp xe`z ++8,50,HH,I,,C" X %XMSG
  D INIT1 S %YY=%MBG("VGR0")-1,%XX=0 X %POSIC,%chiste D ^%L1MBG
  S %GETIN="k" D IS1^%L1GET I 'YES Q  ;G %L1PCZ
  F I=1:1 Q:'$D(^MBG($P,I))  D
  .S ST=^(I) S A="x"_I K ^rep(%REPN,0,A)
  .S ^rep(%REPN,0,A)=$P(ST,"\")_";"_$P(ST,"\",2)_","_$P(ST,"\",3)
  .S $P(^rep(%REPN,"SIK"),"*",I)=$P(ST,"\",4)
  D GET
  Q
3 ;
 S SHP=$G(^rep(%REPN,"SHP","KOD")) K %L1GET
 S %GET=" dpeilr zxzek cew++8,60,HH,,,C#"_SHP_"++8,E,I" D ^%L1GET Q:($G(%TO)="END")
 I '$D(^rep(%REPN,"SHP")),%S="" Q
 I %S="" S %GET=" 99 - lehial " D N^%L1GET G:%S'=99 3 K ^rep(%REPN,"SHP") Q
 N SHP S SHP=%S K ^S000($P) S ^rep(%REPN,"SHP","KOD")=SHP
 F I=1:1 Q:'$D(^SHP(SHP,I))  S ^S000($P,I)=^SHP(SHP,I)
 K U,R,L,Y1,X1,U1 S %RMAX=79,%PRHBR=1,RL=79 D RSHP D ^%S2ERG1
 S %GETIN="k" D IS1^%L1GET I 'YES K ^S000($P) G E3
 S %GET=" ycg zxzek cew ++23,24,HH#"_SHP_"++8,E,I" D ^%L1GET G:%S=""!($G(%TO)="END") E3
 S SHP=%S
 K ^SHP(SHP) F I=1:1 Q:'$D(^S000($P,I))  S ^SHP(SHP,I)=^S000($P,I)
 S %SAY=" zxzek mixhnxt zexcbdl MUMPS zcewt qipkdl `p ++12,70,HH,I" X %XMSG
 S %Y1=13,%Y2=15,%X1=5,%X2=75,%S=$G(^rep(%REPN,"SHP","PROG"))
 D ^%L1WE I %S'="" S ^rep(%REPN,"SHP","PROG")=%S
E3 X %chista S %L1GET="" D ZD K %L1GET
 Q
INIT S NPG=1,PG(1)=0,RZD="\" K %MBG
 S %MBG("VGR0")=10,%MBG("VGR")=11
 F J=1:1 Q:$E($T(SCREEN+J),2)="Q"  S %MBG("PAR",J)=$T(SCREEN+J)
 S %MBG("REF")="^MBG($P"
 S %REFH1=%MBG("REF")
 S %REFHS="^MBG($P,SH)"
 S %MBG("STEP")=2
 Q
INIT1 S NPG=1,PG(1)=0,RZD="\" K %MBG
 S %MBG("VGR0")=10,%MBG("VGR")=11
 F J=1:1 Q:$E($T(SCREEN1+J),2)="Q"  S %MBG("PAR",J)=$T(SCREEN1+J)
 S %MBG("REF")="^MBG($P"
 S %REFH1=%MBG("REF")
 S %REFHS="^MBG($P,SH)"
 S %MBG("STEP")=1
 Q
4 ;
GET ;
 S %XX=0,%YY=8 X %POSIC,%chiste
 S %SAY=" :mipzynl aly lka zexcbd qipkdl `p ++8,50,HH,I" X %XMSG
 N GLOB S %BS=0 K %L1GET
 F II=1:1:$L(%GLOB2,",") S GLOB=$P(%GLOB2,",",1,II) S:GLOB'[")" GLOB=GLOB_")" D  Q:%BS
 .S %SAY=GLOB_":++"_(10+(II-1*2))_",10,EE,I" X %XMSG
 .S %S="" S %GET="++"_(11+(II-1*2))_",3,EE#"_$G(^rep(%REPN,"US",II))_"++70,E,I" D ^%L1GET
 .I $G(%TO)="END"!($G(%TO)="UP") S II=II-2 I II<0 S %BS=1
 .I %S?.P K ^rep(%REPN,"US",II) Q
 .I %S'?.P S ^rep(%REPN,"US",II)=%S
 .F J=1:1:$L(%S,"=") S SET=$P(%S,"=",J) S:SET[" " SET=$P(SET," ",$L(SET," ")) S:SET["," SET=$P(SET,",",$L(SET,",")) I SET'="" S SET(SET)=""
 N A1 S A1="" F J=1:1:$L(COD,"*") S A=$P(COD,"*",J) I ","_$P($P(%GLOB2,$P(%GLOB1,")"),2),")")_","'[(","_A_","),'$D(OUT(A)),'$D(SET(A)) S A1=A1_A_" , "
 I A1'="" W *7,!,$E(A1,1,$L(A1)-2)," : xcben `l "
 S %GETIN="k" D IS1^%L1GET I 'YES G GET
 Q
RSHP K ^S000($P)
 F I=1:1 Q:'$D(^SHP(SHP,I))  D:'+$G(^SHP(SHP,I,"%TOP"))  S ^S000($P,I)=^SHP(SHP,I),^S000($P,I,"%TOP")=$G(^SHP(SHP,I,"%TOP"))
 .S SS=^SHP(SHP,I) F II=1:1:$L(SS) Q:$E(SS,II)'=" "
 .S ^SHP(SHP,I,"%TOP")=II-($E(SS,II)'=" ")
 Q
SCREEN ;
KOD ;(lbp`)cew;72;8;E;#@S %MBG("NEW",%MBG("F","KOD"))=1## <ESC> - d`ivi
SHEM ;(zixar) my;62;16;H;#@S %MBG("NEW",%MBG("F","SHEM"))=1##
DL ;jxe`;44;4;E;#@S %MBG("NEW",%MBG("F","DL"))=1##
TYP ;beq;38;1;E;#@S %MBG("NEW",%MBG("F","TYP"))=1## D - jix`z , H - ixar , E - ixnep
FILE ;uaew;33;18;E;### oezp xe`z `vnp dti` ,zilbp`a uaew my
BEN ; dpyin ;13;8;E;#@S %MBG("NEW",J)=1##(zilbp`) oezp xe`zl dpzyn my
SUG ; `zli`y zwical e` dpyn zxcbdl MUMPS zcewt ;+75;60;E;###
SH ;`zli`y;+14;1;E;### 0 - `l , 1 - `zli`y
SET ;hq;+6;1;E### 0 - zxg` ,1 - mipezp hq cilwdl ixyt` m`d
 Q
SCREEN1 ;
SHEM1 ;(zixar) my;72;20;H;#@S %MBG("NEW",%MBG("F","SHEM1"))=1##
DL1 ;jxe`;50;4;E;#@S %MBG("NEW",%MBG("F","DL1"))=1##
DL2 ;dcewp ixg`;40;4;E;###
SIK ;mekiq oniq;20;1;E;#@S %MBG("NEW",%MBG("F","SIK"))=1## 0 - zxg` , 1 - mekiq lawl zexyt`
 Q
