WBERR(STAM) ; [ 22.06.15 15:04 ] [ 08.06.15 09:54 ] [ 26.05.15 13:44 ]
 N (JB,%ARG,%REM) D ^%L1TS
 S MYDVN=$$^W4MYDVN,UR=1
 D GL^WBCON
 N A D INIT
 S END=0
 ;
 N N S N=""  F  S N=$O(@GL@(N)) Q:N=""  D  Q:END
 .S A=$G(@GL@(N)) Q:A=""
 .I A[("<UID>") S ER=$$^WBGETVL("UID")
 .I A[("<Description>") S NMER=$$FUNC^%UCASE($$^WBGETVL("Description"))
 .I A[("<Name>") S NMER1=$$^WBGETVL("Name")
 .I A[("<HandledError>") D INIT
 .I A[("</HandledError>") S END=1
 ;
 I ER S NMER1=$TR(NMER1,TSS,TS0)
 I ER,NMER1="" S NMER1=NMER
 ;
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
