%L1MSGBR ; [ 07.03.19 21:32 ] [ 20.08.07 11:43 ] [ 20.01.07 10:57 ] 
 Q
 N $ZT S $ZT="ZG "_$ZL_":E^%L1MSGBR"
 N %RF S %RF=$R
 I '$D(%chists) D ^%L1C
 I $D(^msgbrd($P))#2 D  K ^msgbrd($P)
 .N %MSG S %MSG=^msgbrd($P)
 .D:'$D(%HBR) ^%L1C
 .U $P:(NOECHO:NOWRAP)
 .W *7,*27,7,$$DLY,$C(27,91)_"1;1H"_$$DLY()_%chists_$$DLY()_$$DLY()_$C(27,91)_"1;"_(80-$L(%MSG)\2)_"H"_%CLI_" "_$TR($TR(%MSG,%TES1,%TES2),%TEN,%THB)_" ",$$DLY(),$$DLY(),$C(27,91,48,109),*27,8
 .I $D(^msgbrd($P,"DLY")) H ^msgbrd($P,"DLY")
 I $D(@%RF)
E Q
DLY() ;
 Q ""
 
