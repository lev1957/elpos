%RD ;DJM;DISPLAY ROUTINE DIRECTORY; [ 12/31/87  10:36 AM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP. @1984
 W #,?20,"ROUTINE DIRECTORY  " D ^%D
 W !,?25,"OF ",$$^%L1ZU(0),?38 D ^%T
INT D ZE K %REF
INT1 ;
 S (%RNUM,%PCT)=0,%NAM=""
 I $D(%REF) K ^UTILITY("%RD") S ^UTILITY("%RD")=$H
%GO S %NAM=$O(^ (%NAM)) G:%NAM="" TOTAL
 S %PCT=%PCT+1
 I '$D(%REF) W:'(%PCT-1#8) ! R:($Y#24)=21 !,"PRESS <ENTER>",YES,! W ?(%PCT-1)#8*10,%NAM
 I $D(%REF) S ^UTILITY("%RD",%NAM)="" W:'$D(%ROU)&(%PCT#5=0) "." S %RNUM=%RNUM+1
 G %GO
TOTAL G:$D(%ROU) EXIT W:'$D(%REF) !,?5,%PCT," Routine",$S(%PCT=1:".",1:"s.")
 W:$D(%REF) "   ",%PCT," Routine",$S(%PCT=1:".",1:"s.")
EXIT ;
 K %I,%REF,%NAM,%PT,%BLK,%PCT,%ST,%,%A
 S $ZT=%ZE("%RD") K %ZE("%RD") Q
ERROR U 0 I $P($ZS,">")="<INRPT" W:%ZE("%RD")=""!($E(%ZE("%RD"),1)="<") !!,"...Aborted." K %ROU G EXIT
 I %ZE("%RD")'="" G @%ZE("%RD")
 W !!,$ZS Q
REFRESH ;
 D ZE S %REF="" G INT1
ZE S %ZE("%RD")=$ZT,$ZT="S zr=$R "_^ZT_"ZG "_$ZL_":ERROR^%RD" Q
