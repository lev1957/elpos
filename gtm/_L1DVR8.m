%L1DVR8 ; DEVRESET 4.0.*     [ 19.07.01  8:37 AM ] [ 05.07.01  3:14 PM ] [ 13.11.00  9:33 AM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%L1RCV,PORT)
 D LOOKUP I 'QF D RESET
 Q
LOOKUP ; Find device and offset for patch
 ; This is used as an entry point by KILLJOB
 ; PORT must be defined
 S QF=0
 S CONFIG=+^["MGR"]SYS("CONFIG",$P(^["MGR"]SYS("CONFIG"),";",2))
 I '$D(^["MGR"]SYS(CONFIG,"DDB",PORT)) S QF=1 Q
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
RESET ; Reset the port
 ; Used as an entry point by KILLJOB
 I DEV?1"SPARN".E G SMART
 ; turn off 2,4
 V DI+OFFSET::$ZB($V(DI+OFFSET,-3,1),#F9,1):1
 F X=IOBUF,IOBUF+2 V DI+X+1::$V(DI+X,-3,1):1 ; clear ring buffers
 ZU PORT W $C(0) I '$D(%L1RCV) ZU 0
EXIT Q
ERR I $F($ZS,"<INRPT>"),'$D(%L1RCV) ZU 0 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
SMART ;
 V 40:$J:$ZB($V(40,$J,2),16,7):2 ; disable view check
 NEW (DI,CPU386,PORT,OFFSET)
 S DDBTAB=$V(7,-5)
 S DI=$V($V(PORT*4+DDBTAB)+76)
 S PN=$V(DI+$S(CPU386:17,1:15),-3,1)
 S X=$V(DI+$S(CPU386:18,1:16),-3,4)
 S WINDBASE=$ZH($ZH($V(X+$S(CPU386:28,1:26),-3,2))_"0000")
 V 44:$J:$ZB($V(44,$J,2),1,7):2
 S OUTQUE=$V(WINDBASE+8,-3,2)+WINDBASE
 S OUTOLD=$V(WINDBASE+#0E,-3,2)
 S quesize=$V(WINDBASE+2,-3,2),message=$C(51,PN,1,+#FF)
 S remain=quesize-OUTOLD
 I remain<4 V OUTQUE+OUTOLD::$E(message,1,remain):remain:1,OUTQUE::$E(message,remain+1,4):4-remain:1,WINDBASE+#0E::4-remain:2 G skip
 V OUTQUE+OUTOLD::$C(51,PN,1,+#FF):4:1
 I remain=4 V WINDBASE+#0E::0:2
 E  V WINDBASE+#0E::$V(WINDBASE+#0E,-3,2)+4:2
skip S OFFSET=$S(CPU386:14,1:12)
 V 44:$J:$ZB($V(44,$J,2),1,2):2
 V 40:$J:$ZB($V(40,$J,2),16,2):2 ; reenable view check
 Q
