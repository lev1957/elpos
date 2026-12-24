%L1RSAND ;CDS;ROUTINE SEARCH; [ 05/06/99  8:54 AM ] [ 11/18/92  10:00 AM ]
 ;Copyright Micronetics Design Corp. @1984
 ;ONE OR MORE STRINGS MAY BE SELECTED
 ;A PROGRAM IS NOTED IF ANY OF THE STRINGS ARE FOUND IN IT
 N (%LF)
 S %LF=0 ; DON'T USE LABELS IN DISPLAY
INT ;
 N $ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":ERROR^%L1RSAND"
 W !?10,$P($P($ZV,","),"-")," - ","Routine Search Utility",!?16,$ZD($H,"DD/MM/YY")
 S %FLG=0 K %DEV
ASK1 U 0 K QUIT D INT^%RSEL I $D(QUIT) W:'%FLG !,"No routines selected" G EXIT
 S %FLG=1,%ST=0
ASK2 U 0 W !!,"Search for any of the following..."
ASK3 R !,"Search string: ",%X I %X="",'$D(%SE(1)) G ASK1
 I %X'="" S %ST=%ST+1,%SE(%ST)=%X G ASK3
 I $D(%DEV) C:%DEV'=$I %DEV
 D CRT^%SDEV G:$D(QUIT) EXIT
 W !! U 0 I %DEV'=$I U %DEV W:$Y #
 U %DEV W !,?22,"Routine search  " D ^%D
 W !,?24,"of ",$$^%L1ZU(0),?38 D ^%T
 W !,?18,"search for any of the following:",!
 F %I=1:1:%ST W ?(33-($L(%SE(%I))\2)),%SE(%I),!
 S %LK="F %I=1:1 S %T=$T(+%I) Q:%T=""""  S:$A(%T)'=32 %LA=$P($P(%T,"" ""),""(""),%LI=-1 S %LI=%LI+1 X %LK1 I %OK X %WR S %F=%F+1"
 S %LK1="S %OK=1 F %J=1:1:%ST I %T'[%SE(%J) S %OK=0 Q"
 I '%LF S %WR="W !,%CC,""+"",%I-1,"": "",%T"
 I %LF S %WR="W:'%F !!,%CC W !,%LA W:%LI ""+"",%LI W "": "",%T"
 S %ZL="ZL @%CC U 0 X:%DEV'=$I ""W:'(%K-1#8) ! W ?(%K-1)#8*10,%CC,""""  """""" U %DEV S %LI=0,%LA="""" X %LK"
RSEL ;
 S %CC="",%PCT=0,%FND=0,%F=0
RSEL1 ;
 S $ZT="S zr=$R X ^ZT ZG "_$ZL_":RSEL2^%L1RSAND"
 F %K=1:1 S %CC=$O(^UTILITY($J,%CC)) Q:%CC=""  X %ZL S %PCT=%PCT+1 S:%F %FND=%FND+1,%F=0
 W !!,?5,%PCT," Routine",$S(%PCT=1:"",1:"s")," processed, string(s) found in ",$S('%FND:"none",1:%FND)," of them."
 U 0 I %DEV'=$I U %DEV W !#
 K %SE S %ST=0 G ASK2
RSEL2 ;
 I $F($ZS,"<NOPGM>") W !,"Routine: ",%CC," not found." G RSEL1
 G ERROR
EXIT ;
 U 0 I $D(%DEV),%DEV'=$I C %DEV
 K %,%BLK,%CC,%DEV,%F,%FLG,%FND,%LK,%I,%J,%K,%PCT,%SE,%ST,%T,%X,QUIT Q
ERROR ;
 I $F($ZS,"CTRAP") U 0 W !!,"...Aborted." D EXIT
 Q
L S %LF=1 ; USE LABEL+OFFSET IN DISPLAY
 G INT
