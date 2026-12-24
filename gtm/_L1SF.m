%L1SF ;    [ 19.11.26 11:27 ] [ 15.03.19 14:31 ] [ 07.03.19 19:15 ] 
 K  D ^%L1C U $P:(NOECHO:NOWRAP:CTRAP=$C(3)) K ^S000($P)
 S ^%TYPCRT(%L3MYDVN)="VT510" D ^%L1C
 N $ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":^%ET"
 ;R A Q:A'=2206
ZCOD X %chista S:$G(%SCRN)="" %SCRN=$G(^SCR) S %FL=1,%GET="SCREEN CODE ( ? - LIST ) :++3,20,EE#"_$G(%SCRN)_"++8,E,I++++++^SCR\\\\V" D ^%L1GET Q:%S=""!($G(%TO)="END")
 I %S="?" D  G ZCOD
 .S MAC="^SCR",%L1("EU")=1 S %L1("TXT")="S %L1NS(%I)=$J($G(^SCR(%NXN,""NAME"")),30)_"" | ""_$J(%NXN,8)"
 .S %L1("BE")=8
 .D ^%L1NU Q:FLAG'=""  S %SCRN=INDEX
 S %SCRN=%S
ZHBR  K HBR S %GET="HEBREW - H , ENGLISH - E:++14,20,EE#"_$G(^SCR(%SCRN))_"++1,E,I++EH" D ^%L1GET G:%S=""!($G(%TO)="END") ZCOD
 S NM=0 S MDFP=""
 I %S="H" S HBR="",%HBRY=""
 I %S'=$G(^SCR(%SCRN)) S ^SCR(%SCRN)=%S K MDFP
 S %GET="SCREEN NAME:++5,20,EE++RB,WF#"_$G(^SCR(%SCRN,"NAME"))_"++30,"_$S($D(HBR):"H",1:"E")_",I" D ^%L1GET
 S ^SCR(%SCRN,"NAME")=%S
 I '$D(MDFP) G REG1
 ; I $N(^SCR(%SCRN,-1))<0 G REG1
Z0 K MDFP I $G(%CVET) S %CL00=%CL0,%CL0=%CL1
 S %GET="MODIFY SCREEN - {}1{}, MODIFY PARAMETERS - {}2{}, MODIFY GROUP -{}3{} , VIEW - {}4{}" D NE^%L1GET S:$D(%CL00) %CL0=%CL00 I %S=""!($G(%TO)="END") G ZCOD
 I "1234"'[%S D TER G Z0
 I %S=2 S MDFP="" D VSVP Q:$G(%TO)="END"  G CP
 I %S=3 S %PAR="G" D CC G CPA
 I %S=4 D VSVP D PRINT G Z0
REG1 K MDFP F I=1:1 Q:'$D(^SCR(%SCRN,I))  S ^S000($P,I)=^SCR(%SCRN,I) D:$D(HBR)
 .S SS=^SCR(%SCRN,I) F II=1:1:$L(SS) Q:$E(SS,II)'=" "
 .S ^S000($P,I,"%TOP")=II-($E(SS,II)'=" ")
 S U=1 K L,R S SCR=$G(^SCR(%SCRN)) K ^SCR1(%SCRN) S MAC1="^SCR(%SCRN)",MAC2="^SCR1(%SCRN)" D ^%S1GC1
S2 S %TIP="G",%PRHBR=$S($D(HBR):1,1:0),RL=79,%RMAX=79,TXT=%SCRN D ^%S2ERG1
 S %GET="SAVE - 99" D N^%L1GET S:%TO="F9" %S=99 I %S'=99,%S'="Y",%S'="y",%S'="k" G ZCOD
 F I=1:1 Q:'$D(^S000($P,I))
 I I>23 S %GET=" 99 - xey`l. jqna zexey icn xzei" D N^%L1GET I %S'=99 G S2
 X %chista S %GET="NEW SCREEN CODE :++22,20,EE#"_$G(%SCRN)_"++8,E,I" D ^%L1GET G:%S=""!($G(%TO)="END") ZCOD
 S %SCRN0=%SCRN,%SCRN=%S
 I %S'=%SCRN0,$D(^SCR(%S)) K %Q S %Q("Z")="SCREEN "_%S_" EXIST ! REWRITE",%Q("Y")=12,%Q("X")=10 D ^%S1ASK G:'YES ZCOD
 S %NAME=$G(^SCR(%SCRN,"NAME")) K ^SCR(%SCRN)
 ;F I=1:1:22 Q:'$D(^S000($P,I))  S ^SCR(%SCRN,I)=^S000($P,I)
 F I=1:1 Q:'$D(^S000($P,I))  S ^SCR(%SCRN,I)=^S000($P,I)
 K ^S000($P,I) S ^SCR(%SCRN)=SCR,^SCR(%SCRN,"NAME")=%NAME K SCR
 S MAC1="^SCR1(%SCRN0,""P"",""REF"")" S MAC2="^SCR(%SCRN,""P"",""REF"")" D ^%S1GC1
 ;-----------------------------------------------  OBR-KA &&& -----
 D SV(%SCRN)
 ;-----------------------------------------------  OBR-KA PARAM -----
CP S %PAR="P"
 D CC
 S %GET="FOR A WORK WITH GROUP REKVIZIT PRESS <ENTER>, EXIT - <ESC> " D N^%L1GET I $G(%TO)="END" G CPA
 S %SAY="WORK WITH GROUP REKVIZIT" X %XMSGN
 S %PAR="G" D CC
CPA K %L1GET D VSVP D ^%L1SCA
 D PRINT
 S %GET="COMMENT :++23,1,EE#++65,E,I" D ^%L1GET
 S ^%ERGS(+$H,"^SCR("_%SCRN,$P($H,",",2))=%S S ^%ERGS(+$H,"^SCR("_%SCRN)=$P($ZG,"/",$L($ZG,"/"))
 S ^SCR=%SCRN
 G %L1SF
END Q
PRINT ;
 S %GET=$S('$D(^SHP(%SCRN_"s")):"CREATE",1:"EDIT")_" PRINT FORM - 99 ?#2" D NE^%L1GET I %S'=99 G PR0
 S YES=1 I $D(^SHP(%SCRN_"s")) K %Q S %Q("Y")=24,%Q("X")=10,%Q("Z")=" PRINT FILE EXIST ! OWERWRITE " D ^%S1ASK
 I YES D ^%L1SFSH
 D
 .N (%UPRCOD,%XMSG,%MSC,%XMSGV,%XMSGN,%SCRN,HBR) D ^%L1C
 .S KOD=%SCRN_"s" D REG2^%S277
PR0 S %GET=$S('$D(^SHP(%SCRN_"v")):"CREATE",1:"EDIT")_" VIEW FORM - 99 ?#2" D NE^%L1GET Q:%S'=99  D
 .N (%UPRCOD,%XMSG,%MSC,%XMSGV,%XMSGN,%SCRN,HBR) D ^%L1C
 .S KOD=%SCRN_"v"
 .S NAM=$S($D(^SHP(KOD))#10:^SHP(KOD),1:"") G:$D(^SHP(KOD,1)) PR1
 .K ^SHP(KOD)
 .F I=1:1 Q:'$D(^SCR(%SCRN,I))  S ^SHP(KOD,I)=^(I)
PR1 .D REG2^%S277
 Q
CC ;
 S NM=.9 N %L1SF S %L1SF="" K ^SCR(%SCRN,%PAR,"NEW")
 F  K NM1 S NM=$O(^SCR(%SCRN,%PAR,NM)) Q:NM'>0  D  Q:NM=""  I NM>.9 D:$G(NM1)="A" VSVP,VSVALL X:$D(VSVI) "K VSVI D VSV" S:$D(NM1) NM=NM-1 I $G(%TO)="END" S NM=$O(^SCR(%SCRN,%PAR,NM),-1) Q:NM=""  S %TO="" I NM>0 S NM=$O(^SCR(%SCRN,%PAR,NM),-1)
 .D PODVAL S VSVI="" D VSV S %L1GET="",HZG=1 D Z K %L1GET S HZG=0 D Z
 I %PAR="G",'$D(^SCR(%SCRN,"G",1)) Q
 I %PAR="P",$D(^SCR(%SCRN,%PAR))<10 Q
 K %Q S %Q("Y")=23,%Q("X")=10 S %XX=0,%YY=%Q("Y") X %POSIC W %chists
 S %Q("Z")="ARE YOU SHURE " D ^%S1ASK G:'YES CC
 F  S NM=$O(^SCR(%SCRN,%PAR,NM)) Q:NM=""  I NM>0,$G(^SCR(%SCRN,%PAR,"NM",NM))'?1U.E D
 .S %SAY="HASN'T NAME !" W *7 X %XMSGN H 2
 .D PODVAL S VSVI="" D VSV S %L1GET="",HZG=1 D Z K %L1GET S HZG=0 D Z
CG I %PAR="G" D ^%L1SFGZ S %Q("Z")="ARE YOU SHURE " D ^%S1ASK G:'YES CG
 I %PAR="P" D ^%L1SFPZ S %Q("Z")="ARE YOU SHURE " D ^%S1ASK G:'YES CG
 Q
Z S ZT=$ZT D ^%L1SFZ S $ZT=ZT
 Q
 ;
VSV G:%PAR="G" VSVG S CRD=^SCR(%SCRN,%PAR,NM,"CRD"),CRDY=$P(CRD,",")-1,CRDX=$P(CRD,",",2),TYP=$P(CRD,",",3),CRDL=$P(CRD,",",4) I CRDL<3 S CRDL=3
 S %SAY=$S(TYP'["H":"{",1:$J(NM,CRDL-1))_$S(TYP["H":"}",1:NM_$J("",CRDL-$L(NM)-1))_"++"_CRDY_","_CRDX_","_$S(TYP["H":"HH",1:"EE")_$S($D(VSVI):",I",1:"") X %XMSG
 I TYP="HH" F II=1:1:$P(CRDL,"*",2)-1 S %SAY=$J("",+CRDL)_"++"_(CRDY+II)_","_CRDX_",HH,I" X %XMSG
 Q
VSVG S CRD=^SCR(%SCRN,%PAR,NM,"CRD"),CRDY=^SCR(%SCRN,%PAR,"VG"),CRDX=$P(CRD,",",2) S:CRDX["+" CRDY=CRDY+1 S TYP=$P(CRD,",",3),CRDL=$P(CRD,",",4) ; I CRDL<3 S CRDL=3
 S %SAY=$S(TYP'["H":"{",1:$J(NM,CRDL-1))_$S(TYP["H":"}",1:NM_$J("",CRDL-$L(NM)-1))_"++"_CRDY_","_CRDX_",HH"_$S($D(VSVI):",I",1:"") X %XMSG
 I TYP="HH" F II=1:1:$P(CRDL,"*",2)-1 S %SAY=$J("",+CRDL)_"++"_(CRDY+II)_","_CRDX_",HH,I" X %XMSG
 Q
PODVAL S CRDY=+^SCR(%SCRN,%PAR,NM,"CRD") S FSTY=$S(CRDY<12:19,1:1)
 I FSTY'=$G(FSTYOLD) D VSVALL
 S FSTYOLD=FSTY
PDV1 S %XX=0 F II=0:1:3 S %YY=FSTY+II X %POSIC W %chists
 S Y1=FSTY,X1=1,Y2=FSTY+5,X2=80 D ^%L1RBUA
 Q
 ;
CRDST N JJ,SMB S IOLD=I
 F JJ=$L(ST):-1:1 S SMB=$E(ST,JJ) S JJOLD=JJ D CRDH:SMB="}",CRDE:SMB="{" S JJ=JJOLD
 Q
VSVALL X %chista I $D(HBR) W %HBR S %HBRY=""
 N I,L,R S L=0,R=79
 N HB S HB=($G(^SCR(%SCRN))="H")
 F I=1:1 Q:'$D(^SCR(%SCRN,I))  D
 .W $$W^%L1C($G(^(I))),! Q
 .;;W !,$S(HB:$TR($TR(^(I),%TES1,%TES2),%TEN,%THB),1:^(I))
 Q
VSVP K %ECHO  N NM,%PAR,Y1,Y2,X1,X2 D VSVALL S %PAR="P" D VSVPR S %PAR="G" D VSVPR
 I $D(^SCR(%SCRN,"G","RB")) D
 .S J=0 F I="Y1","X1","Y2","X2" S J=J+1 S @I=$P(^("RB"),",",J)
 .I %TYPCRT["VT" S Y1=Y1-1
 I $D(^SCR(%SCRN,"G","RB")) D ^%L1RBUA
VSVPZ S %GET="NUMERIC SHOW -1, MNEMONIC -2, P-GLOBAL -3, G-GLOBAL -4, EXIT - <ENTER>#1" D NE^%L1GET Q:%S=""!($G(%TO)="END")
 I %S=1 D VSVALL G VSVPZ
 I %S=2 G VSVP
 I %S=3 D ^%L1SFPZ G VSVPZ
 I %S=4 S (FSTY,FSTYOLD)=19 D ^%L1SFGZ G VSVPZ
 Q
VSVPR S NM="" F  S NM=$O(^SCR(%SCRN,%PAR,NM)) Q:NM=""  I $D(^SCR(%SCRN,%PAR,"NM",NM))#2 S CRD=$G(^SCR(%SCRN,%PAR,NM,"CRD")) D
 .I $P(CRD,",",3)'="HH" S %SAY=$J(^SCR(%SCRN,%PAR,"NM",NM),$P(CRD,",",4))_"++"_(($P(CRD,",")-1)+($P(CRD,",",2)["+"))_","_$P(CRD,",",2)_","_$S($P(CRD,",",3)["H"!(%PAR="G"):"HH",1:"EE")_",I" X %XMSG Q
 .N %X1,%Y1,%X2,%Y2 S %L1WH=""
 .S %X1=$P(CRD,",",2)-$P(CRD,",",4),%X2=$P(CRD,",",2)-1,%Y1=$P(CRD,","),%Y2=%Y1+$P($P(CRD,",",4),"*",2)-1 K %LS ;D ^%L1WH
 .S %INV="",%L1WH="",%L1WH("CVF")=%CV("BF") S %S=$G(^SCR(%SCRN,%PAR,"NM",NM)) D ^%L1WH K %L1WH,%INV
 ;  
 S N="" F  S N=$O(^SCR(%SCRN,"P","RB",N)) Q:N=""  D
 .N Y1,Y2,X1,X2
 .S J=0 F I="Y1","X1","Y2","X2" S J=J+1 S @I=$P(^(N),",",J)
 .I %TYPCRT["VT" S Y1=Y1-1,Y2=Y2-1
 .D ^%L1RBUA
 .Q
 Q
TER W *7 S %SAY=" d ` i b y " X %XMSGV H 2 Q
CRDH ;
 N NM,L,JJJ
 Q:$E(ST,JJ-1)=" "
 S NM=+$TR($E(ST,JJ-2,JJ-1)," ","") Q:NM'>0
 S L=3 F JJJ=JJ-3:-1:1 Q:$E(ST,JJJ)'=" "  S L=L+1
 D CRDC
 S CRDH=$G(^SCR(%SCRN,%PAR,NM,"CRD"))
 S ^SCR(%SCRN,%PAR,NM,"CRD")=IOLD_","_JJOLD_","_$S($P(CRDH,",",3)["H":$P(CRDH,",",3),1:"H")_","_$S(L<$P(CRDH,",",4)!($P(CRDH,",",4)=""):L,1:$P(CRDH,",",4))
 Q
CRDE ;
 Q:$E(ST,JJ+1)=" "
 S NM=+$TR($E(ST,JJ+1,JJ+2)," ","") Q:NM'>0
 S L=3 F JJJ=JJ+3:1:$L(ST) Q:$E(ST,JJJ)'=" "  S L=L+1
 D CRDC
 S CRDE=$G(^SCR(%SCRN,%PAR,NM,"CRD"))
 S $P(^SCR(%SCRN,%PAR,NM,"CRD"),",",1,2)=IOLD_","_(JJOLD-1)
 S $P(^SCR(%SCRN,%PAR,NM,"CRD"),",",4)=$S(L<$P(CRDE,",",4)!($P(CRDE,",",4)=""):L,1:$P(CRDE,",",4))
 S $P(^SCR(%SCRN,%PAR,NM,"CRD"),",",3)=$S($P(CRDE,",",3)["H":"E",1:$P(CRDE,",",3))
 S $P(^SCR(%SCRN,%PAR,NM,"CRD"),",",5)=$S($P(CRDE,",",3)'="N":0,1:$P(CRDE,",",5))
 Q
CRDC ;
 S MAC1="^SCR1(%SCRN0,%PAR,NM)",MAC2="^SCR(%SCRN,%PAR,NM)" D ^%S1GC1
 S MAC1="^SCR1(%SCRN0,%PAR,""NM"",NM)",MAC2="^SCR(%SCRN,%PAR,""NM"",NM)" D ^%S1GC1
 S NN1=$G(^SCR1(%SCRN0,%PAR,"NM",NM)) I $L(NN1) S ^SCR(%SCRN,%PAR,"NAME",NN1)=NM
 S ^SCR(%SCRN,%PAR,NM,"LMAX")=L
 Q
CRDGR D ^%L1SFG
 Q
CRDRB ;
 N RB,Y1,Y2,X1,X2,I,I1,N,ST,SMB
 F I=1:1 Q:'$D(^SCR(%SCRN,I))  S ST=^SCR(%SCRN,I) I ST["["!(ST["]") D
 .F I1=1:1:$L(ST) S SMB=$E(ST,I1) D
 ..I SMB="[" S SMB1=$E(ST,I1+1) I SMB1?1N S RB(SMB1,"L")=(I+1)_"*"_I1 Q
 ..I SMB="]" S SMB1=$E(ST,I1-1) I SMB1?1N S RB(SMB1,"P")=(I+1)_"*"_I1 Q
 ;
 S N="" F  S N=$O(RB(N)) Q:N=""  I $D(RB(N,"P")),$D(RB(N,"L")) D
 .S Y1=$P(RB(N,"P"),"*"),Y2=$P(RB(N,"L"),"*",1)
 .S X1=$P(RB(N,"P"),"*",2),X2=$P(RB(N,"L"),"*",2)
 .Q:Y1=Y2!(X1=X2)
 .I Y1>Y2 S Y=Y1,Y1=Y2,Y2=Y
 .I X1>X2 S X=X1,X1=X2,X2=X
 .S ^SCR(%SCRN,"P","RB",N)=Y1_","_X1_","_Y2_","_X2
 Q
SV(%SCRN) ;
 N I,ST,%PAR,SCR
 I $D(%chista) X %chista
 F I=1:1 Q:'$D(^SCR(%SCRN,I))  D
 .S ST=^SCR(%SCRN,I) I ST["{"!(ST["}") S %PAR="P" D CRDST Q
 .I ST["$" S %PAR="G" D CRDGR
 .Q
 D CRDRB
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

