W1NMEX ; [ 12.12.18 18:36 ] [ 09.12.18 18:50 ] [ 
 N GL S GL="^NAME1" K @GL
 F I=2:1 Q:'$D(^AAA(I))  D
 .S A=$G(^(I))
 .S OV=$P(A,","),OV=$TR($J(OV,5)," ",0)
 .S NAME=$$INVH^%L1FRM($P(A,",",2))
 .S KV=+$P(A,",",3)
 .S SUGMS=+$P(A,",",4)
 .S TIPS=$P(A,",",5)
 .S TIPS=$S(TIPS="":0,1:1)
 .S KTV=$$INVH^%L1FRM($P(A,",",6))
 .S TZ=$TR($P(A,",",7),"-","")
 .S TEL=$P(A,",",8)
 .S DATS=$$DAT($P(A,",",9))
 .S DATLD=$$DAT($P(A,",",10))
 .
 .S @GL@(OV)=KV_"\"_SUGMS
 .S @GL@(OV,1)=NAME
 .S @GL@(OV,2)=KTV
 .S @GL@(OV,3)=TZ
 .S @GL@(OV,4)=TEL
 .S @GL@(OV,5)=DATS
 .S @GL@(OV,11)=TIPS
 .S @GL@(OV,13)=DATLD
 .S @GL@(OV,21)=1
 Q
 ;
 D ^%L1TS
 S FILE="/home/gtmuser/NAME.csv"
 O FILE:(REWIND:READONLY)
 S I=0
 F  U FILE R A Q:$ZEOF  D
 .S I=I+1
 .S ^AAA(I)=$TR(A,TS1,TS0)
 C FILE
 Q
 ;
DAT(DAT) ;
 S DAT=$TR(DAT,$C(13,10),"")
 S DAT=$TR(DAT,"/",".")
 S DAT=$P(DAT,".",1,2)_"."_$E($P(DAT,".",3),3,4)
 Q DAT
 
 
