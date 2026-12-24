W2REST ; [ 24.06.26 16:16 ] [ 
 D ^%L1TS
 K ^PARSUG01
 K ^PAR01
 S FILE="/home/gtmuser/lhof.csv"
 O FILE:(REWIND:READONLY)
 S GR0=100
 S PAR0=2000
 F  D  Q:$ZEOF
 .U FILE R A Q:$ZEOF
 .S A=$TR(A,TS1,TS0)
 .S GR1=$$INVH^%L1FRM($P(A,";"))
 .S NM1=$$INVH^%L1FRM($P(A,";",2))
 .S MH=$P(A,";",7) Q:$E(MH)'?1N
 .S PAR=$O(^PAR01(999999),-1)+1
 .I PAR<PAR0 S PAR=PAR0+1
 .I NM1?.P Q
 .I $L(GR1),'$D(M(GR1)) D
 ..S GR=$O(^PARSUG01(99999),-1)+1
 ..I GR<GR0 S GR=GR0+1
 ..S ^PARSUG01(GR)=GR1
 ..S M(GR1)=""
 .I PAR D
 ..S ^PAR01(PAR)=NM1_"**"_MH
 ..S $P(^PAR01(PAR),"**",5)=GR
 C FILE
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
