%L1DBGV ; VIEW FOR %DEBUG [ 05/08/95  7:33 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN) D ^%L1C
 I '$D(^%dbg) S %SAY=" YOU ARE NOT INTO DEBUGGER" X %XMSGV(1) Q
 S PRT=+$G(^%dbg) I 'PRT S %SAY=" YOU ARE NOT INTO DEBUGGER" X %XMSGV(1) Q
 S %S=$P($G(^%dbg),"^",2)
 S %UI=$P(%S,","),%VG=$P(%S,",",2)
 I $ZU(%UI,%VG)'>0 W *7," ???" G Z
 S %UIN=$P($ZU(%UI,%VG),",")
 S %VGN=$P($ZU(%UI,%VG),",",2)
 V 2:$J:%VGN*32+%UIN:2
 S PRT=+$G(^%dbg) I 'PRT S %SAY=" YOU ARE NOT INTO DEBUGGER" X %XMSGV(1) Q
 I '$D(^%dbg(PRT)) S %SAY=" YOU ARE NOT INTO DEBUGGER" X %XMSGV(1) Q
 S %RNAME=$P(^%dbg(PRT),"^",2),%S2V("LAB")=$P(^%dbg(PRT),"^") ;I $E(%S2V("LAB"))="+",%S2V("LAB")>1 S %S2V("LAB")="+"_(%S2V("LAB")-1)
 S %FLI=1,TXT1=" "_%RNAME_" " D M1^%L1RV
 Q
