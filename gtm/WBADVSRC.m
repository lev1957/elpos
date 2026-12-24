WBADVSRC ; [ 15.07.15 18:03 ] [ 12.07.15 10:24 ] [ 23.06.15 06:12 ]
 Q
 ;
SAVE(PRM) N (JB,%ARG,%REM,PRM,SCRN) D ^%L1TS
 D PUT^%W3DEB("WBADVSRC","SCRN=SCRN&PRM=PRM")
 S OK=$$^WBSV2ANS(SCRN,PRM)
 I OK'=1 Q OK
TV ;
 F I="B1FNAME","B1LNAME","B1TZ","B1TEL","B1EMAIL" D
 .S @I=$$ANS(SCRN,I)
 ;
 D SRCHCUSTOM^WBFUNC(B1FNAME,B1LNAME,B1TZ,B1TEL,$G(B1EMAIL))
 ;
 S BSCARD=""
 S ERR=$$^WBERR I ERR D CLRBSCARD^WBCARD Q $$VWERR^WBERR(ERR)
 ;
 K @$$^WBVRM
 ;
 D CRVRM
 Q 1
 ;
 ;
CRVRM ;
 D ^%L1TS
 N GL D GL^WBCON K @$$^WBVRM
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
 I $$^WBPARAM("ACT")!$$^WBPARAM("CUSTNEW"),CARD'=-1 Q
 S I=I+1
 S @$$^WBVRM@(I)=CARD_"\"_LNAME_" "_FNAME_"\"_CUSTID_"\"_ACTIVE_"\"_TOKEF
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
 Q $$^WBANS(COD,RKV)
 ;
ZN(A,EL) ;
 Q $$ZN^WBGETVL(A,EL)
 ;
