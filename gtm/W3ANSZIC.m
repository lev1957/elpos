W3ANSZIC ; [ 17.12.26 00:59 ] [ 05.07.26 11:57 ] [ 28.05.26 09:20 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSZIC","ARG")=%ARG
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
 .D PRS^%L1FRM(ST,"HZM*HZMKR*SUGT*NOM*OK*SUM*NCA*TRID*ER*ER1*REFID*MNL*NAME*SIBA1*H","*")
 .Q:HZM=""
 .I SUGT="" S SUGT="-"
 .I NOM="" S NOM="-"
 .;                                                 1     2        3       4       5       6        7       8       9         10      11      12
 .S ^[$$^W3MAIN]W4NETZIC(MSDR,DT,MSD,HZM,SUGT,NOM)=OK_"\"_SUM_"\"_NCA_"\"_TRID_"\"_ER_"\"_ER1_"\"_REFID_"\"_MNL_"\"_NAME_"\"_SIBA1_"\"_H_"\"_HZMKR
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

