%S277 ;      [ 25.04.10 13:55 ] [ 27.04.06 11:36 ] [ 08.01.02  1:48 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC)
BG K (%Z) D ^%L1C
 S N="" F  S N=$O(^SHP(N)) Q:N=""  I '$D(^SHP(N,1)) K ^SHP(N)
 S %TIPT=1 N %ECHO
 S N=""
%77 X %chista W ! F I=1:1 Q:$T(MEN+I)["Q  ;"  S MM(I)=$P($T(MEN+I),";",2)
 S MAC="MM" D ^%L2MENU Q:%I=1  X %chista S HEAD=$P($T(MEN+%I),";",2) D @$P($T(MEN+%I),";",3) G BG
MEN ;
 ; EXIT                     ;
 ; CREATE/MODIFY A HEADER   ;REG1;
 ; ERASE A HEADER           ;REG3;
 ; TYPE A HEADER            ;REG5;
 K  D ^%L1C Q  ;
REG0 K ^S000($P) Q
REG1 S VP="V" D ZCOD Q:KOD=""
REG10 K ^S000($P) F I=1:1 Q:'$D(^SHP(KOD,I))  S ^S000($P,I)=^SHP(KOD,I)
REG2 S U=1 K L,R
 S %GETIN=$G(^SHP(KOD,"RG"),$S(%XMSG(0)'>1:"H",1:"E"))
 S %GET=" ENGLISH - E , HEBREW - H ++14,5,EE#1" D NE^%L1GET K %GETIN Q:%S=""!($G(%TO)="END")
 S %TIP="G"
 I %S="H"!(%S="h")!(%S="i") S ^SHP(KOD,"RG")=%S D RSHP K U,R,L,Y1,X1,U1 S %RMAX=79,%PRHBR=1,RL=79 D ^%S2ERG1 G ZS
 D ^%S2ERG
ZS S %GET="SAVE (Y/N) ?#1" D NE^%L1GET K %GETIN I %S'="Y"&(%S'="h")&(%S'="y")!($G(%TO)="END") K:'$D(^SHP(KOD,1)) ^SHP(KOD) Q
 D REG4
 S ^%ERGS(+$H,"^SHP("_KOD,$P($H,",",2))=%S S ^%ERGS(+$H,"^SHP("_KOD)=$P($$^%L1ZU(0),",")
 S ^SHP=KOD
 Q
REG3 S VP="VP" D ZCOD Q:KOD=""
 D VIEW
Z3 W !?20,"  ARE YOU SURE YOU WANT TO DELETE (Y/N/T - TYPE) ?" S CIST="YNT",%S="N" D ^%ZMSL G:%TO="END"!(%S="") REG3 I %S'="Y",%S'="N",%S'="T" W *7 G Z3
 I %S="T" D VIEW G REG3
 I %S'="Y" G REG3
 K ^SHP(KOD) W *7,"   HEADER ",KOD," IS ERASE !" S KOD="" G REG3
 ;-------------------------  SAVE
REG4  X %chista S %GET="SAVING CODE :++24,30,EE#"_$G(KOD)_"++10,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")  S KOD=%S
REG41 ;
 N RGR
 S NAM=$G(^SHP(KOD)) S %GET="NAME ++15,10,EE#"_(NAM)_"++20,H,I" D ^%L1GET S NAM=%S
 S RGR=$G(^SHP(KOD,"RG"),$S(%XMSG(0)>1:"E",1:"H"))
 K ^SHP(KOD) F J=1:1 Q:'$D(^S000($P,J))  S ^SHP(KOD,J)=^S000($P,J)
 S ^SHP(KOD)=$G(NAM)
 S ^SHP(KOD,"RG")=RGR
 K ^S000($P) Q
REG5 S VP="VP" D ZCOD Q:KOD=""
 D PR2 G REG5
REG6 D PR1 Q
PR1 S %QTY=2,%DEF="3" D %IOS Q:'$D(%IOD)  U @%IOD
 I %IOD=1!(%IOD=2) G R1
 G R10
R1 W #,!,?4," COD ",?10," NAME OF HEADER ",!
 S IS="" F K=0:0 S IS=$O(^SHP(IS)) Q:IS=""  W ?4,IS," " W:$D(^(IS))#10 ^(IS) W !
 C %IOD
 Q
R10 U 0 S IS=""
 F K=1:1:20 S IS=$O(^SHP(IS)) Q:IS=""  W !?4,IS," " W:$D(^(IS))#10 ^(IS)
 G R10+4:IS="" R !!,"EXIT '^' / NEXT <Enter> ",VK G R10+4:VK="^",R10+1:VK=""
 I $D(%IOD),%IOD C %IOD K %IOD O 0 U 0
 Q
PR2 S %QTY=2,%DEF="3" D %IOS Q:'$D(%IOD)
 I '%IOD D VIEW Q
KL U 0 W !!,"   EXEMPLAR :" S CIST="0123456789",%LS=3,%S=1 D ^%ZMSL Q:%TO="END"  S K1=%S S:K1="" K1=1
 W "1...5....1....5....2....5....3....5....4....5....5....5....6....5....7....5....8" W:%IOD["1" "....5....9....5....0....5....1....5....2....5....3"
 F I=1:1:K1 S %IO=%IOD U @%IOD W !,KOD,?12,NAM,!! D %S288 R:'%IOD !!,"<>",Y W #
 I $D(%IOD),%IOD C %IOD K %IOD O 0 U 0
 Q
%IOS U 0 W !!,"DEVICE (0,3) >" S CIST="03",%LS=1,%S="" S:$D(%DEF) %S=%DEF
 D ^%ZMSL Q:%S=""
 S %IOD=%S K %S
 O %IOD
 Q
%S288 D ^%L1TS F I=1:1 Q:'$D(^SHP(KOD,I))  W $S($G(%IOD):$TR(^(I),TS0,TSS),1:^(I)),!
 Q
RSHP K ^S000($P)
 F I=1:1 Q:'$D(^SHP(KOD,I))  D:'+$G(^SHP(KOD,I,"%TOP"))  S ^S000($P,I)=^SHP(KOD,I),^S000($P,I,"%TOP")=$G(^SHP(KOD,I,"%TOP"))
 .S SS=^SHP(KOD,I) F II=1:1:$L(SS) Q:$E(SS,II)'=" "
 .S ^SHP(KOD,I,"%TOP")=II-($E(SS,II)'=" ")
 Q
ZCOD I $G(HEAD)'="" S %SAY=HEAD X %XMSGV
 I '$L($G(KOD)) S KOD=$G(^SHP)
 S %GET="HEADER'S CODE:++4,10,EE#"_$G(KOD)_"++10,E,I++++++^SHP\\\\"_VP D ^%L1GET I %S=""!($G(%TO)="END") S KOD="" Q
 S KOD=%S
 S NAM=$S($D(^SHP(KOD))#10:^SHP(KOD),1:"")
 Q
VIEW ;
 K ^TMPS111($J) F I=1:1 Q:'$D(^SHP(KOD,I))  S ^TMPS111($J,I)=^SHP(KOD,I)
 K R,L,U S TXT=" EXIT - <ESC> " S:%XMSG(0)'>1 %HBRY="" D ^%S2VIEW
 K ^TMPS111($J)
 Q
