W3ANSSL ; [ 23.07.25 12:04 ] [ 29.05.25 08:59 ] [ 23.10.23 03:23 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;;M ^AA("W3ANSSL","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S DLM="*"
 ;
 F I=1:1:$L(FDB,"^")-1 D
 .S ST=$P(FDB,"^",I)
 .S DT=$P(ST,DLM) Q:'DT
 .S SL=$P(ST,DLM,2) Q:'SL
 .S HZ=$P(ST,DLM,5) Q:'HZ
 .S ^[$$^W3MAIN]W4SLNET(MSDR,DT,MSD,SL,HZ)=ST
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
