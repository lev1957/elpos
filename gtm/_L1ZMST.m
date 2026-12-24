%L1ZMST ;   [ 12.02.07 14:50 ] [ 02.07.04 10:21 ] [ 28.06.04 13:40 ]
 Q:'$D(^zms($P))  Q:$D(^zms($P,"NO"))  W *27,7
 N %XX,%YY
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
 N I,J I %TYPCRT="PC" N %SCRN
 D SAVE^%L3MBGG
 N %XXZMS,%YYZMS,SH,SCH,%S,%FNAME,FRST
 S %XXZMS=$G(%XX,$X),%YYZMS=$G(%YY,$Y)
 I $G(^zms($P))'="" D
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%SCRN,%UCI) D ^%L1C
 .I '$D(^zms($P,"SCRN")),$L($G(%SCRN)) S ^("SCRN")=$G(%SCRN),^("SCRN","TMP")=""
 .N %SCRN
 .I $G(^zms($P,"SCRN"))'="" D
 ..S %SCRN=^("SCRN"),(%NG,%NGF)=$$GN^%L1TMP("")
 ..N %N S %N="" F  S %N=$O(^SCR(%SCRN,"P","REF",%N)) Q:%N=""  D SVGLB(^(%N))
 ..I $D(^SCR(%SCRN,"G","REF")) D SVGLB(^SCR(%SCRN,"G","REF"))
 ..S %NGL=%NG-1
 .;
 .S (%UCIR,%UCIG)=""
 .I $D(^zms($P,"UCI")) D
 ..S %UCOR=$ZROUTINES,%UCOG=$ZGBLDIR
 ..S %UCIR=$P(^zms($P,"UCI"),"^"),%UCIG=$P(^("UCI"),"^",2)
 ..I $L(%UCIG) S MAC1="^zms($P)",MAC2="^[%UCIG]zms($P)" D ^%S1GC1 K ^zms($P)
 ..I $L(%UCIR) S $ZROUTINES=%UCIR
 ..I $L(%UCIG) S $ZGBLDIR=%UCIG
 .;
 .S %N="" F  S %N=$O(^zms($P,"V",%N)) Q:%N=""  D
 ..I $D(^(%N))>9 S MAC1="^zms($P,""V"",%N)",MAC2=%N D ^%S1GC1 Q
 ..I $D(^(%N))#2 S @%N=^(%N) Q
 .;
 .I $G(^zms($P))'="" D @^zms($P)
 .
 .I $L($G(%UCIR)) D
 ..S MAC1="^zms($P)",MAC2="^[%UCOG]zms($P)" D ^%S1GC1 K ^zms($P)
 ..S:$D(%UCOR) $ZROUTINES=%UCOR S:$D(%UCOG) $ZGBLDIR=%UCOG
 .
 .I $G(^zms($P,"SCRN"))'="" S %SCRN=^("SCRN") D
 ..S %NG=+$G(%NGF)
 ..N %N S %N="" F  S %N=$O(^SCR(%SCRN,"P","REF",%N)) Q:%N=""  D RSGLB(^(%N))
 ..I $D(^SCR(%SCRN,"G","REF")) D RSGLB(^SCR(%SCRN,"G","REF"))
 ;
 D ^%L1C
 I $L($G(^zms($P,"SCRN"))),^("SCRN")'="-",$G(^("RESTPRG"))="" X %chista,%XCL S %SCRN=^zms($P,"SCRN") D A^%L1SC G E
 I $G(^zms($P,"RESTPRG"))'="" S %RESTPRG=^("RESTPRG")
 I $D(^zms($P,"NOVIDEO")) S %NOVIDEO=""
 D REST^%L3MBGG
E W *27,8 S %XX=%XXZMS,%YY=%YYZMS X %POSIC S $X=%XX,$Y=%YY
 I $D(^zms($P,"SCRN","TMP")) K ^zms($P,"SCRN")
 Q
SVGLB(%GLB) ;
 S %GLB=$P(%GLB,",")
 I $E(%GLB,$L(%GLB))'=")" S %GLB=%GLB_")"
 S %ER=""
 D GS^%L1TMP(%NG,"%L1ZMST",%GLB,%ER) S %NG=$$GN^%L1TMP("")
 Q
RSGLB(%GLB) ;
 S %GLB=$P(%GLB,",")
 I $E(%GLB,$L(%GLB))'=")" S %GLB=%GLB_")" K @%GLB
 D GR^%L1TMP(%NG,"%L1ZMST",%GLB) D KL^%L1TMP(%NG) S %NG=%NG+1
 Q
