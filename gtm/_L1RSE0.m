%L1RSE ;CDS;ROUTINE SEARCH; [ 02/11/99 10:40 PM ] [ 11/18/92  10:00 AM ]
 ;Copyright Micronetics Design Corp. @1984
 ;ONE OR MORE STRINGS MAY BE SELECTED
 ;A PROGRAM IS NOTED IF ANY OF THE STRINGS ARE FOUND IN IT
 ;-------------------------------------------------------
 ; INPUT: ^UTILITY($J,  - PROGRAM LIST
 ;        ^L1RSE($P,  - FIND LIST
 ;-------------------------------------------------------
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%L1RSENP)
 S %LF=0 ; DON'T USE LABELS IN DISPLAY
INT ;
 S $ZT="S zr=$R X ^ZT ZG "_$ZL_":ERROR^%L1RSE"
 I '$D(%L1RSENP) W !?10,$P($P($ZV,","),"-")," - ","Routine Search Utility",!?16,$ZHL(1,"dd-MON-yy")," ",$ZHL(2,"bh:mm P")
 S %FLG=0 K %DEV
ASK1 I '$D(^UTILITY($J)),'$D(%L1RSENP) U 0 W !,"No routines selected" G EXIT
 S %FLG=1,%ST=0
 K %SE N %N S %N="" F  S %N=$O(^L1RSE($P,"F",%N)) Q:%N=""  S %ST=%ST+1,%SE(%ST)=^(%N)
 I '$D(%SE) G EXIT
 I $D(%DEV) C:%DEV'=$I %DEV
 ;;D CRT^%SDEV G:$D(QUIT) EXIT
 S %DEV=$G(^L1RSE($P,"DEV"))
 I '$G(%DEV) S %DEV=$P
 I '$D(%L1RSENP) D
 .W !! U 0 I %DEV'=$I U %DEV W:$Y #
 .U %DEV W !,?22,"Routine search  " D ^%D
 .W !,?24,"of ",$$^%L1ZU(0),?38 D ^%T
 .W !,?18,"search for any of the following:",!
 .F %I=1:1:%ST W ?(33-($L(%SE(%I))\2)),%SE(%I),!
 S %LK="F %I=1:1 S %T=$T(+%I) Q:%T=""""  S:$A(%T)'=32 %LA=$P($P(%T,"" ""),""(""),%LI=-1 S %LI=%LI+1 F %J=1:1:%ST I %T[%SE(%J) X:'$D(%L1RSENP) %WR S %F=%F+1 Q"
 I '%LF S %WR="W !,%CC,""+"",%I-1,"": "",%T"
 I %LF S %WR="W:'%F !!,%CC W !,%LA W:%LI ""+"",%LI W "": "",%T"
 S %ZL="ZL @%CC U 0 X:%DEV'=$I&'$D(%L1RSENP) ""W:'(%K-1#8) ! W ?(%K-1)#8*10,%CC,""""  """""" U %DEV S %LI=0,%LA="""" X %LK"
RSEL ;
 S %CC="",%PCT=0,%FND=0,%F=0
RSEL1 ;
 S $ZT="S zr=$R X ^ZT ZG "_$ZL_":RSEL2^%L1RSE"
 F %K=1:1 S %CC=$O(^UTILITY($J,%CC)) Q:%CC=""  X %ZL S %PCT=%PCT+1 S:%F %FND=%FND+1,%F=0,^L1RSE($P,"O",%CC)=""
 S ^L1RSE($P,"FC")=%FND
 I '$D(%L1RSENP) D
 .W !!,?5,%PCT," Routine",$S(%PCT=1:"",1:"s")," processed, string(s) found in ",$S('%FND:"none",1:%FND)," of them."
 .I %DEV'=$I U %DEV W !#
 K %SE,%L1RSENP S %ST=0 U 0
 Q
RSEL2 ;
 I $F($ZS,"<NOPGM>") W !,"Routine: ",%CC," not found." G RSEL1
 G ERROR
EXIT ;
 U 0 I $D(%DEV),%DEV'=$I C %DEV
 K %,%BLK,%CC,%DEV,%F,%FLG,%FND,%LK,%I,%J,%K,%PCT,%SE,%ST,%T,%X,QUIT Q
ERROR ;
 I $F($ZS,"CTRAP") U 0 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
L S %LF=1 ; USE LABEL+OFFSET IN DISPLAY
 G INT
