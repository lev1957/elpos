%L2CLNT(%ZNHost,%ZNPort,%ZNTimeS,%ZNDev) ; [ 06.11.05 18:40 ] [ 19.09.05 17:29 ] [ 11.09.05 17:58 ] [
 new %Z0,%ZNReq,%ZNRsp
 ;
 ; set a new errortrap
 new $ZTRAP set $ZTRAP="ZGOTO "_$ZLEVEL_":clientQ"
 kill ^SCKCLI($job)
 ;
 ; Construct a dummy, but "unique", devicename.
 ;  set %ZNDev="SCK$"_$J
 ;
 ; Open the device:
 OPEN %ZNDev:(CONNECT=%ZNHost_":"_%ZNPort_":TCP":DELIMITER=$CHAR(13,10,58,27,95):ATTACH="client"):%ZNTimeS:"SOCKET"
 else  set ^SCKCLI($job)="-1,NotOpen" quit
 Q
 ;
 ; Adjust errortrap after open (need to close)
 ;;set $ZTRAP="ZGOTO "_$ZLEVEL_":clientC"
 s $ZT=""
 set ^SCKCLI($job)=0
 ;
 ; After successful OPEN, USE will fill $KEY with
 ; "ESTABLISHED|socket_handle|host_ip_address"
 USE %ZNDev:(IOERROR="TRAP":EXCEPTION="ZGOTO "_$ZLEVEL_":clientD")
 set ^SCKCLI($job,0,3)=$KEY
 set ^SCKCLI($job)=0
 ; use ZSHOW command "D" and "I" before closing the device
 Q
clientC ZSHOW "DI":^SCKCLI($job,"CLOSE") CLOSE %ZNDev
 ;
 ; clientQ - just QUIT
 ;
clientQ QUIT
 ;
 ; clientD - Device exception occured
 ;
clientD set ^SCKCLI($job)="-11,IOException" goto clientC
