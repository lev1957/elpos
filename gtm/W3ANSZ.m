W3ANSZ ; [ 05.07.26 11:58 ] [ 14.05.23 11:24 ] [ 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 M ^AA("W3ANSZ","ARG")=%ARG
 ;
 S FDB=$G(%ARG("FDB"))
 S MSDR=$G(%ARG("MSDR")) Q:'MSDR
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 ;
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 S DT=$P(FDB,"~") Q:'DT
 S ST=$P(FDB,"~",2,200)
 S ^[$$^W3MAIN]W4MNYZ(DT,MSD)=ST
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
