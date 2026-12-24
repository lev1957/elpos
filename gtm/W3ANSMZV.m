W3ANSMZV ; [ 05.07.26 11:56 ] [ 29.09.21 15:21 ] [ 18.02.18 10:14 ] 
 N (JB,%ARG,%REM)
 S FDB=$G(%ARG("FDB"))
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 S DZ=$P(FDB,"~") Q:'DZ
 ;;S IND=$P($H,",")_$TR($J($P($H,",",2),5)," ",0)
 S ^[$$^W3MAIN]W4MSDMZV(MSD,DZ)=FDB
 Q
 
 
 
 
 
 
