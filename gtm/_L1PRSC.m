%L1PRSC ; [ 10.12.06 17:02 ] [ 08.11.06 16:58 ] [ 24.10.06 17:25 ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 D GET^%VIDEO("scr",0,0,80,25,0)
 S USTR=3 S %DEV="USTR"
 D ^%L1LPT Q:$G(%EROP)  Q:'$D(scr)
 U USTR
 S %END=0 S I=1 F  D  Q:%END
 .N A S A=$E(scr,I,I+79)
 .W A,!
 .I $L(scr)'>(I+79) S %END=1 Q
 .S I=I+80
 D CLOSE^%L1LPT
 Q
