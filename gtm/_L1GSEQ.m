%L1GSEQ ;--- OPERATIONS WITH SEQ. GLOBALS (DEL,ADD) [ 18.11.16 15:27 ] [ 30.08.14 09:08 ] [ 23.01.01 11:47 AM ] 
DEL(%GLB,%SH) ;  DELETE FROM SEQUENTIAL GLOBAL
 N %I I '$D(@%GLB@(%SH)) Q
 F %I=%SH:1 Q:'$D(@%GLB@(%I+1))  D
 .K @%GLB@(%I) S MAC2=$E(%GLB,1,$L(%GLB)-1)_",%I)"
 .S MAC1=$E(%GLB,1,$L(%GLB)-1)_",%I+1)" D ^%S1GC1
 K @%GLB@(%I)
 Q
 ;
ADD(%GLB,%SH,%VL,%OK) ;
 N %I,%LAST S %OK=0 ;;I '$D(@%GLB@(%SH-1)) Q
 F %I=%SH:1 Q:'$D(@%GLB@(%I))
 S %LAST=%I-1
 ;;S %LAST=$O(@%GLB@(999999999),-1)
 F %I=%LAST:-1:%SH D
 .K @%GLB@(%I+1)
 .I %GLB["(" D
 ..S MAC1=$E(%GLB,1,$L(%GLB)-1)_",%I)"
 ..S MAC2=$E(%GLB,1,$L(%GLB)-1)_",%I+1)" D ^%S1GC1
 .I %GLB'["(" D
 ..S MAC1=%GLB_"(%I)"
 ..S MAC2=%GLB_"(%I+1)" D ^%S1GC1
 ;
 K @%GLB@(%SH) S @%GLB@(%SH)=%VL
 Q
 
 
