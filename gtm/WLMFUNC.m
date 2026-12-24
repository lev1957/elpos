WLMFUNC ; [ 28.08.25 13:14 ] [ 21.08.25 10:10 ] [ 18.08.25 10:38 ] 
 ;-----------LKMPOP funcs-------------------
 ;
SRCHCUSTOM(LKMNAME,LKMTZ,LKMTEL,LKMEMAIL)
 N (JB,%ARG,%REM,LKMNAME,LKMTZ,LKMTEL,LKMEMAIL,LKMER,LKMER1)
 ;
 I $$LKMLOCAL^W4PRM D  Q
 .
 ;
 I '$D(TSS) D ^%L1TS
 S LKMNAME=$TR(LKMNAME,TS0,TSS)
 S LKMTEL=$TR(LKMTEL,"-","")
 ;
 S FUNC="SearchCustomer"
 ;
 D HEADER(FUNC) ; --> O FL
 ;
 W "<xSearch>",!
 W "    <SearchShelly Name="""_LKMNAME_""""
 W "    Mobile="""_LKMTEL_""""
 W "    Email="""_$G(LKMEMAIL)_""""
 W "    Zehut="""_LKMTZ_""" />",!
 W "</xSearch>",!
 D FOOTER(FUNC)
 D ^WLMCON(FUNC,FL)
 Q
 ;
 ;
ACTCARD(CARD,LKHID)
 N (JB,%ARG,CARD,LKHID,LKMLER,LKMER1)
 S FUNC="AttachCard"
 D HEADER(FUNC)
 W "    <CardNumber>"_CARD_"</CardNumber>",!
 W "    <CustomerId>"_LKHID_"</CustomerId>",!
 D FOOTER(FUNC)
 D ^WLMCON(FUNC,FL)
 Q
 ;
 ;
CANCARD(CARD)
 N (JB,%ARG,CARD,LKMER,LKMER1)
 S FUNC="CancelCard"
 D HEADER(FUNC)
 W "    <CardNumber>"_CARD_"</CardNumber>",!
 D FOOTER(FUNC)
 D ^WLMCON(FUNC,FL)
 Q
 ;
 ;
CHLKHCARD(CARD,LKHID)
 N (JB,%ARG,CARD,LKHID,LKMER,LKMER1)
 S FUNC="ChangeCustomerCard"
 D HEADER(FUNC)
 W "    <CustomerId>"_LKHID_"</CustomerId>",!
 W "    <NewCardNumber>"_CARD_"</NewCardNumber>",!
 D FOOTER(FUNC)
 D ^WLMCON(FUNC,FL)
 Q
 ;
 ;
LKHCR(CARD,LKHID)
 N (JB,%ARG,CARD,LKHID,LKMER,LKMER1)
 S FUNC="CreateNewCustomerAttachCard"
 D HEADER(FUNC)
 W "    <CardNumber>"_CARD_"</CardNumber>",!
 W "    <xCustomer>",!
 D LKHDET(CRD,LKHID)
 W "    </xCustomer>",!
 D FOOTER(FUNC)
 D ^WLMCON(FUNC,FL)
 Q
 ;
 ;
LKHUPD(CARD,LKHID,CUSTID)
 N (JB,%ARG,CARD,LKHID,CUSTID,LKMER,LKMER1)
 S FUNC="UpdateCustomer"
 D HEADER(FUNC)
 W "    <xCustomer>",!
 D LKHDET(CARD,LKHID,$G(CUSTID))
 W "    </xCustomer>",!
 D FOOTER(FUNC)
 D ^WLMCON(FUNC,FL)
 Q
 ;
 ;
LKHSTAT(CARD)
 N (JB,%ARG,CARD,LKMER,LKMER1)
 ;
 S GL=$$GL^WLKM
 ;
 I $$LKMLOCAL^W4PRM D  Q
 .S LKMNAME=$$LKH^W4L(CARD,GL)
 .I LKMNAME="" S LKMER="CLUBCUSTNOTDEFINED",LKMER1="" Q
 .N GL S GL=$$GL^WLKM
 .N I F I="LKH","TZ","TEL","EMAIL","PELE","IR","KTV","BAIT","DIRA","KOMA","CNISA","JOMH","LKMNKD" D
 ..N CMD S CMD="S "_I_"=$$"_I_"^W4L(CARD,GL)"
 ..X CMD
 .
 .S LKMNAME=LKH
 .S LKMCARD=CARD
 .S KTOV=KTV
 .D CRTMPDET^WLMSTAT("CUSTDET")
 ;
 S FUNC="RequestStatus"
 D HEADER(FUNC)
 W "    <CardNumber>"_CARD_"</CardNumber>",!
 D FOOTER(FUNC)
 D ^WLMCON(FUNC,FL)
 Q
 ;
 ;
SSHUL(HZM) ;
 Q $$SHUL^W4HZMST(HZM)+$$SHULA^W4HZMST(HZM)
 ;
TSHL(HZM)
 Q $$TSHL^W4HZMST(HZM)
 ;
ITRA(HZM) Q $$TSHL(HZM)-$$SSHUL(HZM)
 ;
NOMOD(A) ;
 I A["\@@" Q 1
 Q 0
 ;
FMTDAT(DAT) ;
 Q $TR($P(DAT,".",1,2)_".20"_$P(DAT,".",3),".","/")
 ;
DAT(VL) ;
 Q $$BSL^WLMDAT(VL)
 ;
 ;
HEADER(FUNC);
 S FL=$$FLIN^WLMZPRM
 C FL:DELETE
 O FL:(WRITE:NEWVERSION:REWIND:GROUP="rw")
 U FL
 W "<?xml version=""1.0"" encoding=""utf-8""?>",!
 W "<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"""
 W " xmlns:xsd=""http://www.w3.org/2001/XMLSchema"""
 W " xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">",!
 W " <soap:Body>",!
 W "     <"_FUNC_" xmlns=""https://api.shellyonline.net/API/Alpos.asmx"">",!
 W "         <User>"_$$UID^WLMZPRM_"</User>",!
 W "         <Password>"_$$PWD^WLMZPRM_"</Password>",!
 Q
 ;
FOOTER(FUNC);
 W "  </"_FUNC_">",!
 W " </soap:Body>",!
 W "</soap:Envelope>",!
 C FL
 Q
 ;
LKHDET(CARD,LKH,CUSTID)
 W "<Customer "
 W " CustomerId="""_$G(CUSTID)_""" "
 W " Zehut="""_$$TZ^W4L(LKH)_""" "
 N LKNM,FNAME,LNAME
 S LKNM=$$SPA^%L1FRM($$LKH^W4L(LKH))
 ;
 S FNAME=$P(LKNM," ",$L(LKNM," "))
 S LNAME=$P(LKNM," ",1,$L(LKNM," ")-1)
 W " Name="""_$$HB(NAME)_""" "
 I $$JOMH^W4L(LKH) W " BirthDate="""_$$DAT($$JOMH^W4L(LKH))_""" "
 ;
 W " Street="""_$$HB($$KTV^W4L(LKH))_""" "
 W " Mobile="""_$TR($$PELE^W4L(LKH),"-","")_""" "
 W " Email="""_$$FUNC^%UCASE($$EMAIL^W4L(LKH))_""" "
 ;; " JoinDate="
 W " CardNumber="""_CARD_""" "
 W "  />"
 ;
 Q  ;
 ;
 ;
HB(TXT) ;
 I '$D(TSS) D ^%L1TS
 S TXT=$TR(TXT,"""&?='","")
 Q $TR($$INVH^%L1FRM(TXT),TS0,TSS)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
