W3ANSCLK ; [ 12.07.26 16:53 ] [ 05.07.26 11:33 ] [ 23.10.23 03:23 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSCLK","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 S DLM="*"
 ;
 F I=1:1:$L(FDB,"^")-1 D
 .S ST=$P(FDB,"^",I)
 .S DT=$P(ST,DLM) Q:'DT
 .S OV=$P(ST,DLM,2) Q:'OV
 .S K=$O(^[$$^W3MAIN]W4CLKNET(MSDR,DT,MSD,OV,99999),-1)+1
 .S WAS=0
 .N KK S KK="" F  S KK=$O(^[$$^W3MAIN]W4CLKNET(MSDR,DT,MSD,OV,KK)) Q:KK=""  D
 ..I $G(^(KK))=ST S WAS=1
 .I 'WAS S ^[$$^W3MAIN]W4CLKNET(MSDR,DT,MSD,OV,K)=ST
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
