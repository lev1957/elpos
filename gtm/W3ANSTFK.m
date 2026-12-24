W3ANSTFK ; [ 05.07.26 11:57 ] [ 08.04.24 15:55 ] [ 23.10.23 03:23 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSTFK","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 S DLM="~"
 S DT=$P(FDB,"~",2) Q:DT=""
 ;
 F I=2:1:$L(FDB,"^") D
 .S ST=$P(FDB,"^",I) Q:ST=""
 .S ^[$$^W3MAIN]W4TFKNET(MSDR,DT,MSD,I)=$TR(ST,"~","*")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
