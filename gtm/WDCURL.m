WDCURL(FILE); --> RES,RESP ; [ 04.09.26 10:11 ] [ 
 S Timeout=45
 S Type="application/json"
 S Token=$G(@$$^W4PRM@("DLS","TOKEN"))
 S URL=$G(@$$^W4PRM@("DLS","URL"))
 ;
 S RES=$$^W1CURL(URL,FILE,.RESP,Timeout,Type,Token)
 Q
