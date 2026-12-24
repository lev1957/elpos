%L1SRV1 ;fscwitte@users.sourceforge.net;2000/10/25,21:22:13;Socket Device,Server [ 17.11.05 19:00 ] [ 06.11.05 17:22 ] [
 ; NO ^ROUTINE ENTRY
 QUIT
 ;----------------------------------------------------------------------
 ; public procedure single^SCKSERV1()
 ;
 ; General TCP/IP server procedure to handle single client connection.
 ;
single(%ZNPort,%ZNTimeS) new %Z0,%ZNCmd,%ZNData,%ZNDev,%ZNLevel,%ZNSock
 ;
 ; set a new errortrap
 new $ZTRAP set $ZTRAP="ZGOTO "_$ZLEVEL_":singleQ"
 kill ^SCKSERV($job)
 ;
 ; Construct a dummy, but "unique", devicename.
 set %ZNDev="SCK$"_$J
 ;
 ; Open the device:
 OPEN %ZNDev:(ZLISTEN=%ZNPort_":TCP":DELIMITER=$C(13,10,58,27,95):ATTACH="listener"):%ZNTimeS:"SOCKET"
 else  set ^SCKSERV($job)="-1,NotOpen" quit
 ;
 ; Adjust errortrap after open (need to close)
 set $ZTRAP="ZGOTO "_$ZLEVEL_":singleC"
 set ^SCKSERV($job)=0
 ;
 ; USE fills $KEY with "BOUND|socket_handle|portnumber"
 use %ZNDev set ^SCKSERV($job,0)=$KEY
 ;
 ; Start listening, sets $KEY to "LISTENING|socket_handle|portnumber"
 WRITE /LISTEN(1) set ^SCKSERV($job,1)=$KEY
 ;
 ; Wait for connection, $KEY will be "CONNECT|socket_handle|remote_ipaddress"
 for  do  quit:^SCKSERV($job)
 . WRITE /WAIT(%ZNTimeS)
 . IF $KEY]"" set ^SCKSERV($job,2)=$KEY,^SCKSERV($job)=2 quit
 ;
 ; Store the connection socket in local variable,
 set %ZNSock=$piece($KEY,"|",2)
 ;
 ; Close listen socket, so another process can start listening on this port.
 ; Force connection socket to be the active
 CLOSE %ZNDev:(SOCKET="listener")
 USE %ZNDev:(SOCKET=%ZNSock)
 ;
 ; specify a trap that does not terminate the FOR-loop
 set $ZTRAP="GOTO singleX",%ZNLevel=$ZLEVEL
 set ^SCKSERV($job)=0,%Z0=2
 for  do  quit:^SCKSERV($job)
 . READ %ZNData:%ZNTimeS ELSE  quit
 . set %Z0=%Z0+1
 . set ^SCKSERV($job,%Z0,1)=%ZNData
 . set ^SCKSERV($job,%Z0,2)=$DEVICE
 . set ^SCKSERV($job,%Z0,3)=$KEY
 . ;
 . ; If an error occurs during READ, stop the loop
 . IF $DEVICE set ^SCKSERV($job)=$DEVICE quit
 . ;
 . ; If no terminator we are in trouble, but ignore for now
 . IF $KEY="" quit
 . ;
 . ; If terminator is associated with db operation, handle request
 . IF $KEY=$CHAR(13,10) DO  ;database request
 . . set %ZNCmd=$piece(%ZNData," "),%ZNData=$piece(%ZNData," ",2,32767)
 . . ;
 . . ; Reply, WRITE ! appends FIRST delimiter ($CHAR(13,10), and flushes data
 . . if %ZNCmd="get" WRITE "val ",@%ZNData,! quit
 . . if %ZNCmd="set" set @%ZNData WRITE "ok",! quit
 . . if %ZNCmd="kil" kill @%ZNData WRITE "ok",! quit
 . . WRITE "dbe "_%ZNCmd,!
 . ;
 . ; If terminator is associated with remote command, handle command
 . IF $KEY=$CHAR(27,95) DO  ;command
 . . s %ZNCmd="cme "_%ZNData ; assume the worst
 . . if %ZNData="stop" set ^SCKSERV($j)="-11,stop" quit
 . . if %ZNData="clone" job single(%ZNPort,%ZNTimeS) set %ZNCmd="dup"
 . . ;
 . . ; Non-standard terminator ($CHAR(27,95)), requires explicit flush
 . . if $e(%ZNData,1,4)="cmd " X $E(%ZNData,5,255) S %ZNCmd="okcmd"
 . . WRITE %ZNCmd_$CHAR(27,95) ;,#
 ;
 ; for-loop terminated by +^SCKSERV($job)'=0, notify client
 WRITE "end"_$CHAR(27,95) ;,#
 ;
 ; singleC - close device before quiting
 ;
singleC CLOSE %ZNDev
 ;
 ; singleQ - just QUIT
 ;
singleQ QUIT
 ;
 ; singleX - M runtime exception
 ;
 ; If not at procedure level + 2, then "normal" error: close and quit
 ; Else error while executing request from client: reply and retry
singleX if %ZNLevel+2>$ZLEVEL ZGOTO %ZNLevel:singleC
 WRITE "xcpt "_$ZSTATUS_$CHAR(27,95) ;,#
 quit
