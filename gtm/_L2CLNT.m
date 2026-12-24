%L2CLNT(%ZNHost,%ZNPort,%ZNTimeS,%ZNDev) ; [ 08.04.07 08:15 ] [ 08.08.06 13:10 ] [ 01.02.06 13:49 ]
 new %Z0,%ZNReq,%ZNRsp
 ;
 ; set a new errortrap
 N $ZT ;;S $ZT="G EROP^%L2CLNT"
 S $ZT="ZG "_$ZL_":EROP^%L2CLNT"
 kill ^SCKCLI($job)
 ;
 ; Construct a dummy, but "unique", devicename.
 ;  set %ZNDev="SCK$"_$J
 ;
 ; Open the device:
 OPEN %ZNDev:(CONNECT=%ZNHost_":"_%ZNPort_":TCP":DELIMITER=$CHAR(13,10,58,27,95,58,12):ATTACH="client"):%ZNTimeS:"SOCKET"
 else  set ^SCKCLI($job)="-1,NotOpen" quit
 U %ZNDev:(NOECHO:NOWRAP:NOCENABLE:PASTHRU:TERM=$C(13))
 Q
EROP set ^SCKCLI($job)="-1,NotOpen" quit
