%L1MBS ; DATA INPUT               [ 15.03.19 08:19 ] [ 22.04.07 11:39 ] [ 09.11.01  9:59 AM ] 
 ;;N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%MBS,LZ,LB,LR,LT,LX,LL,COLS,%L1MBS,%S,%TO) D ^%L1C
INP ; ------------------- INPUT
 N CIST,I,OLD,IOLDD,Y1,Y2,X1,X2
 N %FIRST,%ECHO,%HBRY,%XX,%XXOLD,%YY,%LS,%MOLD,%BE,%L1DS,%L1TS
 N %INV,%L1DAT,%L1DAT1,%L1TIME,%L1TIME1
 D PC Q:$D(%L1MBS)
 I '$D(%FIRST) S %FIRST=1
 S I=1 K %ECHO S %HBRY=""
 I $D(%MBS("OU",I)) G INC
 ;;F I=1:1 Q:'$D(%MBS("OU",I))
LOOP I $D(%MBS("DO",I)) X %MBS("DO",I) ;**************
 S %XX=0,%YY=24 X %POSIC W %chists
 I $D(%MBS("H",I)) S %SAY=%MBS("H",I)_"++24,78,HH,I" X %XMSG ;**************
 U $P:(NOECHO:NOWRAP) K %FLL W %ENG
 S %YY=%MBS("CY",I),%XX=%MBS("CX",I) S:%ENGLISH&(%XX>40) %XX=80-%XX X %POSIC S $Y=%YY
 S %LS=%MBS("D",I,1) K CIST S (%MOLD,%S)=%MBS("O",I) S %INV=""
 S CIST=%MBS("S",I) K:CIST="" CIST
 I %ENGLISH,%MBS("RGS",I)="H" S %MBS("RGS",I)="E"
 I %MBS("RGS",I)="B" S %LS=1,%HBRY="",CIST="kl"
LE S %XXOLD=%XX I %MBS("RGS",I)="E"!(%MBS("RGS",I)="") S %XX=$S(%ENGLISH:%XX+2,1:%XX-%LS) X %POSIC S ($X,%XXOLD)=%XX S %FL="" D ^%ZMSL
 I %MBS("RGS",I)="H"!(%MBS("RGS",I)="B") S %XX=%XX-1,$X=%XX,%XXOLD=%MBS("CX",I)-%MBS("D",I,1) D ^%L1ZMS
 I %MBS("RGS",I)="D" S %XX=$S(%ENGLISH:%XX+2,1:%XX-8),($X,%XXOLD)=%XX S %L1DS=$TR(%S,".","") D ^%L1DAT S %S=$G(%L1DAT1)
 I %MBS("RGS",I)="T" S %XX=$S(%ENGLISH:%XX+2,1:%XX-8),($X,%XXOLD)=%XX S %L1TS=%S D ^%L1TIME S %S=$G(%L1TIME1)
 W %ENG S %XX=%XXOLD X %POSIC X %XCL
 W $S(%ENGLISH:%S_$J("",%MBS("D",I,1)-$L(%S)),1:$S($D(%MBS("DR",I)):$J(%S,%MBS("D",I,1),%MBS("DR",I)),1:$J($$WH(%S,%MBS("RGS",I)),%MBS("D",I,1))))
M I %MBS("O",I)'=%S!$D(%MBS("NEW",I))!($G(%TO)'="") S %MBS("O",I)=%S I $G(%MBS("C",I))'="" D
 .S IOLD=I,IOLDD=I
 .X %MBS("C",I)
 .D:%MBS("O",IOLDD)'=%MOLD!($G(%MBS("TO",IOLDD))="PC") PC S I=IOLD K IOLD,%MOLD,IOLDD
NAZAD S:$G(%TO)="END" %TO="UP"
 I $D(%TO),%TO="UP",I>%FIRST S I=I-1 G:'$D(%MBS("OU",I)) LOOP G NAZAD
 I $D(%TO),%TO="UP",I=1 G END
 I $D(%TO),%TO="PGUP"!(%TO="PGDW") G END
INC S I=I+1 G:$D(%MBS("OU",I)) INC
 I I>COLS G END
 G LOOP
 Q
PC ;
 U $P:(NOECHO:NOWRAP)
 S Y1=LT+1,X1=LL-1,Y2=LB,X2=LR
 S %L1RBCL="" D ^%L1RBUA
 F I=1:1:COLS W %ENG D
 .S %YY=%MBS("CY",I),%XX=%MBS("CX",I) S:%ENGLISH %XX=80-%XX-LZ X %POSIC
 .I %ENGLISH W %ENG W %MBS("Z",I),$J("",LZ-$L(%MBS("Z",I))),":" S %XX=%XX+LZ+2 X %POSIC
 .I '%ENGLISH W %HBR W ":",$$W^%L1C($J(%MBS("Z",I),LZ)) S %XX=%XX-%MBS("D",I,1) X %POSIC
 .S:'$D(%MBS("O",I)) %MBS("O",I)=""
 .K %MBS("BAT",I) I $D(%MBS("DO",I)) X %MBS("DO",I)
 .I '%ENGLISH W $S($D(%MBS("DR",I)):$J(%MBS("O",I),%MBS("D",I,1),%MBS("DR",I)),1:$J($$WH(%MBS("O",I),%MBS("RGS",I)),%MBS("D",I,1)))
 .E  W %MBS("O",I),$J("",%MBS("D",I,1)-$L(%MBS("O",I)))
 .I $D(%MBS("BAT",I)) S %SAY=$E(%MBS("BAT",I),$L(%MBS("BAT",I))-%XX+3+X1,$L(%MBS("BAT",I)))_"++"_%YY_","_(%XX-2)_",HH" X %XMSG K %MBS("BAT",I)
 Q
WH(%S,%PR) ;
 I %ENGLISH Q %S
 Q $$W^%L1C($G(%S))
 ;-
END Q
 
