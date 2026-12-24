%L3RD ;DJM;DISPLAY ROUTINE DIRECTORY; [ 11/17/92  9:57 AM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP. @1984
 W !!,?20,"ROUTINE DIRECTORY  " D ^%D
 W !,?24,"OF ",$$^%L1ZU(0),?39 D ^%T W !
INT ;
 N %RDS,%RDA S $ZT="ZG "_$ZL_":ERROR^%L3RD",%NAM="",%RDS=1,%RDA=""
 F %RNUM=0:1 S %NAM=$O(^ (%NAM)) Q:%NAM=""  X:'(%RNUM#8) "W ! S %RDS=%RDS+1" X:'(%RDS#20) "R !,""<>"",%RDA S %RDS=1 W *13" Q:$L(%RDA)&("/.?^"[%RDA)  W ?(%RNUM)#8*10,%NAM
 W !,?5,%RNUM," Routine",$S(%RNUM=1:".",1:"s.")
EXIT ;
 K %NAM
 Q
ERROR ;
 I $F($ZS,"<INRPT>") U 0 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
