W3ANRSTG ; [ 05.07.26 11:56 ] [ 17.06.26 11:02 ] [ 21.06.23 04:51 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;;M ^AA("W3ARSTG","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 ;
 F I=1:1:$L(FDB,"^") D
 .S A=$P(FDB,"^",I)
 .S DT=$P(A,"~") Q:DT=""
 .F I1=2:1:$L(A,"~") D
 ..S A1=$P(A,"~",I1)
 ..S SUG=$P(A1,":") Q:SUG=""
 ..S RES=$P(A1,":",2)
 ..S ^|$$^W3MAIN|W4RSTGNET(MSDR,DT,MSD,SUG)=RES
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
