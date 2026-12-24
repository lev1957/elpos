W3ORDA ; [ 28.07.25 10:30 ] [ 27.07.25 10:55 ] [ 26.07.25 05:01 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 I '$G(HZM),'$G(ORD) Q
 I $G(HZM),'$$WEBORD^W4HZMST(HZM) D 
 ;
 I $G(HZM),'$G(ORD) D 
 .S ORD=$$HZMLAK^W4HZMST(HZM)
 .I $E(ORD)="W" S ORD=$E(ORD,2,20)
 ;
 I '$G(ORD) Q
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<p style=""font-size:"_$$^W3FSZ(16)_";color:brown"" >"
  I $G(HZM) W $$^%W1DICT("ORDER")_" "_HZM_"<br><br>"
  W $$^%W1DICT("WEBORDNUMBER")_" "_ORD_"<br><br>"
 W "</p>",!
 ;
 D OPTB
 ;
 D TR("NMB","CUSTCODE",1)
 D TR("NAME","CUSTOMNAME",2)
 D TR("STREET","STREET",3)
 D TR("DATCB","RECEIVED",4)
 D TR("DAT","TODATE",5)
 D TR("SHAA","TOTIME",6)
 D TR("ADSHAA","ADSHAA",63)
 D TR("COMMENT","COMMENT",7)
 D TR("HNH","DISCOUNT",8)
 D TR("DMSH","DLVCHARGE",9)
 D TR("TSH","TOPAY",11)
 D TR("SHUL","PAID",12)
 D TR("FLOOR","FLOOR",13)
 D TR("FLAT","FLAT",14)
 D TR("HOME","HOME",15)
 ;
 D TR("ENTRANCE","ENTRANCE",16)
 D TR("SHULA","CREDIT",17)
 D TR("MKBL","RECEIVER",18)
 D TR("HNH2","HNH2",19)
 D TR("CODTS","KINDOFPAYMENT",21)
 D TR("DMSAH","DMSAH",23)
 D TR("SOAD","CUSTOMERSNUMBER",24)
 D TR("LASTUPDATE","LASTUPDATE",26)
 D TR("CUST","CREDITCUSTCODE",27)
 D TR("DATK","CSRDATE",29)
 D TR("CITY","CITY",31)
 D TR("PELE","PELE",32)
 ;;D TR("MHMIN",33)
 D TR("CMHD","COMMENT2ADR",34)
 ;;D TR("MHCNC",37)
 D TR("AHUZ","DISCOUNTPERCENT",38)
 ;;D TR("HRA2","COMMENT2",44)
 D TR("CIBCOMP","CIBUSCOMP",45)
 D TR("CIBCARD","CIBUSCARD",46)
 D TR("COMP","COMPANY",47)
 D TR("CREDCARD","CREDITCARD",48)
 D TR("CREDMMYY","CREDMMYY",49)
 D TR("CREDTZ","CREDITID",50)
 D TR("MKR","ORDERSOURCE",51)
 D TR("TNBCOMP","TNBCOMP",52)
 D TR("TNBCARD","TNBCARD",53)
 D TR("TNBPAY","TNBPAY",54)
 D TR("PSL","COURIER",55)
 D TR("EMAIL","EMAIL",56)
 D TR("MIKUD","ZIP",57)
 D TR("FAX","FAX",58)
 D TR("TELB","TEL",59)
 D TR("HZMLAK","CUSTOMERORDER",60)
 D TR("CREDCVV2","CVV",61)
 D TR("CREDSUM","CREDSUM",62)
 D TR("TZ","TZ",64)
 ;;D TR("CMNTIN",65)
 D TR("CASH","CASH",67)
 D TR("CIBPAY","CIBUSPAY",68)
 ;;D TR("POOLED","POOLED",70)
 ;;D TR("MYDIC",71)
 D TR("CPHPAY","CPHPAY",73)
 D TR("KINDORD","KINDOFORDER",75)
 D TR("MKR1","MKR1",76)
 D TR("MKRNOM","MKRNOM",77)
 W "</table>",!
 ;
 N PRTR S PRTR=0
 S PC=1
 S GL=$$GL
 K @$$^W3TMPORD
 M @$$^W3TMPORD@(ORD)=@$$GL@(ORD)
 W "<p></p>",!
 ;
 I '$G(%ARG("PNIM")) D
 .W "<p "_$$INV^%W1ALIGN_">"
 . W "<button onClick=""ClickPnim()"" >"_$$^%W1DICT("SHOWINSIDE")_"</button>"
 .W "</p>" 
 .
 .D BDORD^W3ORDVW(ORD)
 .W "</table>",!
 ;
 I $G(%ARG("PNIM")) D
 .W "<p "_$$INV^%W1ALIGN_">"
 . W "<button onClick=""ClickPnim()"" >"_$$^%W1DICT("SHOW2USER")_"</button>"
 .W "</p>" 
 .D BDORD(ORD)
 ;
 K @$$^W3TMPORD@(ORD)
 ;
 W "<p></p>",!
 D ^W4BCK
 Q
 ;
 ;
OPTB ;
 W "<table cellspacing=""0"" cellpadding=""3"" >",!
 Q
 ;
GL()
 Q $$^W4GL("W3ORDA")
 ;
TR(COD,NAME,NFLD)
 N A S A=$G(@$$GL@(ORD))
 W "<tr>"
  W "<td>"
   W NFLD
  W "</td>"
  W "<td>"
   W COD
  W "</td>"
  W "<td>"
   W $$^%W1DICT(NAME)
  W "</td>"
  W "<td style=""color:brown;font-weight:bold"">"
   ;;S CMD="S RKV=$$"_COD_"^W3HZMST("_ORD_")"
   S RKV=$P(A,"~",NFLD)
   ;
   ;;X CMD
   W $$H2U^%L1FRM(RKV)
   I COD="MKR" W $$H2U^%L1FRM($$MKR1^W3HZMST(ORD)) 
  W "</td>"
 W "</tr>",!
 Q
 ;
 ;
BDORD(ORD) ;
 N I,A 
 W "<table cellspacing=""0"" cellpadding=""3"" >",!
  W "<tr style=""font-size:"_$$^W3FSZ(9)_""" align=""center"" >"
   F I=" ",1:1:20 W "<td>"_I_"</td>"
  W "</tr>",!
  ;
  N N S N="" F  S N=$O(@$$GL@(ORD,N)) Q:N=""  I N D
  .S A=$G(^(N))
  .W "<tr>"
  . W "<td style=""font-size:"_$$^W3FSZ(9)_""">"_N_"</td>"
  . F I=1:1:20 D
  .. W "<td>"_$$H2U^%L1FRM($P(A,"~",I))_"</td>"
  .W "</tr>",!
  W "</table>",! 
  ;
  W "<p>&nbsp;</p>",!
  ;
  D OPTB
  S N="" F  S N=$O(@$$GL@(ORD,N)) Q:N=""  I 'N D
  .S A=$G(^(N))
  .W "<tr><td>"_N_"</td><td>"_$$H2U^%L1FRM(A)_"</td></tr>",!
  W "</table>",!
  Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
