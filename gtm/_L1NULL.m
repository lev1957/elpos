%L1NULL ; [ 15.03.04 11:08 ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S %NMF="l1null.bdk"
 ZSY "ls -l *.o > "_%NMF
 O %NMF:(REWIND:READONLY)
 F  U %NMF R A Q:$ZEOF  D
 .S A1=$$SP1^%L1FRM(A)
 .S SZ=$P(A1," ",5)
 .S NM=$P(A1," ",9)
 .S NM1=$P(NM,".")_".m"
 .I SZ,'$$SIZE^%L1ZOS(NM1) D
 ..S NM2=$P($TR(NM,"_","%"),".") I NM2="" Q
 ..S ^%L1NULL(NM2)=""
END C %NMF
 Q
