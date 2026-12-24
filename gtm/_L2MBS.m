%L2MBS ; DATA INPUT [ 25.02.05 13:00 ] [ 11/24/91  6:00 PM ]
 D ^%L1C
INP ; ------------------- INPUT
 N I,%ECHO,%HBRY,%XX,%YY ;,COLS,LL,LB,LT,LZ,LR
 ;D ^%L2MBS1
 S:'$D(%FIRST) %FIRST=1
 U $P:(NOECHO:NOWRAP)
 F JJ=1:1:COLS S %SAY=%MBS("Z",JJ)_"++"_%MBS("VGR0")_","_%MBS("X",JJ)_",HH,I" X %XMSG
 D PC Q:$D(%L2MBS)
 S I=1 K %ECHO S %HBRY=""
LOOP I $D(%MBS("DO",I)) X %MBS("DO",I) ;**************
 S %XX=0,%YY=24 X %POSIC W %chists
 I $D(%MBS("H",I)) S %SAY=%MBS("H",I)_"++24,78,HH,I" X %XMSG ;**************
 U $P:(NOECHO:NOWRAP) K %FLL W %ENG
 S %YY=%MBS("Y",I),%XX=%MBS("X",I) X %POSIC S $Y=%YY
 S %LS=%MBS("D",I,1) K CIST S %S=%MBS("O",I) S %INV=""
 S CIST=%MBS("S",I) K:CIST="" CIST
 I %MBS("RGS",I)="E" S %XX=%XX-%LS X %POSIC S $X=%XX S CIST="0123456789-,.;" S %FL="" D ^%ZMSL K %FL
 I %MBS("RGS",I)="H" S %XX=%XX-1,$X=%XX D ^%L1ZMS
 I %MBS("RGS",I)="D" S %XX=%XX-8,$X=%XX D ^%L1DAT S %S=%L1DAT1
 I %MBS("RGS",I)="T" S %XX=%XX-8,$X=%XX D ^%L1TIME S %S=%L1TIME1
 W %ENG S %XX=%MBS("X",I)-%MBS("D",I,1) X %POSIC X %XCL W $J(%S,%MBS("D",I,1))
 S %MBS("O",I)=%S
 I $D(%MBS("C",I)) D
 .S IOLD=I
 .X %MBS("C",I)
 .S I=IOLD
 .D PC
NAZAD I $D(%TO),%TO="UP",I>%FIRST S I=I-1 G:'$D(%MBS("OU",I)) LOOP G NAZAD
 I $D(%TO),%TO="UP",I=1 G LOOP
INC S I=I+1 G:$D(%MBS("OU",I)) INC
 I I>COLS G END
 G LOOP
 Q
PC ;
 N I
 U $P:(NOECHO:NOWRAP)
 I '$D(%POSIC) D ^%L1C
 I %TYPCRT="PC" %ENG,$C(27,91)_LT_";"_LL_";"_LB_";"_LR_"b"
 E  S Y1=LT,X1=LL,Y2=LB,X2=LR D RBUA^%L3MENU
 F I=1:1:COLS W %ENG D
 .S %YY=%MBS("Y",I),%XX=%MBS("X",I)-%MBS("D",I,1) X %POSIC
 .W %HBR
 .S:'$D(%MBS("O",I)) %MBS("O",I)=""
 .W $J(%MBS("O",I),%MBS("D",I,1))
 Q
END Q
