W3ASKURL(STAM) ; [ 11.10.26 13:52 ] [ 19.05.26 13:42 ] [ 23.06.23 14:48 ] 
 N SRVADR
 S SRVADR=$G(^P1PRM("WEB","SRVADDR"))
 ;;I $L(SRVADR),$TR(SRVADR,".","")'?.N,$E(SRVADR,1,4)'="www.",$E(SRVADR,1,4)'="http" S SRVADR="www."_SRVADR
 I SRVADR'["//" S SRVADR="https://"_SRVADR
 Q SRVADR_"/mumps-examples/jsp/" ;; new adress 2order.org
 ;
 ;
OU() 
 N SRVOU
 S SRVOU=$G(^P1PRM("WEB","SRVOU"))
 I SRVOU="" Q $$W3ASKURL
 ;
 ;;I $L(SRVOU),$TR(SRVOU,".","")'?.N,$E(SRVOU,1,4)'="www.",$E(SRVOU,1,4)'="http" S SRVOU="www."_SRVOU
 I SRVOU'["//" S SRVOU="https://"_SRVOU
 Q SRVOU_"/mumps-examples/jsp/" ;; new adress 2order.org
 
 
 
 
 
 
 
 
 
