%S1GC ;MAC1 --> MAC2; [ 15.12.21 19:38 ] [ 04/09/99 11:56 PM ] [ 11/07/96  9:47 AM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC) D ^%L1C
FROM K MAC2 S %TO="",%S=$G(MAC1,"^"),%BE="E" K CIST,%LS S %FLINS=1 W !!,"%FROM :" D ^%ZMSL Q:(%TO="END")!("^"[%S&(%TO=""))
 S MAC1=%S I $E(MAC1)'="^" S MAC1="^"_MAC1
 S MAC1=$$IG(MAC1) I $E(MAC1,$L(MAC1))'="!" G FROM
 S MAC1=$E(MAC1,1,$L(MAC1)-1)
 S MAC2=MAC1
TO S %FL="",%FLINS=1,%TO="",%BE="E",%S=$G(MAC2) W !,"%TO  :" D ^%ZMSL G:%S=""&(%TO="")!(%TO="END") FROM S MAC2=%S I $E(MAC2)'="^" S MAC2="^"_MAC2
 I MAC1=MAC2 U 0 S %SAY=" MAC1=MAC2 " X %XMSGV H 2 G FROM
 ;S MAC2=$$IG(MAC2) I $E(MAC2,$L(MAC2))'="!" W !!,"FROM :"_MAC1 G TO
 ;S MAC2=$E(MAC2,1,$L(MAC2)-1)
 I $D(@MAC2) K %Q,%ECHO W ! S %X=$X,%Y=$Y S %Q("Z")="OVERWRITE" D ^%S1ASK G:'YES TO W "  KILL OLD "_MAC2_" ? " S %S="N",$Y=%Y,$X=50 D ^%ZMSL I %S="Y"!(%S="y")!(%S="h") K @MAC2
 D ^%S1GC1
 G FROM
IG(MAC) ;
 I MAC="??"!(MAC="^??")!(MAC="^^D")!(%TO="F7") D ^%GD S MAC="" Q MAC
 I MAC=""!(MAC="^") Q ""
 I $E(MAC,$L(MAC))=":" S MAC=$E(MAC,1,$L(MAC)-1) D ^%L4NU Q:FLAG'="" ""  Q MAC
 I '$D(@MAC) W !,*7,"*** ISN'T GLOBAL !!! " Q ""
 Q MAC_"!"
 
