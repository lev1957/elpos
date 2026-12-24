%DEBUGI ;BPS;EXECUTION DEBUGGING AID;[ 07/01/91  10:32 AM ] [ 04/25/98 10:34 AM ] [ 07/01/91  10:32 AM ] [ 04/25/98 10:10 AM ]
 ;COPYRIGHT 1988 (C) MICRONETICS DESIGN CORP.
 W *7,!!,"Routine must be called at an entry point" Q
 ;Internal Execution Starts At +5
 S %DEBUG02=$V(280,$J,4,8) V %DEBUG02+60::$ZA:4
 U $V(%DEBUG02+10,-3,2):(::::#80040:#8800001)
 I $V(%DEBUG02+2,-3,1)=3 S %DEBUG02=$V(%DEBUG02+52),%DEBUG00=$V($V(%DEBUG02+12,-3,4),-3,$V(%DEBUG02+10,-3,2),9) D XEQ G:$T CONT
 I $V($V(280,$J,4,8)+14,-3,1)=12 W !," $ZSRROR=""",$ZS,"""" I $E($V(0,$J,2,3),11) W "Old Error Trapping Mode"
 I $V($V(280,$J,4,8)+14,-3,1)<20 D STACK^%DEBUGI1
LOOP ;
 D PNAME
 D PROMPT I $D(^%dbg($P,"B")) D CMD^%DEBUGI1 ; *** LEV
 D zr ;S:$G(zr)["^" z=$D(@zr)
 I %DEBUG00="" G RETURN
 S %DEBUG02=$E(%DEBUG00,1)
 I %DEBUG02="/" D CMD^%DEBUGI1 G LOOP:$D(%DEBUG00),RETURN
 G:%DEBUG02="q"!(%DEBUG02="Q") QUIT
 I $F("BCDEFGHIJKLNOPQRSUVWXZbcdefghijklnopqrsuvwxz",$E(%DEBUG00)) D XEQ G CONT:$T,LOOP
 W #,"Enter MUMPS command to be executed, or"
 S %HELP="HELP" D ^%DEBUGI2
 ;W !,"Debugger command (/H for help), or"
 ;W !,"a null line to execute the next line or command, or"
 ;W !,"ZGO to continue execution until next breakpoint without stepping, or"
 ;W !,"Q to terminate execution",!
 ;W !!,"ENTER COMMAND TO BE EXECUTED"
 ;W !,"USE " W "ZGO OR " W "QUIT TO EXIT",!
 G LOOP
QUIT D CLRSTEP B 2 S $ZT="ZG "_$ZL_":RETURN^%DEBUGI" ZM 0:0
 I 1/0 ;FORCE AN ERROR TO ENTER TRAP
CONT D CLRSTEP ;ENTERED FOR ZGO
RETURN B -2 W:$X !
 S %DEBUG02=$V($V(280,$J,4,8)+10,-3,2)
 U %DEBUG02:(:::::#80040),%DEBUG02:(::::$V($V(280,$J,4,8)+60,-3,4))
 K %DEBUG00,%DEBUG02,^%dbg($P) ;*** LEV 10.07.94
 D zr ;S:$G(zr)["^" z=$D(@zr)
 Q
zr S:$G(zr)["^" z=$O(@zr)
 Q
XEQ S $ZTRAP="XEQTRAP^%DEBUGI" N %DEBUG02 W ! X "K %DEBUG00 "_%DEBUG00,"U "_$V($V(280,$J,4,8)+10,-3,2)
 I $V($V(280,$J,4,8)+13,-3,1) Q
 Q
XEQTRAP H:$ZS["<DSCON"  U $V($V(280,$J,4,8)+10,-3,2) W:$X ! W $ZS,! I 0
 Q
PROMPT ;
 N X,D,ZE,UCI S ZE=$ZS,UCI=$V(2,$J,2)
PROMPT1 ;
 S $ZS=ZE,D=$V(280,$J,4,8),$ZT="ZG "_$ZL_":PROMPTE^%DEBUGI"
 G:$ZB($V(40,$J,2),#300,1)'=#300 XPROMPT
 V 2:$J:1:2 S X=$$DBG^MSMSHELL
 V 2:$J:UCI:2
 I X=" "!(X="/C") S X=1
 E  I $L(X) S %DEBUG00=X Q
 E  S X=$S($D(%PF):2,1:0)
PROMPT2 ;
 G:X=2 PROMPT
 I X V D+80::1:2,D+64::0:2
 E  V D+64::1:2,D+80::0:2
 S %DEBUG00="" Q
XPROMPT ;
 N Y,DDB
XPROMPT1 ;
 S DDB=$V(208,$J,4,8) W:$X ! R "DEBUG> "
 I $ZB($V(DDB+23,-3,1),8,1) R X
 E  F  R X#1 I $ZB'=127 Q:X=""!(X=" ")  R Y S X=X_Y Q:$ZB'=127  W:$L(X) $C(8,32,8)
 I X=" "!(X="/C") S X=1
 E  I $L(X) S %DEBUG00=X Q
 E  S X=$ZB I X#256=27 S X=X\256,X=$S(X=32:1,1:2)
 E  S X=$S(X=13:0,1:2)
 G PROMPT2
PROMPTE H:$ZS["<DSCON"  V 2:$J:UCI:2 G PROMPT1
CLRSTEP N D S D=$V(280,$J,4,8) V D+64::0:2,D+80::0:2 Q
PNAME N D,CD,XL,RL,LI,NA,IDX,ET
 S XL=$V($V($V(144,$J,4,8)))
 S RL=$V(XL+4),D=$V(280,$J,4,8),CD=$V(D+14,-3,1)
 ;I CD=12 D
 ;  . W !," $ZSRROR=""",$ZS,"""",$S($E($V(0,$J,2,3),11):" V1",1:" V2")
 ;  . W " MODE ERROR TRAPPING"
 W:$X ! I CD>9 W "<",$P($T(DBGCODE),";",CD-8),">"
 E  W "<Break Point ",CD,">"
 S ET=0 D PRINTLEV^%DEBUGI1 Q
PRTCODE S IDX=$V(D+38,-3,2)+1
 W ":",$V(D+32,-3,2),":",$V(D+34,-3,2) ;W ":",$V(XL+60,-3,2)
 W " " Q
DBGCODE ;Break;Interrupt;Error;;;;;;;;LineStep;CmdStep
