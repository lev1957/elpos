W3SVZ ; [ 17.09.18 06:15 ] [ 26.05.16 12:15 ] [ 27.11.12 13:29 ] 
 H 1 Q
BG
 I $$^%L1FLAG("^flag(""SVZ"")") G END
 I '$G(^flag("SVZ")) S ^flag("SVZ")=$J
 S FILE="w3svz"
 ZSY "rm -f "_FILE
 ZSY "ps -fC mumps > "_FILE
 N $ZT S $ZT="G CLOSE"
 O FILE:(REWIND:READONLY)
 F  U FILE R A Q:$ZEOF  D
 .I A["W3AS" D
 ..S A=$$SP1^%L1FRM(A)
 ..S NOM=$P(A," ",2)
 ..S TIME=$P(A," ",5)
 ..S MNT=TIME*60+$P(TIME,":",2)
 ..I $P($H,",",2)\60-MNT>4!($P($H,",",2)\60-MNT<-4) D
 ...ZSY "kill -9 "_NOM S ^W3SVZ("KILL",$ZD($H,"DD.MM.YY  24.60"))=""
CLOSE C FILE
 H 120 G BG
END Q
 
 
