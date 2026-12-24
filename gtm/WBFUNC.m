WBFUNC ; [ 12.11.24 18:51 ] [ 08.02.18 18:54 ] [ 23.01.18 14:27 ] 
 ;-----------BZLPOP funcs-------------------
 ;
SRCHCUSTOM(B1FNAME,B1LNAME,B1TZ,B1TEL,B1EMAIL)
 N (JB,%ARG,%REM,B1FNAME,B1LNAME,B1TZ,B1TEL,B1EMAIL,BZLER,BZLER1)
 D PUT^%W3DEB("WBFUNC-SRCHCUSTOM","B1FNAME=B1FNAME&B1LNAME=B1LNAME")
 I '$D(TSS) D ^%L1TS
 ;;S B1FNAME=$$HB($G(B1FNAME))
 ;;S B1LNAME=$$HB($G(B1LNAME))
 S B1FNAME=$TR(B1FNAME,TS0,TSS)
 S B1LNAME=$TR(B1LNAME,TS0,TSS)
 S B1TEL=$TR(B1TEL,"-","")
 ;
 ;;D PUT^%W3DEB("WBFUNC-SRCHCUSTOM","B1FNAME=B1FNAME&B1LNAME=B1LNAME")
 ;
 S FUNC="SearchCustomer"
 ;
 D HEADER(FUNC) ; --> O FL
 ;
 W "<xSearch>",!
 W "    <SearchShelly FirstName="""_B1FNAME_""""
 W "    LastName="""_B1LNAME_""""
 W "    Mobile="""_B1TEL_""""
 W "    Email="""_$G(B1EMAIL)_""""
 W "    Zehut="""_B1TZ_""" />",!
 W "</xSearch>",!
 W "<HowManyRecordsPerPage>1000</HowManyRecordsPerPage>",!
 W "<PageNumber>1</PageNumber>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
QCKSRC(B1STR)
 N (JB,%ARG,B1STR,BZLER,BZLER1)
 S FUNC="QuickIdentity"
 D HEADER(FUNC)
 W "<SearchString>"_B1STR_"</SearchString>"
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
ACTCRD(CRD,LKHID)
 N (JB,%ARG,CRD,LKHID,BZLER,BZLER1)
 S FUNC="AttachCard"
 D HEADER(FUNC)
 W "    <CardNumber>"_CRD_"</CardNumber>",!
 W "    <CustomerId>"_LKHID_"</CustomerId>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
CANCRD(CRD)
 N (JB,%ARG,CRD,BZLER,BZLER1)
 S FUNC="CancelCard"
 D HEADER(FUNC)
 W "    <CardNumber>"_CRD_"</CardNumber>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
CHLKHCRD(CRD,LKHID)
 N (JB,%ARG,CRD,LKHID,BZLER,BZLER1)
 S FUNC="ChangeCustomerCard"
 D HEADER(FUNC)
 W "    <CustomerId>"_LKHID_"</CustomerId>",!
 W "    <NewCardNumber>"_CRD_"</NewCardNumber>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
LKHCR(CRD,LKHID)
 N (JB,%ARG,CRD,LKHID,BZLER,BZLER1)
 S FUNC="CreateNewCustomerAttachCard"
 D HEADER(FUNC)
 W "    <CardNumber>"_CRD_"</CardNumber>",!
 W "    <xCustomer>",!
 D LKHDET(CRD,LKHID)
 W "    </xCustomer>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
LKHUPD(CRD,LKHID,CUSTID)
 N (JB,%ARG,CRD,LKHID,CUSTID,BZLER,BZLER1)
 S FUNC="UpdateCustomer"
 D HEADER(FUNC)
 W "    <xCustomer>",!
 D LKHDET(CRD,LKHID,$G(CUSTID))
 W "    </xCustomer>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
LKHSTA(CRD)
 N (JB,%ARG,CRD,BZLER,BZLER1)
 S FUNC="RequestStatus"
 D HEADER(FUNC)
 W "    <CardNumber>"_CRD_"</CardNumber>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
LKHGETDATA(CRD)
 N (JB,%ARG,CRD,BZLER,BZLER1)
 S FUNC="GetCustomerData"
 D HEADER(FUNC)
 W "     <CardNumber>"_CRD_"</CardNumber>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
LKHLODD(CRD,DEB)
 N (JB,%ARG,CRD,DEB,BZLER,BZLER1)
 D PUT^%W3DEB("WBFUNC-LKHLODD","CRD=CRD&DEB=DEB")
 S FUNC="LoadPrePaidCard"
 D HEADER(FUNC)
 W "    <CardNumber>"_CRD_"</CardNumber>",!
 W "     <LoadValue>"_DEB_"</LoadValue>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
LKHCAND(CRD,REFID)
 N (JB,%ARG,CRD,REFID,BZLER,BZLER1)
 S FUNC="CancelPrePaidLoad"
 D HEADER(FUNC)
 W "    <CardNumber>"_CRD_"</CardNumber>",!
 W "     <ShellyReferenceId>"_REFID_"</ShellyReferenceId>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
LKHDEBSTA(CRD)
 N (JB,%ARG,CRD,BZLER,BZLER1)
 S FUNC="PrePaidStatus"
 D HEADER(FUNC)
 W "    <CardNumber>"_CRD_"</CardNumber>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 Q
 ;
LKHDET(CRD,LKH,CUSTID)
 W "<Customer "
 W " CustomerId="""_$G(CUSTID)_""" "
 W " Zehut="""_$$TZ^W4L(LKH)_""" "
 N LKNM,FNAME,LNAME
 S LKNM=$$SPA^%L1FRM($$LKH^W4L(LKH))
 ;
 S FNAME=$P(LKNM," ",$L(LKNM," "))
 S LNAME=$P(LKNM," ",1,$L(LKNM," ")-1)
 W " FirstName="""_$$HB(FNAME)_""" "
 W " LastName="""_$$HB(LNAME)_""" "
 I $$JOMH^W4L(LKH) W " BirthDate="""_$$DAT($$JOMH^W4L(LKH))_""" "
 ;;W " Anniversary="""_$$DAT($$JOMNS^W4L(LKH))_""" "
 ;;W " GendersId="""" "
 ;;W " CitiesId="
 ;
 W " Street="""_$$HB($$KTV^W4L(LKH))_""" "
 ;W " StreetNumber="
 ;W " POBox="
 ;W " ZipCode="
 ;W " Phone="
 W " Mobile="""_$TR($$PELE^W4L(LKH),"-","")_""" "
 W " Email="""_$$FUNC^%UCASE($$EMAIL^W4L(LKH))_""" "
 ;W " JoinDate="
 ;;W " CardNumber="""_CRD_""" "
 W "  />"
 ;
 Q ;;
 ;;---------------ORDER funcs-------------------------
GETBNF(HZM)
 N (JB,%ARG,HZM,BZLER,BZLER1)
 S FUNC="CreateInvoice"
 S @$$^W4GL("BZLPY")@(HZM,"SENDBILL")=$ZD($H,"DD.MM.YY  24:60")
 S CRD=$$BSCARD^W4HZMST(HZM)
 S COUP=""
 ;
 D HEADER(FUNC)
 ;
 W "     <xInvoice>"
 D HZMDET(HZM)
 W "     </xInvoice>",!
 W "     <CardNumber>"_CRD_"</CardNumber>",!
 W "     <InvoiceNumber>"_HZM_"</InvoiceNumber>",!
 W "     <CouponCode>"_COUP_"</CouponCode>",!
 ;
 D FOOTER(FUNC)
 ;
 D ^WBCON(FUNC,FL)
 Q
 ;
 ;
CANINV(HZM)
 N (JB,%ARG,HZM,BZLER,BZLER1)
 I HZM>0,$D(@$$^W4ORD@(HZM,"CANINV")) Q
 S FUNC="CancelInvoice"
 S CRD=$$BSCARD^W4HZMST(HZM)
 D HEADER(FUNC)
 W "    <CardNumber>"_CRD_"</CardNumber>",!
 W "     <InvoiceNumber>"_HZM_"</InvoiceNumber>",!
 D FOOTER(FUNC)
 D ^WBCON(FUNC,FL)
 S @$$^W4ORD@(HZM,"CANINV")=$ZD($H,"DD.MM.YY  24:60")
 Q
 ;
CLINV(HZM)
 N (JB,%ARG,HZM,BZLER,BZLER1)
 S FUNC="CloseInvoiceAndUseCredits"
 S @$$^W4GL("BZLPY")@(HZM,"SENDBILL")=$ZD($H,"DD.MM.YY  24:60")
 S CRD=$$BSCARD^W4HZMST(HZM)
 I 'CRD,$D(@$$^W4ORD@(HZM,"BSL","PAY",1,"CARD"))#2 S CRD=^("CARD")
 S CRED=+$G(@$$^W4ORD@(HZM,"BSL","NKDPAY"))
 ;
 D HEADER(FUNC)
 ;
 W "     <xInvoice>"
 D HZMDET(HZM)
 W "     </xInvoice>",!
 W "     <CardNumber>"_CRD_"</CardNumber>",!
 W "     <InvoiceNumber>"_HZM_"</InvoiceNumber>",!
 W "     <CreditsToUse>"_CRED_"</CreditsToUse>",!
 ;
 D FOOTER(FUNC)
 ;
 D ^WBCON(FUNC,FL)
 Q
 ;
 ;
PAYPPC(HZM,CRD,PAYVL)
 N (JB,%ARG,HZM,CRD,PAYVL,BZLER,BZLER1)
 S FUNC="PayWithPrePaidCard"
 S @$$^W4GL("BZLPY")@(HZM,"PAYPPC")=$ZD($H,"DD.MM.YY  24:60")
 ;;S CRD=$$BSCARD^W4HZMST(HZM)
 ;;S PAYVL=""
 ;
 D HEADER(FUNC)
 ;
 W "     <CardNumber>"_CRD_"</CardNumber>",!
 W "     <InvoiceNumber>"_HZM_"</InvoiceNumber>",!
 W "     <PayValue>"_PAYVL_"</PayValue>",!
 ;
 D FOOTER(FUNC)
 ;
 D ^WBCON(FUNC,FL)
 Q
 ;
 ;
CANPPC(CRD,BZLREFID)
 N (JB,%ARG,CRD,BZLREFID,BZLER,BZLER1)
 S FUNC="CancelPrePaidPayment"
 ;
 D HEADER(FUNC)
 ;
 W "     <CardNumber>"_CRD_"</CardNumber>",!
 W "     <ShellyReferenceId>"_BZLREFID_"</ShellyReferenceId>",!
 ;
 D FOOTER(FUNC)
 ;
 D ^WBCON(FUNC,FL)
 Q
 ;
 ;
HZMDET(HZM)
 N NMB S NMB=$$NMB^W4HZMST(HZM)
 W "<Invoice "
 W "  InvoiceNumber="""_HZM_""""
 W "  TableNumber="""_NMB_""""
 W "  NumberOfDiners="""_$$SOAD^W4HZMST(HZM)_""""
 W "  OrderType="""_$S($L(NMB)>3:3,$$TAW^W4DLPK(NMB):2,1:3)_"""" ;;1-rest 2-TAW 3- DLV
 ;
 N ZMANK S ZMANK=$$ZMANK^W4HZMST(HZM)
 N DAT S DAT=$P(ZMANK,"  ")
 S DAT=$TR($P(DAT,".",1,2)_".20"_$P(DAT,".",3),".","/")
 ;
 W "  OpenDate="""_DAT_" "_$P(ZMANK,"  ",2)_""""
 W "  WaiterName="""_$$HB($$^W4NAME($$MKBL^W4HZMST(HZM)))_""""
 W "  xmlns="""""_" >",!
 ;
 D HZMITEMS(HZM)
 W "</Invoice>"
 Q
 ;
 ;
HZMITEMS(HZM,PR)
 N (JB,%ARG,HZM,PR)
 S SUMITEMS=0
 N SUM S SUM=0
 ;
 S KF=1
 ;
 S TSHL=$$TSHL^W4HZMST(HZM)
 S HNH=$$HNH^W4HZMST(HZM)
 S DMSH=$$DMSH^W4HZMST(HZM)
 ;
 ;;I TSHL+HNH-DMSH D
 .S KF=TSHL/(TSHL+HNH-DMSH)
 ;
 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .N A S A=$G(^(I))
 .I $G(PR),$$NOMOD(A) Q
 .S CD=$P(A,"\")
 .I '$$ISNUM^%L1FRM(CD) Q
 .N QN,PRC S QN=$$QNT(A),PRC=$$ITEMPRC(A)
 .S SUM=$J(QN*PRC,2,2)
 .S HRP=$P(A,"\",8)
 .S AH=$P($G(@$$^W4ORD@(HZM,I+1)),"\")
 .I $E(AH)'="-",AH'["%" S AH=0
 .E  S AH=+$E(AH,2,10)
 .S KF1=(100-AH)*KF
 .S AH1=100-KF1
 .S SUM=QN*PRC*(100-AH1)*.01
 .
 .D XMLITEM(CD,$$ITEMNAME(A),QN,PRC,$J(AH1,2,2),$J(SUM,2,2),"D")
 .
 .I HRP'="" D
 ..D XMLITEM("0",HRP,1,0,0,0,"I")
 .
 .S N="" F  S N=$O(@$$^W4ORD@(HZM,I,N)) Q:N=""  I N D
 ..N STT S STT=$G(^(N))
 ..I $D(^(N))>9 D  Q
 ...N K F K=1:1 Q:'$D(@$$^W4ORD@(HZM,I,N,K))  D
 ....S B=$G(^(K))
 ....I $P(B,"\") D  Q
 .....S CDT=$P(B,"\")
 .....S NAMET=$P(B,"\",2)
 .....S QNT=$P(B,"\",3)
 .....S PRCT=$P(B,"\",7)
 .....S SUMT=$J(QNT*PRCT*(100-AH1)*.01,2,2)
 .....D XMLITEM(CDT,NAMET,QNT,PRCT,$J($G(AH1),2,2),SUMT,"S")
 ....
 ....S CDT=$P(B,"\",4)
 ....S NAMET=$P(B,"\",5)
 ....S QNT=$P(B,"\",3)
 ....S PRCT=$P(B,"\",7)
 ....S SUMT=$J(QNT*PRCT*(100-AH1)*.01,2,2)
 ....D XMLITEM(CDT,NAMET,QNT,PRCT,$J($G(AH1),2,2),SUMT,"S")
 ..
 ..S NAMET=$P(STT,"\")
 ..S PRCT=$P(STT,"\",2)
 ..S QNT=$P(STT,"\",3)
 ..S SUMT=$J(QNT*PRCT*(100-AH1)*.01,2,2)
 ..D XMLITEM(N,NAMET,QNT,PRCT,$J($G(AH1),2,2),SUMT,"S")
 .W "</Item>",!
 ;
 N PRC S PRC=-$$SHNH^W4HZMST(HZM)+$$TOTDMS^W4HZMST(HZM)
 D XMLITEM("0","zegpd",1,$J(PRC,2,2),0,$J(PRC,2,2),"D")
 W "</Item>",!
 Q
 ;
 ;
XMLITEM(CD,ITEMNAME,QNT,ITEMPRC,AHP,SUM,ITEMTYPE)
 S ITEMNAME=$$HB(ITEMNAME)
 ;
 W "  <Item "
 W "     Makat="""_CD_""""
 W "     Name="""_ITEMNAME_""""
 W "     Qty="""_QNT_""""
 W "     OriginalPrice="""_$J(ITEMPRC,2,2)_""""
 W "     DiscountPercentInPos="""_$J(AHP,5,5)_""""
 W "     FinalPrice="""_$J(SUM,2,2)_""""
 W "     ItemType="""_ITEMTYPE_""""  ;;D - dish S - supplement I - instruction
 N SUG S SUG=$$SUG^W4P(CD)
 W "   CategoryId="""_+SUG_""""
 W "   CategoryName="""_$$HB($G(@$$^W4GL("PARSUG")@(+SUG)))_""""
 I ITEMTYPE'="D" W "   />",!
 I ITEMTYPE="D" W "   >",!
 Q
 ;
QNT(A) ;
 Q $P(A,"\",5)
 ;
ADDONPRC(A)
 Q $P(A,"\",6)
 ;
ITEMPRC(A) ;
 Q $P(A,"\",4)
 ;
F2I(N,M)
 Q $J(N,M,M)*(10**M)
 ;
ITEMNAME(A)
 Q $P(A,"\",3)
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
HB(TXT) ;
 I '$D(TSS) D ^%L1TS
 ;;S A=Q $TR($$INVH^%L1FRM(TXT),TS0,TS1)
 S TXT=$TR(TXT,"""&?='","")
 Q $TR($$INVH^%L1FRM(TXT),TS0,TSS)
 ;;Q $TR(TXT,TS0,TSS)
 ;
FMTDAT(DAT) ;
 Q $TR($P(DAT,".",1,2)_".20"_$P(DAT,".",3),".","/")
 ;
DAT(VL) ;
 Q $$BSL^WBDAT(VL)
 ;
 ;
HEADER(FUNC);
 S FL=$$FLIN^WBZPRM
 C FL:DELETE
 O FL:(WRITE:NEWVERSION:REWIND:GROUP="rw")
 U FL
 W "<?xml version=""1.0"" encoding=""utf-8""?>",!
 W "<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"""
 W " xmlns:xsd=""http://www.w3.org/2001/XMLSchema"""
 W " xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"">",!
 W " <soap:Body>",!
 W "     <"_FUNC_" xmlns=""https://api.shellyonline.net/API/Alpos.asmx"">",!
 ;;W "     <"_FUNC_" xmlns=""http://testapi.shellyonline.net/api/demopos.asmx"">",!
 W "         <User>"_$$UID^WBZPRM_"</User>",!
 W "         <Password>"_$$PWD^WBZPRM_"</Password>",!
 Q
 ;
FOOTER(FUNC);
 W "  </"_FUNC_">",!
 W " </soap:Body>",!
 W "</soap:Envelope>",!
 C FL
 Q
 
 
 
 
 
 
