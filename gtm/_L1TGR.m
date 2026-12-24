%L1TGR ; RESTORE ^tg(%NG,"REF") [ 07/04/94  5:35 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN) D ^%L1C X %chista
 S %SAY=" RESTORE 'REF'-DESCRIPTION " X %XMSGV
 S %GET="GLOBAL NAME ++10,10,EE#++8,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")  S %NG=%S
 S N="" F  S N=$O(^tg(%NG,"NAME",N)) Q:N=""  D
 .S %RF=$P($P(^(N,"REF1"),"(",3,22),")"),%V1=$P(^("REF"),",",3,25)
 .F I=1:1 Q:'$D(^tg(%NG,"REF",I))  I ^(I)=%RF S @("$P(^(I,""STR""),"_%V1_"=N")
 Q
