%L1CALL(%PROG,%SCRN,%VRBLIST) ; [ 30.06.03 18:19 ] [ 23.06.03 11:28 ] [ 07/08/99  9:17 AM ]
 N MAC1,MAC2,%I,%V
 K ^zms0($P) S MAC1="^zms($P)",MAC2="^zms0($P)" D ^%S1GC1 K ^zms($P)
 S:%PROG'["^" %PROG="^"_%PROG
 N %UCI,%UCO S %UCO=$ZROUTINES_"^"_$ZGBLDIR ;$$^%L1ZU(0) S:%UCO["," %UCO=$P(%UCO,",")
 I %PROG["[" D
 .S %UCI=$P($P(%PROG,"[",2),"]")
 .S %PROG=$P(%PROG,"[")_$P(%PROG,"[",3,20)
 .S:%UCI["," %UCI=$P(%UCI,",")
 .S ^zms($P,"SCRN")=$G(%SCRN)
 .S ^zms($P,"UCO")=%UCO
 .S ^zms($P,"UCI")=%UCI
 S ^zms($P)=%PROG,^zms($P,"SCRN")=$G(%SCRN)
 N %VRBIN,%VRBOUT
 S %VRBIN=$P($G(%VRBLIST),">")
 ;;S %VRBOUT=$P(%VRBLIST,">",2)
 I $D(%L1SCRG),%VRBIN'["%L1SCRG" S %VRBIN=%VRBIN_",%L1SCRG"
 F %I=1:1:$L(%VRBIN,",") S %V=$P(%VRBIN,",",%I) I $L(%V) D
 .I $D(@%V)>9 S MAC1=%V,MAC2="^zms($P,""V"",%V)" D ^%S1GC1 Q
 .I $D(@%V)#2 S ^zms($P,"V",%V)=@%V Q
 D ^%L1ZMST
 N %N S %N="" F  S %N=$O(^zms($P,"O",%N)) Q:%N=""  D
 .I $D(^(%N))>9 S MAC1="^zms($P,""O"",%N)",MAC2=%N D ^%S1GC1 Q
 .I $D(^(%N))#2 S @%N=^(%N) D
 K ^zms($P) S MAC1="^zms0($P)",MAC2="^zms($P)" D ^%S1GC1 K ^zms0($P)
 Q
