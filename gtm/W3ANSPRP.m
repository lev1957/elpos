W3ANSPRP ; [ 05.07.26 11:55 ] [ 01.08.23 12:08 ] [ 31.07.23 15:10 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSPRP","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 S DZ=$P(FDB,";") Q:'DZ
 S TIM=$P(FDB,";",2) Q:'TIM
 ;
 S ^[$$^W3MAIN]W4DLVPRP(MSDR,DZ,MSD)=TIM
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
