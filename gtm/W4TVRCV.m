W4TVRCV ; [ 06.12.23 17:31 ] [ 04.12.23 10:52 ] [ 15.11.23 19:12 ] 
 N (JB,%ARG,%REM)
 S HZM=$G(%ARG("order_id"))
 Q:'$G(HZM)  Q:'$D(@$$^W4ORD@(HZM))
 ;
 S PSLTEL=$G(%ARG("delivery_guy_id"))
 S STAT=$G(%ARG("status"))
 S STATTIME=$G(%ARG("time"))
 ;
 S PSL=$$FINDPSL(PSLTEL)
 ;
 I PSL,$$TAKED(STAT),'$$PSL^W4HZMST(HZM) D
 .N TVRCV S TVRCV=""
 .D SGPSL^W4DLVORD(HZM,PSL)
 .S @$$^W4ORD@(HZM,"TVTAKED")=$ZD($H,"DD.MM.YY 24:60")
 ;
 I $$SUPPLIED(STAT) D
 .S @$$^W4ORD@(HZM,"TVSUPPL")=$ZD($H,"DD.MM.YY 24:60")
 Q
 ;
 ;
FINDPSL(PSLTEL) ;
 Q $$FINDPSL^WQDLV(PSLTEL)
 ;
T2H(TIME) ;
 Q $G(TIME)
 ;
TAKED(STAT) ;
 I STAT="delivery" Q 1
 Q 0
 ;
SUPPLIED(STAT) ;
 I STAT="delivered" Q 1
 Q 0
 
 
