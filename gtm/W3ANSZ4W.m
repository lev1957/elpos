W3ANSZ4W ; [ 22.09.26 09:23 ] [ 05.07.26 11:57 ] [ 28.05.26 09:20 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSZ4W","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 S DT=$P(FDB,"~")
 S FDB=$P(FDB,"~",2,200)
 S DLM="*"
 ;
 F I=1:1:$L(FDB,"^")-1 D
 .S ST=$P(FDB,"^",I) Q:ST=""
 .D PRS^%L1FRM(ST,"HZM*SUGT*NOM*OK*SUM*TRID*ER*ER1*HZBIT","*")
 .Q:HZM=""
 .I SUGT="" S SUGT="-"
 .I NOM="" S NOM="-"
 .S ^[$$^W3MAIN]W4NETZ4W(MSDR,DT,MSD,HZM,SUGT,NOM)=OK_"\"_SUM_"\"_TRID_"\"_ER_"\"_ER1_"\"_HZBIT
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
