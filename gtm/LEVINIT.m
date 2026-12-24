LEVINIT ;    [ 02.04.04  6:21 PM ] [ 24.03.04 10:46 AM ] [ 05.03.04  9:28 AM ]
 S $ZT="ZG $ZL:^%ET"
 X %chista N %ECHO
ZU S %GET="ynzynd cew ++10,60,HH#"_$G(^LEV("USER"))_"++10,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 I %S'?1N.N,(%S'?1U.U.N) W *7 S %SAY=" d ` i b y " X %XMSGV H 2 G ZU
 S ^LEV("USER")=%S
 S %GET="ynzynd my ++12,60,HH,,R#"_$G(^LEV("NAME"))_"++20,H,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 S ^LEV("NAME")=%S
 X %chista S %SAY=^LEV("NAME") X %XMSGV
ZK1 K %MBS S %XX=0,%YY=5 X %POSIC,%chiste
 F I=1:1 Q:$T(MAS1+I)=" Q  ;"  S %MBS("PAR",I)=$T(MAS1+I)
 U $P:(NOECHO:NOWRAP)
 K %L1MBS D ^%L1MBS1
 S %MBS("O",1)=$G(^LEV)
 S %MBS("O",2)=$G(^LEV("PSW"))
 S %MBS("O",3)=$G(^P1PRM("IOBDK"))
 S %MBS("O",4)=$G(^P1PRM("IOCARD"))
 S %MBS("O",5)='$G(^LEV("NOSUG"))
 S %MBS("O",6)='$G(^LEV("NONIGHT"))
 S %MBS("O",7)=$G(^LEV("CNISA"))
 S %MBS("O",8)='$G(^LEV("SHIFR"))
 S %MBS("O",9)=+$G(^LEV("HAFSAKA"))
 S %MBS("O",10)=$P($G(^LEV("HAFSAKA")),"\",2)
INP D ^%L1MBS
 S %GETIN=2,%GET="0 - rval `l, 2 - rval, 1 - owzl" D N^%L1GET
 I %S=1 G INP
 I %S=2 D ZAP
 D ^LEVP
 Q
ZAP ;
 S ^LEV=%MBS("O",1)
 S ^LEV("PSW")=%MBS("O",2)
 S ^P1PRM("IOBDK")=%MBS("O",3)
 S ^P1PRM("IOCARD")=%MBS("O",4)
 S ^LEV("NOSUG")='%MBS("O",5) I '^LEV("NOSUG") K ^LEV("NOSUG")
 S ^LEV("NONIGHT")='%MBS("O",6)
 S ^LEV("CNISA")=%MBS("O",7)
 S ^LEV("SHIFR")='%MBS("O",8)
 S $P(^LEV("HAFSAKA"),"\")=%MBS("O",9)
 S $P(^LEV("HAFSAKA"),"\",2)=%MBS("O",10)
 I $D(^r($J)) K ^LEV("NONIGHT")
 Q
END Q
MAS1 ;
 ;oery ly xiykn xeaigl hxet xtqn;5,30;2;E;0123456789;##
 ;ipci oewizl dnqiq;6,30;10;E;;
 ;(`l-0,ok-1) d`ivi ixg` dqipky wecal m`d;8,30;2;E;10;
 ;(`l-0,ok-1) ihpbn qihxk mr wx d`ivi/dqipk m`d;9,30;2;E;10;
 ;(`l-0,ok-1) zeveaw itl micaer wlgl m`d;10,30;2;E;10;
 ;(`l-0,ok-1) zevg ixg` d`ivi zeidl dleki m`d;11,30;2;E;10;
 ;(`l-0,ok-1) dcear ini deey zeqipk xtqn m`d;12,30;2;E;10;
 ;(`l-0,ok-1) qihxkd zxarda caer 'qn bivdl m`d;13,30;2;E;10;
 ;dwqtd zewc 'qn;14,30;2;E;1234567890;
 ;dwqtd onf zcxedl ilnipin dcear zery 'qn;15,30;2;E;1234567890;
 Q  ;
