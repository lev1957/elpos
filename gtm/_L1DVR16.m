%L1DVR16 ;BFH;RESET XOFF FLAG FOR ANY PORT [ 10/28/01  3:30 PM ] [ 01/15/95  06:26 PM ]
 ;Copyright Micronetics Design Corp. @1990
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%L1RCV,PORT)
 D LOOKUP I 'QF D RESET
 Q
 D banner^%UTL("Port Reset Utility")
 I $ZB($V(0,-4,2),#F,1)'=8 W !,"Not available for this version of MSM" Q
 NEW  S $ZT="ZG "_$ZL_":ERR^DEVRESET"
DEV ;
 R !!,"Port number: ",PORT Q:PORT=""
 I PORT="?" W !,"   Enter a port number or '^L' for list of available ports" G DEV
 I PORT="^L" D LIST G DEV
 D LOOKUP I QF W ! DO  G DEV
 .I QF=1 W "Port does not exist" Q
 .I QF=2 W "Device not defined in internal configuration table" Q
 .I QF=3 W "Device not installed in this system" Q
 .I QF=4 W "Not available for MCC devices" Q
 .I QF=5 W "Not available for the console" Q
 D DISPLAY
 D RESET
 I DEV?1"SPARN".E W !,"xoff state reset to normal"
 E  W !,"Port reset, I/O buffers cleared."
 ;W !,"Flags on after reset:"
 ;D DISPLAY
 G DEV
LOOKUP ; Find device and offset for patch
 ; This is used as an entry point by KILLJOB
 ; PORT must be defined
 S QF=0
 S CONFIG=+^|"MGR"|SYS("CONFIG",$P(^|"MGR"|SYS("CONFIG"),";",2))
 I '$D(^|"MGR"|SYS(CONFIG,"DDB",PORT)) S QF=1 Q
 S DEV=$P(^(PORT),",",2)
 S CPU386=($V(0,-4,2)\#100#16=5)
 S CNFG=$V(18,-5),DEVLST=$V(CNFG+8,-3,4)
 F DI=DEVLST:12 Q:$V(DI,-3,1)=0  G:DEV=$P($V(DI,-3,8,1),$C(0)) LOOKUP1
 S QF=2 Q
LOOKUP1 ;
 S DI=$V(DI+8,-3,4)
 I DI=0 S QF=3 Q
 I DEV?1"MCC"2N S QF=4 Q
 I DEV="CON" S QF=5 Q
 S OFFSET=$S(CPU386:14,1:12)
 S IOBUF=$S(CPU386:64,1:50)
 Q
LIST ;
 S CONFIG=+^|"MGR"|SYS("CONFIG",$P(^|"MGR"|SYS("CONFIG"),";",2))
 W !!,"Ports defined for configuration ",$P(^|"MGR"|SYS("CONFIG"),";",2),!
 S X="" F  S X=$O(^|"MGR"|SYS(CONFIG,"DDB",X)) Q:X=""  W !,X,?8,$P(^(X),",",2)
 Q
RESET ; Reset the port
 ; Used as an entry point by KILLJOB
 I DEV?1"SPARN".E G SMART
 ; turn off 2,4
 V DI+OFFSET::$ZB($V(DI+OFFSET,-3,1),#F9,1):1
 F X=IOBUF,IOBUF+2 V DI+X+1::$V(DI+X,-3,1):1 ; clear ring buffers
 ZU PORT W $C(0) U 0
EXIT Q
ERR I $F($ZS,"<INRPT>") U 0 W !!,"...Aborted." D EXIT Q 0
 Q 1
SMART ;
 V 40:$J:$ZB($V(40,$J,2),#10,7):2 ; disable view check for shmem address >1MB
 NEW (DI,CPU386,PORT,OFFSET)
 S DI=$V($V(4*PORT+$V(7,-5),-3,0)+76,-3,0)
 S PN=$V(DI+$S(CPU386:17,1:15),-3,1)
 S X=$V(DI+$S(CPU386:18,1:16),-3,4)
 S WINDBASE=$ZH($ZH($V(X+$S(CPU386:28,1:26),-3,2))_"0000")
 V 44:$J:$ZB($V(44,$J,2),#1,7):2
 S OUTQUE=$V(WINDBASE+8,-3,2)+WINDBASE
 S OUTOLD=$V(WINDBASE+#0E,-3,2)
 S quesize=$V(WINDBASE+2,-3,2),message=$C(51,PN,1,+#FF)
 S remain=quesize-OUTOLD
 I remain<4 V OUTQUE+OUTOLD::$E(message,1,remain):remain:1,OUTQUE::$E(message,remain+1,4):4-remain:1,WINDBASE+#0E::4-remain:2 G skip
 V OUTQUE+OUTOLD::$C(51,PN,1,+#FF):4:1
 I remain=4 V WINDBASE+#0E::0:2
 E  V WINDBASE+#0E::$V(WINDBASE+#0E,-3,2)+4:2
skip S OFFSET=$S(CPU386:14,1:12)
 V 44:$J:$ZB($V(44,$J,2),#1,2):2
 V 40:$J:$ZB($V(40,$J,2),#10,2):2 ; enable view check
 Q
DISPLAY ;
 W ?25,"DI-BLOCK AT: ",$ZH(DI),!
 W !,"Current port flags:"
 S X=$V(DI+OFFSET,-3,1)
 I 'X W !?3,"no flags set"
 I $ZB(X,1,1) W !?3,"waiting on output"
 I $ZB(X,2,1) W !?3,"output busy"
 I $ZB(X,4,1) W !?3,"xoff state"
 I $ZB(X,8,1) W !?3,"control-o state"
 I $ZB(X,#10,1) W !?3,"waiting on input"
 I $ZB(X,#20,1) W !?3,"interrupt routine echo"
 I $ZB(X,#40,1) W !?3,"read abort"
 I $ZB(X,#80,1) W !?3,"xoff sent"
 W ! Q
