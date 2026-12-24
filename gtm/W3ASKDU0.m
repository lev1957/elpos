W3ASKDUP ; duplicate selected W3ASK outbound calls to new PPJ server [ 05.07.26 10:55 ] [ 02.07.26 10:13 ] [ 29.06.26 10:58 ] 
 ;
SEND(FILEIN,URL,PRM,FDB) ;
 N $ZT S $ZT="ZG "_$ZL_":ERR^W3ASKDUP"
 I '+$G(^P1PRM("WEB","DUAL_SEND_NEW")),'$$PAPJ^W4PRM Q
 N SRV,TOKEN
 S SRV=$G(^P1PRM("WEB","SRVADDR_NEW")) Q:SRV=""
 S TOKEN=$G(^P1PRM("WEB","SYNC_TOKEN_NEW")) Q:TOKEN=""
 N EP S EP=$P(URL,"/",$L(URL,"/")) Q:EP=""
 ;;I ",w3ansfdb.jsp?,w3anspay.jsp?,w3ansmsl.jsp?,w3ansstat.jsp?,"'[(","_EP_",") Q
 N URLN S URLN=$$BASE(SRV)_EP
 N FILE2 S FILE2=FILEIN_".new"
 C FILE2:(DELETE)
 O FILE2:(NEWVERSION:REWIND)
 U FILE2
 W "url="_URLN_PRM_"&FDB="_FDB,!
 W "header=""X-ELPOS-SYNC-TOKEN: "_TOKEN_"""",!
 C FILE2
 N CMD S CMD="curl -s -m 35 -k -K "_FILE2
 ZSY CMD
 D LOG(CMD,$ZSY)
 H 1 C FILE2:(DELETE)
 Q
 ;
BASE(SRV) ;
 I $E(SRV,1,4)="http" Q SRV_$S($E(SRV,$L(SRV))="/":"",1:"/")_"mumps-examples/jsp/"
 Q "https://"_SRV_"/mumps-examples/jsp/"
 ;
LOG(CMD,RC) ;
 S @$$^W4GL("W3ASKDUP")@(+$H,$P($H,",",2))=CMD_"~"_RC
 Q
 ;
SET(SRV,TOKEN) ;
 I $G(SRV)'="" S ^P1PRM("WEB","SRVADDR_NEW")=SRV
 I $G(TOKEN)'="" S ^P1PRM("WEB","SYNC_TOKEN_NEW")=TOKEN
 S ^P1PRM("WEB","DUAL_SEND_NEW")=1
 W "DUAL_SEND_NEW=",^P1PRM("WEB","DUAL_SEND_NEW"),!
 W "SRVADDR_NEW=",^P1PRM("WEB","SRVADDR_NEW"),!
 W "SYNC_TOKEN_NEW is set",!
 Q
 ;
OFF ;
 S ^P1PRM("WEB","DUAL_SEND_NEW")=0
 W "DUAL_SEND_NEW=0",!
 Q
 ;
ERR ;
 D LOG("ERR",$ZSTATUS)
 Q
 
 
 
 
 
 
