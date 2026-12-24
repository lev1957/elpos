%L1TGC ; COPY SCR -> tg [ 07/04/94  4:45 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN) D ^%L1C
 X %chista
Z S %GET="SCREEN NUMBER++7,10,EE#++8,E,I++++++^SCR\\\\P" D ^%L1GET Q:%S=""!($G(%TO)="END")
 S %SCRN=%S
 S %GET="GLOBAL NAME++9,10,EE#++8,E,I" D ^%L1GET G:%S=""!($G(%TO)="END") Z
 S %NG=%S
 I $D(^tg(%NG)) K %Q S %Q("U")="N" S %Q("Z")=" GLOBAL DESCRIPTOR EXIST ! OVERLAY" D ^%S1ASK Q:'YES  K ^tg(%NG,"REF")
 S MAC1="^SCR(%SCRN,""P"",""REF"")",MAC2="^tg(%NG,""REF"")" D ^%S1GC1
 F I=1:1 Q:'$D(^SCR(%SCRN,"P","REF",I))  S %G=^(I),^tg(%NG,"REF",I)=$P($P(%G,",",2,255),")")
 Q
