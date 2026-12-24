WLMADVSR ; [ 13.08.25 11:43 ] [ 29.06.21 08:40 ] [ 15.07.15 18:03 ] 
 Q
 ;
SAVE(PRM) N (JB,%ARG,%REM,PRM,SCRN) D ^%L1TS
 D PUT^%W3DEB("WBADVSRC","SCRN=SCRN&PRM=PRM")
 S OK=$$^WLMSV2AN(SCRN,PRM)
 I OK'=1 Q OK
TV ;
 F I="LKMFNAME","LKMLNAME","LKMTZ","LKMTEL","LKMEMAIL" D
 .S @I=$$ANS(SCRN,I)
 ;
 D SRCHCUSTOM^WLMFUNC(LKMFNAME,LKMLNAME,LKMTZ,LKMTEL,$G(LKMEMAIL))
 ;
 S BSCARD=""
 S ERR=$$^WLMERR I ERR D CLRBSCARD^WLMCARD Q $$VWERR^WLMERR(ERR)
 ;
 K @$$^WLMVRM
 ;
 D CRVRM
 Q 1
 ;
 ;
CRVRM ;
 D ^%L1TS
 N GL D GL^WLMCON K @$$^WLMVRM
 N A,ZN,I S ZN="",I=0
 ;
 N N S N=""  F  S N=$O(@GL@(N)) Q:N=""  D
 .S A=$G(@GL@(N)) Q:A=""
 .I A[("</Customer>") D SETVRM
 .I A[("<Customer>") D INITVRM
 .I A["<CardNumber>" S CARD=$$ZN(A,"CardNumber")
 .I A["<CustomerId>" S CUSTID=$$ZN(A,"CustomerId")
 .I A["<FirstName>" S FNAME=$$ZN(A,"FirstName")
 .I A["<LastName>" S LNAME=$$ZN(A,"LastName")
 .I A["<CustomerMembershipExpire>" S TOKEF=$$ZN(A,"CustomerMembershipExpire")
 .I A["<Active>" S ACTIVE=$$ZN(A,"Active")
 Q
 ;
SETVRM ;
 I '$G(ACTIVE) Q
 I $$^WLMPARAM="ACT"!($$^WLMPARAM="CUSTNEW"),CARD'=-1 Q
 S I=I+1
 S @$$^WLMVRM@(I)=CARD_"\"_LNAME_" "_FNAME_"\"_CUSTID_"\"_ACTIVE_"\"_TOKEF
 Q
 ;
INITVRM ;
 S CARD=""
 S FNAME=""
 S LNAME=""
 S TOKEF=""
 S ACTIVE=""
 Q
 ;
ANS(COD,RKV)
 Q $$^WLMANS(COD,RKV)
 ;
ZN(A,EL) ;
 Q $$ZN^WLMGETVL(A,EL)
 ;
 
 
 
 
 
