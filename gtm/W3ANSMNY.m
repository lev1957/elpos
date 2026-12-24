W3ANSMNY ; [ 05.07.26 11:54 ] [ 29.09.21 15:23 ] [ 27.12.20 12:14 ] 
 N (JB,%ARG,%REM)
 S FDB=$G(%ARG("FDB"))
 S MSD=$P($G(%ARG("MSD")),",") Q:MSD=""
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 S DZ=$P(FDB,"\") Q:'DZ
 S ^[$$^W3MAIN]W4MNYALL(DZ,MSD)=$P(FDB,"\",2,200)
 Q
 
 
 
 
