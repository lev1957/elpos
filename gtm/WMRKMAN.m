WMRKMAN  ; [ 28.09.16 13:16 ] [ 27.09.16 18:31 ] [ 
 ;
 N (JB,%ARG,%REM,HZM,FUNC,CLCOD)
 ;
 D HEADER ; --> FLIN,BID,FS ( O FLIN U FLIN )
 ;
REPINFO()
 S STRIN="""BuyerName"":"_"""bname"""_","
 S STRIN="""DateTimeFrom"":"_"""01/01/2016"""_","
 S STRIN="""DateTimeTo"":"_"""31/12/2016"""_","
 S STRIN="""BuyerCode"":"_"""MASOF SHVA"""_","
 S STRIN="""Znumber"":"_"""323"""_","
 S STRIN="""TotalRevenueWithVAT"":"_"""323"""_","
 S STRIN="""TotalRevenueWithoutVAT"":"_"""323"""_","
 Q
MENU(HZM,JB)
 N (JB,%ARG,HZM)
 S CLCOD=$$MYCHCLIENT^W4HZMST(HZM) Q:CLCOD=""
 ;
 D HEADER ; --> FLIN,BID,FS
 ;
 S STRIN="BID="_BID
 S STRIN=STRIN_FS_"ClientCode="_CLCOD
 S STRIN=STRIN_FS_"Discount="_$J($$HNH^W4HZMST(HZM),2,2)
 S STRIN=STRIN_FS_"Service="_$J($$DMSH^W4HZMST(HZM),2,2)
 S STRIN=STRIN_FS_"Payments="_$$HZMPAYMENTS(HZM)
 S STRIN=STRIN_FS_"Items="_$$HZMITEMS(HZM)
 ;
 D FOOTER(STRIN,FLIN)
 D ^WMCHCON("sync",FLIN)
 Q
 ;
 ;
MENUITEM(ITM_CODE,ITM_NAME,ITM_PRICE,ITM_GRP)
 S STRIN="{""SKU"":"_"""_ITM_CODE_"""_","
 S STRIN="""Name"":"_"""_ITM_NAME_"""_","
 S STRIN="""PriceWithVAT"":"_"""_ITM_PRICE_"""_","
 S STRIN="""PriceWithoutVAT"":"_"""_ITM_PRICE_"""_","
 S STRIN="""Category"":"_"""_ITM_GRP_"""_"},"
 Q
 ;
 S STRIN=STRIN_FS_"Items="_$$BILLITEM("0",$$^%L1CNV("dpnfd lehia"),1,0)
 ;
 Q
 ;
 ;
GETCLDETS(HZM,CLCOD) ;
 N (JB,%ARG,HZM,CLCOD,MYCHER,MYCHER1)
 D HEADER ; --> FLIN,BID,FS
 S STRIN="BID="_BID
 S STRIN="ClientCode="_CLCOD
 ;
 D FOOTER(STRIN,FLIN)
 D ^WMCHCON("poll",FLIN)
 Q
 ;
 ;
 ;
HEADER ; --> FLIN,BID,FS : O FLIN U FLIN
 ;
 S MASOF=$E(^P1PRM("ASH","MASOF"),1,7)
 ;
 ;
 S FS="&" ;- FIELD SEPARATOR
 ;
 S FLIN="/tmp/mrkfile.txt"
 C FLIN:DELETE
 O FLIN:(WRITE:NEWVERSION:REWIND)
 U FLIN
 Q
 ;
 ;
FOOTER(STRIN,FLIN) ;
 W STRIN,!
 C FLIN
 ;;U 0 W STRIN,! H 4
 Q
 ;
 ;
HZMITEMS(HZM)
 N (JB,%ARG,HZM)
 N SUM S SUM=0,HZMITEMS=""
 ;
 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .N A S A=$G(^(I))
 .S CD=$P(A,"\")
 .I $$ISHNHP^W4HZMST(CD) S CD=0,ITEMNAME=$$^%L1CNV("hixtl dgpd") G C1
 .I CD'?1N.N S CD=0
 .S ITEMNAME=$$^%L1CNV($$ITEMNAME(A))
C1 .N QNT,ITEMPRC
 .S QNT=$$QNT(A) S:'QNT QNT=1
 .S ITEMPRC=$$ITEMPRC(A)
 .I 'ITEMPRC S ITEMPRC=$J(($$ITEMSUM(A)-$$ADDONPRC(A))/QNT,2,2)
 .I I=1 S HZMITEMS=HZMITEMS_$$BILLITEM(CD,ITEMNAME,QNT,ITEMPRC)
 .I I>1 S HZMITEMS=HZMITEMS_","_$$BILLITEM(CD,ITEMNAME,QNT,ITEMPRC)
 .S SUM=SUM+(QNT*ITEMPRC)
 .
 .N ADDON
 .S ADDONPRC=$$ADDONPRC(A)
 .
 .I $G(ADDONPRC) D
 ..S HZMITEMS=HZMITEMS_","_$$BILLITEM("0",$$^%L1CNV("zetqez"),"1",ADDONPRC)
 ..S SUM=SUM+ADDONPRC
 ;
 I $G(@$$^W4ORD@(HZM))="" Q ""
 S TSHL=$$TSHL(HZM)
 ;
 ;;S DIF=$$FRMT2INT(TSHL-SUM,100)
 ;;S DIF=$J(TSHL-SUM,2,2)
 ;;I DIF S HZMITEMS=$$BILLITEM("0","DISCOUNT","1",DIF)
 S HZMITEMS="["_HZMITEMS_"]"   ;;[]=JSON LIST
 ;
 Q HZMITEMS
 ;
 ;
BILLITEM(CD,ITEMNAME,QNT,ITEMPRC)
 N BILLITEM
 S BILLITEM="""Name"":"""_ITEMNAME_""""
 S BILLITEM=BILLITEM_",""Cost"":"_$J(ITEMPRC,2,2)
 S BILLITEM=BILLITEM_",""Quantity"":"_QNT
 S BILLITEM=BILLITEM_",""SerialID"":"_CD
 S BILLITEM=BILLITEM_",""Remarks"":"_""""""
 S BILLITEM=BILLITEM_",""Toppings"":"_""""""
 S BILLITEM="{"_BILLITEM_"}" ;;{}=JSON OBJECT VAR:VALUE "," -SEPARATOR
 Q BILLITEM
 ;
 ;
HZMPAYMENTS(HZM)
 ;;PAYSUM=SUM OF SPECIFIC PAYMENT
 ;;TIP=TIP SUM OF SPECIFIC PAYMENT
 ;;PAYDBY="Credit,Cash,Mycheck, ..."
 ;;HZMPAYUID="identifier  of payment in ^P1HZ to avoid doble insertion"
 ;;PAYSTATUS="Approved,Cancelled
 ;;-----------------------------------------------------------------------
 ;
 N HZMPAYMENTS S HZMPAYMENTS=""
 N SUM,TIP
 N A S A=$G(@$$^W4ORD@(HZM,"CB"))
 S CASH=$J($P(A,"\",2),2,2)
 S TIP=$J($P(A,"\",10),2,2)
 ;
 S HZMPAYMENTS=$$PAYTYPE(CASH,TIP,"Cash",1,"Approved")
 ;
 N N,N1 S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB",N)) Q:N=""  D
 .I N="CH" D
 ..S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"CB",N,N1)) Q:N1=""  D
 ...S SUM=$J($P($G(^(N1)),"*",1),2,2)
 ...S HZMPAYMENTS=HZMPAYMENTS_","_$$PAYTYPE(SUM,0,"Other",2_N1,"Approved")
 .I N="V" D
 ..S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"CB",N,N1)) Q:N1=""  D
 ...N A S A=$G(^(N1))
 ...S SUM=$J($P(A,"*",6),2,2)
 ...S VT="Credit"
 ...I '$P(A,"*",2) S VT="Mycheck"
 ...S HZMPAYMENTS=HZMPAYMENTS_","_$$PAYTYPE(SUM,0,VT,3_N1,"Approved")
 .I N="ASR" D
 ..S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"CB",N,N1)) Q:N1=""  D
 ...S SUM=$J($P($G(^(N1)),"*",4),2,2)
 ...S VT="Other"
 ...S HZMPAYMENTS=HZMPAYMENTS_","_$$PAYTYPE(SUM,0,VT,4_N1,"Approved")
 ;
 Q "["_HZMPAYMENTS_"]"
 ;
 ;
PAYTYPE(PAYSUM,TIP,PAYDBY,HZMPAYUID,PAYSTATUS)
 N PAYTYPE S PAYTYPE=""
 S PAYTYPE="""ItemAmount"""_":"_$J(PAYSUM,2,2)
 S PAYTYPE=PAYTYPE_","_"""ServiceAmount"""_":"_$J(TIP,2,2)
 S PAYTYPE=PAYTYPE_","_"""PaymentType"""_":"_""""_PAYDBY_""""
 S PAYTYPE=PAYTYPE_","_"""ID"""_":"_""""_HZMPAYUID_""""
 S PAYTYPE=PAYTYPE_","_"""Status"""_":"_""""_PAYSTATUS_""""
 S PAYTYPE="{"_PAYTYPE_"}" ;;{}=JSON OBJECT  VAR:VALUE ","- SEPARATOR
 Q PAYTYPE
 ;
 ;
QNT(A) ;
 Q $P(A,"\",5)
 ;
ADDONPRC(A)
 Q $J($P(A,"\",6),2,2)
 ;
ITEMPRC(A) ;
 Q $J($P(A,"\",4),2,2)
 ;
ITEMSUM(A) ;
 Q $J($P(A,"\",7),2,2)
 ;
FRMT2INT(N,M)
 Q $J(N,2,2)*M
 ;
ITEMNAME(A)
 N NM S NM=$P(A,"\",3)
 ;;S NM=$$RPL^%L1FRM(NM,"'","'\")
 ;;S NM=$$RPL^%L1FRM(NM,"""","""\")
 Q NM
 ;
SSHUL(HZM) ;
 Q $P(@$$^W4ORD@(HZM),"\",12)+$P(@$$^W4ORD@(HZM),"\",17)
 ;
TSHL(HZM)
 Q $J($P(@$$^W4ORD@(HZM),"\",11),2,2)
 ;
ITRA(HZM) Q $J($$TSHL(HZM)-$$SSHUL(HZM),2,2)
 
 
 
 
 
 
 
 
 
