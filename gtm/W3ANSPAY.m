W3ANSPAY ; [ 05.07.26 11:54 ] [ 01.08.24 11:49 ] [ 01.02.11 23:21 ] 
 N (JB,%ARG,%REM)
 S FDB=$G(%ARG("FDB"))
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 N I
 F I=1:1:$L(FDB,";") D
 .S PRPAY=1
 .S ANS=$P(FDB,";",I)
 .S HZW=$P(ANS,":")
 .I HZW["!" S HZW=+HZW,PRPAY=0
 .S HZR=$P(ANS,":",2)
 .I 'HZW!'HZR Q
 .I HZR["D",'$D(^[$$^W3MAIN]W3ORD(HZW,"D")) D  Q
 ..S ^[$$^W3MAIN]W3ORD(HZW,"D")=$P(HZR,"-",2)_"~"_$P(HZR,"-",3)
 .I PRPAY S ^[$$^W3MAIN]HZLINKWI(HZW)=HZR_"\"_$H
 Q
 
 
