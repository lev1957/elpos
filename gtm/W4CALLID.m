W4CALLID ; [ 09.12.17 19:21 ] [ 30.10.17 14:02 ] [ 29.10.17 16:09 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 I $G(CALLID)="" Q
 I $G(PHONEID)="" Q
 S H=$$^W4DZ
 L +@$$^W4GL("W4CALLID")@(H,PHONEID)
 S LAST=$O(@$$^W4GL("W4CALLID")@(H,PHONEID,99999),-1)
 S CALLOLD=""
 I LAST S CALLOLD=$P($G(@$$^W4GL("W4CALLID")@(H,PHONEID,LAST)),"\")
 ;;I CALLOLD=CALLID Q
 ;;I $$WAS(CALLID) Q
 S NP=LAST+1
 S @$$^W4GL("W4CALLID")@(H,PHONEID,NP)=CALLID_"\"_$H_"\0"
 I NP>2 K @$$^W4GL("W4CALLID")@(H,PHONEID,NP-2)
 L -@$$^W4GL("W4CALLID")@(H,PHONEID)
 Q
 ;
 ;
GET(DV) ;
 N (JB,%ARG,DV)
 S PHONEID=$G(@$$^W4GL("W4POSTEL")@(DV)) I PHONEID="" Q 0
 S END=0,TEL=0
 ;
 S H=$$^W4DZ
 S NP="" F  S NP=$O(@$$^W4GL("W4CALLID")@(H,PHONEID,NP)) Q:NP=""  D  Q:END
 .S A=$G(^(NP))
 .I $P(A,"\",3) Q
 .S $P(^(NP),"\",3)=1
 .S TEL=$P(A,"\")
 .I TEL["@" S TEL=$P(TEL,"@")
 .I TEL[":" S TEL=$P(TEL,":",2)
 .I $L(TEL)>3 S END=1
 I TEL="" S TEL=0
 Q TEL
 ;
WAS(TEL) ; 
 N H,GLCALL,SHL,NP,A,WAS S H=$$^W4DZ
 S WAS=0
 S GLCALL=$$^W4GL("W4CALLID")_"("_H_")"
 ;
 S SHL="" F  S SHL=$O(@GLCALL@(SHL)) Q:SHL=""  D  Q:WAS
 .S NP="" F  S NP=$O(@GLCALL@(SHL,NP)) Q:NP=""  D  Q:WAS
 ..S A=$G(^(NP))
 ..S CALL=$P(A,"\")
 ..I TEL=CALL,$P(A,"\",3)=0 S WAS=1
 Q WAS
 
 
 
 
 
 
