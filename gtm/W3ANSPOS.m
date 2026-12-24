W3ANSPOS ; [ 05.07.26 11:55 ] [ 29.06.26 08:18 ] [ 14.06.26 19:01 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSPOS","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 S DZ=$P(FDB,"^") Q:'DZ
 ;
 F I=2:1:$L(FDB,"^") D
 .S A=$P(FDB,"^",I)
 .S EMDA=$P(A,"~") S:EMDA="" EMDA="-"
 .S NMB=$P(A,"~",2) S:NMB="" NMB="-"
 .S HZ=$P(A,"~",3) S:HZ="" HZ="-"
 .S DATCB=$P(A,"~",4)
 .S SHAA=$P(A,"~",5)
 .S MKBL1=$P(A,"~",6)
 .S TS=$J($P(A,"~",7),2,2)
 .S MZ=$J($P(A,"~",8),2,2)
 .S AV=$J($P(A,"~",9),2,2)
 .S CA=$J($P(A,"~",10),2,2)
 .S ASR=$J($P(A,"~",11),2,2)
 .S ^[$$^W3MAIN]W4POSNET(MSDR,DZ,MSD,EMDA,HZ)=NMB_"*"_DATCB_"*"_SHAA_"*"_MKBL1_"*"_TS_"*"_MZ_"*"_AV_"*"_CA_"*"_ASR
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
