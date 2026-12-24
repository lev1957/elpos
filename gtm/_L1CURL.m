%L1CURL(TO,MTD,DOP) ; [ 16.04.26 12:14 ] [ 10.12.24 09:54 ] [ 10.11.24 11:06 ] 
 N (JB,%ARG,%REM,TO,MTD,DOP)
 S FLOU="/tmp/flcurlou"_+$H_"_"_JB_"_"_$P($H,",",2) 
 S CMD="curl -m 60 -s -w ""%{http_code}"" -X "_MTD_" --location """_TO_""""
 I MTD="GET" D
 .S CMD=CMD_" -o /dev/null > "_FLOU
 ;
 S ^CURL($P($H,","),$P($H,",",2))=CMD
 ZSY CMD
 S ^CURL($P($H,","),$P($H,",",2),"ZSY")=$ZSY
 I $ZSY Q -$ZSY
 ;
 I '$$EXIST^%L1ZOS(FLOU) Q "NO ANSWER"
 O FLOU:(REWIND:READONLY)
 U FLOU R ANS C FLOU
 S ^CURL($P($H,","),$P($H,",",2),"ANS")=$E(ANS,1,2000)
 I ANS="" S ANS="NO ANSWER CODE"
 Q ANS 
 
 
 
 
 
 
 
 
 
 
 
 
