W3ASKDUP ; duplicate selected W3ASK outbound calls to new PPJ server [ 23.07.26 14:21 ] [ 22.07.26 06:53 ] [ 07.07.26 04:20 ] 
 ;
SEND(FILEIN,URL,PRM,FDB) ; -->  FILE-- not now !
 N $ZT S $ZT="ZG "_$ZL_":ERR^W3ASKDUP"
 I $G(^P1PRM("WEB","DUAL_SEND_NEW"))="" Q
 N SRV,TOKEN
 S SRV=$G(^P1PRM("WEB","SRVADDR_NEW")) Q:SRV=""
 S TOKEN=$G(^P1PRM("WEB","SYNC_TOKEN_NEW")) Q:TOKEN=""
 N EP S EP=$P(URL,"/",$L(URL,"/")) Q:EP=""
 N PRM0 S PRM0="" I EP["?" S PRM0=$P(EP,"?",2)
 I EP["?" S EP=$P(EP,"?")
 I $L(PRM0),$L($G(PRM)) S PRM=PRM0_"&"_PRM
 N URLN S URLN=$$BASE(SRV)_EP
 ;
 N FILE2 S FILE2=FILEIN_".new"
 C FILE2:(DELETE)
 O FILE2:(NEWVERSION:REWIND)
 U FILE2
 I $E(PRM)="&" S PRM=$E(PRM,2,2000)
 I $L($G(PRM)) W PRM_"&"
 W "FDB="_FDB,!
 C FILE2
 ;
 S FILE=FILEIN_".ou"
 ;
 N CMD S CMD="curl -m 45 -N  -s -S "
 S CMD=CMD_"-H 'X-ELPOS-SYNC-TOKEN: "_TOKEN_"' "
 S CMD=CMD_" -X POST -d@"_FILE2_" """_URLN_""" -w ""\n%{http_code}"""
 S CMD=CMD_" -o "_FILE ; *** 07.7.26
 ;
 ZSY CMD
 D LOG(CMD,$ZSY)
 H 1 C FILE2:(DELETE)
 Q
 ;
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
