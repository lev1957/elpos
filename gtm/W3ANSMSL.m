W3ANSMSL ; [ 05.07.26 11:54 ] [ 22.10.17 18:48 ] [ 04.11.09 12:55 ] 
 N (JB,%ARG,%REM)
 S FDB=$G(%ARG("FDB"))
 I '$L(FDB) Q
 S FDB=$$CNWEB^%L1FRM(FDB)
 N I
 F I=1:1:$L(FDB,";") D
 .S ANS=$P(FDB,";",I)
 .S HZW=$P(ANS,"-")
 .S HZR=$P(ANS,"-",2)
 .S TIME=$P(ANS,"-",3) I TIME="" S TIME=$$T^%L1TIME($H)
 .S PSLN=$P(ANS,"-",4)
 .I 'HZW!'HZR Q
 .I $D(^[$$^W3MAIN]W3ORD(HZW,"M")) Q
 .S ^[$$^W3MAIN]W3ORD(HZW,"M")=TIME
 .S ^[$$^W3MAIN]W3ORD(HZW,"PSLN")=PSLN
 Q
 
 
