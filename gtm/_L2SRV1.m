%L2SRV1 ;fscwitte@users.sourceforge.net;2000/10/25,21:22:13;Socket Device,Server [ 11.07.07 17:44 ] [ 24.06.07 12:58 ] [ 20.06.07 15:28 ]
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
 ;
 new $ZTRAP set $ZTRAP="ZGOTO "_$ZLEVEL_":singleQE"
 S ^SCKSERV=0
 kill ^SCKSERV($job)
 ;
 ; Construct a dummy, but "unique", devicename.
 ;
 set %ZNDev="SCK$"_$J
 ;
 ; Open the device:
 ;
OP OPEN %ZNDev:(ZLISTEN=%ZNPort_":TCP":DELIMITER=$C(27,95,58,13,10,58,12):ATTACH="listener"):%ZNTimeS:"SOCKET"
 else  set ^SCKSERV($job)="-1,NotOpen" D  quit
 .set ^SCKSERV($job,"H")=$H_"~"_$ZD($H,"DD.MM.YY  24:60")
 .set $P(^SCKSERV($job,1),"|",3)=%ZNPort
 ;
 ; Adjust errortrap after open (need to close)
 ;
 Set $ZTRAP="ZGOTO "_$ZLEVEL_":singleCE"
 Set ^SCKSERV($job)=0
 ;
 ; USE fills $KEY with "BOUND | socket_handle | portnumber"
 ;
 Use %ZNDev set ^SCKSERV($job,0)=$KEY
 ;
 ; Start listening, sets $KEY to "LISTENING | socket_handle | portnumber"
 ;
 WRITE /LISTEN(1) set ^SCKSERV($job,1)=$KEY
 ;
 ; Wait for connection, $KEY will be "CONNECT | socket_handle | remote_ipaddress"
 ;
LOOP For  do  quit:^SCKSERV($job)  Q:$G(^SCKSERV)<0
 . set ^SCKSERV($job,"H")=$H_"~"_$ZD($H,"DD.MM.YY  24:60")
 . WRITE /WAIT(%ZNTimeS)
 . IF $KEY]"" set ^SCKSERV($job,2)=$KEY,^SCKSERV($job)=2 quit
 ;
 ; Store the connection socket in local variable,
 ;
 Set %ZNSock=$piece($KEY,"|",2)
 ;
 ; Close listen socket, so another process can start listening on this port.
 ; Force connection socket to be the active
 ;
 CLOSE %ZNDev:(SOCKET="listener")
 I $G(^SCKSERV)<0 K:^SCKSERV<-1 ^SCKSERV G singleQ
 ;
 ; specify a trap that does not terminate the FOR-loop
 ;
 ;;set $ZTRAP="GOTO singleX"
 s %ZNLevel=$ZLEVEL
 set ^SCKSERV($job)=0,%Z0=2
 ;
 D
 . set ^SCKSERV($job,"H")=$H_"~"_$ZD($H,"DD.MM.YY  24:60")
 . USE %ZNDev:(SOCKET=%ZNSock)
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
 . IF $KEY=$CHAR(27,95) DO  ;
 . . N %J,%A F %J=1:1:$L(%ZNData) S %A=$A($E(%ZNData,%J)) I %A'=10,%A'=12,%A'=13,%A'=27 Q
 . . S %ZNData=$E(%ZNData,%J,$L(%ZNData))
 . . set %ZNCmd=$piece(%ZNData," "),%ZNData=$piece(%ZNData," ",2,32767)
 . . ;
 . . if %ZNCmd="get" D  quit
 . . . N %DATA S %DATA=$G(@%ZNData)
 . . . WRITE "val ",%DATA_$C(3)_$$^%L1ZCRC(%DATA),!
 . .
 . . if %ZNCmd="set" D  quit
 . . .N CS S CS=$P(%ZNData,$c(3),2),%ZNData=$P(%ZNDdata,$C(3))
 . . .N ZCRC S ZCRC=$$^%L1ZCRC(%ZNData)
 . . .I CS,ZCRC'=CS W "nok",! quit
 . . .set @%ZNData WRITE "ok",! quit
 . .
 . . if %ZNCmd="kil" D  quit
 . . .N CS S CS=$P(%ZNData,$c(3),2),%ZNData=$P(%ZNDdata,$C(3))
 . . .N ZCRC S ZCRC=$$^%L1ZCRC(%ZNData)
 . . .I CS,ZCRC'=CS W "nok",! quit
 . . .kill @%ZNData WRITE "ok",! quit
 . .
 . . if %ZNCmd="cmd" D CMD quit
 . .
 . . if %ZNData="stop" set ^SCKSERV($j)="-11,stop" quit
 . .
 . . WRITE "ercmd "_%ZNCmd,!
 . . set ^SCKSERV($job,%Z0,4)=%ZNCmd
 . ;
 ;
 ; for-loop terminated by +^SCKSERV($job)'=0, notify client
 ;;I $G(^SCKSERV)'<0,'$G(^SCKSERV($J)) C %ZNDev G OP
 I $G(^SCKSERV)'<0 C %ZNDev G OP
 ;
 USE %ZNDev:(SOCKET=%ZNSock)
 WRITE "end_serv",!
 ;
 ; singleC - close device before quiting
 ;
singleC CLOSE %ZNDev
 ; singleQ - just QUIT
 ;
 K:$G(^SCKSERV)<-1 ^SCKSERV
singleQ QUIT
 ;
 ; singleX - M runtime exception
 ;
 ; If not at procedure level + 2, then "normal" error: close and quit
 ; Else error while executing request from client: reply and retry
singleX if %ZNLevel+2>$ZLEVEL ZGOTO %ZNLevel:singleC
 C %ZNDev
 D SVER^%L1X H 10
 ;USE %ZNDev:(SOCKET=%ZNSock)
 ;WRITE "xcpt "_$ZSTATUS,! ;,#
 G OP ; Q
 ;
CMD ;
 N $ZT
CMD1 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L2SRV1"
 S $ZS=""
 S %SCKPORT=%ZNDev
 S %SCKPORT("SOCK")=%ZNSock
 N CMD S CMD=$P(%ZNData,$C(3))
 S UCI=$P(%ZNData,$C(3),2)
 I UCI="" S UCI="MGR"
 S %SCKPORT("CMD")=CMD
 S %SCKPORT("UCI")=UCI
 S %SCKPORT("USE")="use %SCKPORT:(SOCKET=%SCKPORT(""SOCK""))"
 M ^SCKSERV($J,"SCKPORT")=%SCKPORT
 N (%SCKPORT,%ZNDev,%ZNTimeS)
 I %SCKPORT("UCI")="MGR" S $ZGBLDIR=^UCI("MGG"),$ZROUTINES=^UCI("MGR")
 I %SCKPORT("UCI")="MLY" S $ZGBLDIR=^UCI("MLG"),$ZROUTINES=^UCI("MLR")
 I $ZS="",$L($G(%SCKPORT("CMD"))) X %SCKPORT("CMD")
 Q
ER ;;C %ZNDev
 D SVER^%L1X H 2
 I '$D(^SCKSERV) Q
 I '$D(^SCKSERV($j)) Q
 G LOOP
 Q
singleCE D SVER^%L1X G singleC
singleQE D SVER^%L1X G singleQ
