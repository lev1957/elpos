WLMERR(ERR) ; [ 12.08.25 11:39 ] [ 29.06.21 09:05 ] [ 22.06.15 15:04 ] 
 N (JB,%ARG,%REM,ERR)
 ;
 I $$LKMLOCAL^W4PRM D  G ER
 .S ER=$P($G(ERR),"\")
 .S NMER1=$P($G(ERR),"\",2)
 ;
 D ^%L1TS
 S MYDVN=$$^W4MYDVN,UR=1
 D GL^WLMCON
 N A D INIT
 S END=0
 ;
 N N S N=""  F  S N=$O(@GL@(N)) Q:N=""  D  Q:END
 .S A=$G(@GL@(N)) Q:A=""
 .I A[("<UID>") S ER=$$^WLMGETVL("UID")
 .I A[("<Description>") S NMER=$$FUNC^%UCASE($$^WLMGETVL("Description"))
 .I A[("<Name>") S NMER1=$$^WLMGETVL("Name")
 .I A[("<HandledError>") D INIT
 .I A[("</HandledError>") S END=1
 ;
 I ER S NMER1=$TR(NMER1,TSS,TS0)
 I ER,NMER1="" S NMER1=NMER
 ;
ER ;
 I ER Q ER_"\"_NMER1
 Q "OK"
 ;
 ;
INIT ;
 S ER=""
 S NMER=""
 S NMER1=""
 Q
 ;
VWERR(ERR) ;
 Q "ERR\"_ERR
 
 
 
