%DEBUG ;BPS;INTERACTIVE DEBUGGING ROUTINE [ 04/16/99  3:11 AM ] [ 10/11/93  3:42 PM ]
 ;Copyright Micronetics Design Corp. @1988
 U 0 N %I,%IO,%X,%Y,%Z S $ZT="ZG "_$ZL_":ERROR^%DEBUG"
MENU ;DISPLAY MENU
MENU0 ;
 W !?10,$P($P($ZV,","),"-")," - ","Interactive Debugging Utility",!?16,$ZHL(1,"dd-MON-yy")," ",$ZHL(2,"bh:mm P")
MENU1 W !!,"Available options:",!
 F %I=0:1 S %Y=$P($T(TEXT+%I),";",2) Q:%Y="*"  W !?4,%I+1," - ",%Y
 W !!,"Select option: " R %X G:%X="^Q" EXIT
 I %X=""!(%X="^") G EXIT
 I %X'?1N F %I=0:1 S %Y=$T(TEXT+%I) G:%Y["*" MENU2 I $ZB(%X,"_",1)=$E($ZB($P(%Y,";",2),"_",1),1,$L(%X)) W $E($P(%Y,";",2),$L(%X)+1,99) S %X=%I+1 Q
 S %Y=$T(TEXT+%X-1)
 G @($P(%Y,";",3))
MENU2 W:%X'="?" *7 W !!,"Enter the option number to select an option, or"
 W !,"Enter enough characters to identify the option, or"
 W !,"Enter '^' or '^Q' to exit the utility." G MENU1
ENABLE ;Enable Error and Ctrl-c Trapping
 D DBGIO G:%IO["^" MENU0
 ZM 2:%IO V $V(280,$J,0)+112::1:2 ;errors
 V $V(280,$J,0)::1:2
 ;V $V(280,$J,0)+128::1:2 ; ctrl-c
 ;V $V(280,$J,0)+64::1:2 ; line step
 W !!,"Debugging Environment Enabled"
 G EXIT
DISABLE ;Disable Error Trapping
 S %Z=$V(280,$J,0) I %Z,$ZB($V(%Z,-3,2),#4,1) W !,"Cannot execute this request while running a program",! G EXIT
 W !!,"Debugging Environment Disabled"
 ZM 0:0
 G EXIT
RUN ;Interactively Debug a Routine
 S %Z=$V(280,$J,0) I %Z,$ZB($V(%Z,-3,2),#4,1) W !,"Cannot execute this request while running a program",! G EXIT
 S %Z=$ZT
RUN1 ;
 S %X=$ZN ;R !!,"Enter Routine Name: ",%X G:%X=""!(%X="^") MENU0
 G:%X="^Q"!(%X="^q") EXIT
 I %X="?" W !!,"Enter the name of the routine to be debugged.",!,"You may enter a routine name, or line^routine.",!,"Enter '^' to return to the previous question, or",!,"Enter '^Q' to exit the utility" G RUN1
 S %Y=$P($S(%X["^":$P(%X,"^",2),1:%X),"("),$ZT="ZG "_$ZL_":RUNER^%DEBUG" S:%X'["^" %X="^"_%X
 I '$D(^ (%Y)) D  I %Y W *7,"  ...Routine does not exist" S $ZT="ZG "_$ZL_":" G RUN1
 .I $E(%Y)'="%" S %Y=1 Q
 .N VG S VG=+$P($ZU(""),",",2),%I=$$UCILIB^%VGUTIL2(VG,+$ZU(""))
 .S:'%I %I=1,VG=0
 .I '$D(^|$ZU(%I,VG)| (%Y)) S %Y=1 Q
 .S %Y=0 Q
 X "S %Y=$T("_$P(%X,"(")_")"
 I %Y="" W *7,"  ...Line does not exist" S $ZT="ZG "_$ZL_":" G RUN1
 S $ZT="ZG "_$ZL_":"
 I $V(280,$J,0) V $V(280,$J,0)+112::0:2 S %IO=$V($V(280,$J,0)+10,-3,2)
 E  D DBGIO G:%IO["^" MENU0
 ZM 2:%IO S %I=$V(280,$J,0) V %I+752::$L(%X):1,%I+752+1::%X:$L(%X):1
 S $ZT="ZG "_$ZL_":RUN2^%DEBUG" I 1/0
RUN2 ;
 N %X,%I S %I=$V(280,$J,0) S $ZT="ZG "_$ZL_":",$ZS=""
 V %I::#8005:2,%I+112::1:2 S %X=$V(%I+752+1,-3,$V(%I+752,-3,1),1)
 D BRKPT(0,$P(%X,"("))
 I $F(%X,"(") D @($$RUNR^%DEBUG) Q
 G @$$RUNR^%DEBUG
RUNR() N ZZ V %I+645::0:1 S ZZ=%X K %X,%I,%IO,%Y,%Z Q ZZ
RUNER W *7,"  ...Invalid entry reference" G RUN1
BRKPT(B,T) ;set break point B to T
 N BP,CMD,ENT,DSP,ROUT,%BRKPT,E,A,D S D=$V(280,$J,0)
 I 'D U 0 W *7,!,"BRKPT^%DEBUG: Debugging Environment not Active ***",! Q
 S %BRKPT(+B)=T G BRKSET^%DEBUGI1
DBGIO ;Get debug device
IO1 S %IO="" ;;W !,"Debug device <",$I,">: " R %IO
 I %IO=""!(%IO=$I)!(%IO=0) S %IO=0 Q
 I %IO["^" Q
 I %IO="?" DO  G IO1
 .W !,"Enter the terminal device number which will be used for"
 .W !,"controlling the debugger.  All debugging prompts and"
 .W !,"error messages will be directed to this device."
 .W !,"This feature can be used to debug full screen applications"
 .W !,"so that the contents of the screen are not disturbed."
 I %IO'?1.N W *7,!,"Device number must be numeric",! G IO1
 I %IO=2!(%IO>19&(%IO<64))!((%IO>199)&(%IO<256)) W *7,!,"Invalid value...Terminal devices are 1,3-19,64-199,256 and up.",! G IO1
 I $V(2*%IO+$V(5,-5),-3,2)#2 W *7,"  ...Device does not exist",! G IO1
 I $V(4*%IO+$V(7,-5),-3,0)#2 W *7,"  ...Device does not exist",! G IO1
 O %IO::1 E  W *7,"  ...Device is in use",! G IO1
 Q
HELP ;Display HELP text
 S %HELP="HELP1" W # D ^%DEBUGI2 G MENU
EXIT ;Exit Interactive Debugger
 Q
ERROR ;
 I $F($ZS,"<INRPT>") U 0 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
TEXT ;Run a Program;RUN
 ;Enable Debugging Environment;ENABLE
 ;Disable Debugging Environment;DISABLE
 ;HELP Information;HELP
 ;*
