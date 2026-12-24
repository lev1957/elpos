W4COUPPH ; [ 04.02.24 13:13 ] [ 29.10.23 15:33 ] [ 21.11.22 15:43 ] 
GET ;
 N I,IND
 D IND
 S LKH=$$LKH
 F I="REST","TERM" D
 .S @I=$G(@$$^W4PRM@(IND,I))
 Q
 ;
 ;
SAVE(PRM) ;
 D PUT^%W3DEB("W4COUPPH","PRM=PRM")
 D ^%W1GETPR(PRM)
 ;
 N I,RES
 S RES=1
 N IND D IND
 K @$$^W4PRM@(IND)
 S @$$^W4PRM@(IND)=$G(LKH)
 ;
 F I="REST","TERM" D
 .N VL S VL=$G(@I)
 .S @$$^W4PRM@(IND,I)=$G(@I)
 ;
 S @$$^W4PRM@("WEB","CPHON")=$G(LKH)
 Q RES
 ;
 ;
IND S IND="COUPPH"
 Q
 ;
LKH(STAM) ;
 Q $G(@$$^W4PRM@("COUPPH"))
 ;
 ;
PAY(HZM,SUM,CARD) ;
 N (JB,%ARG,%REM,HZM,SUM,CARD,COUPPH)
 I $G(CARD)="" S CARD=0
 S SUM=+$G(SUM)
 S ER=0,ER1=""
 S @$$^W4GL("CPPROT")@($$^W4DZ,HZM,CARD,SUM)=$ZD($H,"DD.MM.YY  24:60")
 M @$$^W4GL("CPPROT")@($$^W4DZ,HZM,CARD,"COUPPH")=COUPPH
 ;
 I SUM<0 Q "-2*WRONGSUM"
 ;
M D ASK(HZM,CARD,SUM)
 ;
 I $G(COUPPH)="" Q "-1*NOANSWER"
 ;
 S RES=+$G(COUPPH("RES"))
 I RES'=2000 Q RES_"*"_$P($G(@$$^W4GL("W4CPERR")@(RES)),"^")_"*"_$G(COUPPH("SUM"))
 ;
 N IND S IND=$O(@$$^W4ORD@(HZM,"CPN",9999),-1)+1
 S @$$^W4ORD@(HZM,"CPN",IND,"CARD")=CARD
 S @$$^W4ORD@(HZM,"CPN",IND,"SUM0")=SUM
 ;
 M @$$^W4ORD@(HZM,"CPN",IND)=COUPPH
 ;
END Q 0
 ;
 ;
KOT ;
 S OUT=$$DIR_"cpout"_$$^W4MYDVN
 O OUT:(REWIND:NEWVERSION:WRITE) U OUT
 ;
 W "<?xml version=""1.0"" encoding=""utf-8"" ?>",!
 W !
 W "<soap:Envelope xmlns:xsi=""http://www.w3.org/2001/XMLSchema-instance"" "
 W " xmlns:xsd=""http://www.w3.org/2001/XMLSchema"" "
 W " xmlns:soap=""http://schemas.xmlsoap.org/soap/envelope/"" >",!
 W !
 W " <soap:Body>",!
 ;
 S TERM=$G(@$$^W4PRM@("COUPPH","TERM"))
 S REST=$G(@$$^W4PRM@("COUPPH","REST"))
 Q
 ;
ASK(HZM,CARD,SUM) ;
 N (JB,%ARG,HZM,CARD,SUM,COUPPH)
 ;
 D KOT
 ;
 W "  <ExecuteTransaction xmlns=""http://tempuri.org/"">",!
 W "   <Price>"_SUM_"</Price>",!
 W "   <TerminalID>"_TERM_"</TerminalID>",!
 W "   <CardNumber>"_CARD_"</CardNumber>",!
 W "   <RestaurantID>"_REST_"</RestaurantID>",!
 W "   <MealDetails>"_HZM_"</MealDetails>",!
 W "  </ExecuteTransaction>",!
 ;
 D FOOT
 ;
 C OUT
 ;
 D ANS("<ExecuteTransactionResult>","ExecuteTransaction")
 Q
 ;
 ;
ANS(TAG,PROC) ;
 N (JB,%ARG,TAG,PROC,COUPPH,OUT,SUM)
 S I=0
 D GL K @GL,COUPPH
 ;
 S POST=""""_OUT_""""
 S HEADER="""Content-Type:text/xml; charset=utf-8"""
 S HEADER1="""SOAPAction:http://tempuri.org/"_PROC_""""
 ;;S URL="https://www.goodi.co.il/WebServices/WSTest.asmx"
 S URL="https://www.goodi.co.il/WebServices/wsGoodi.asmx"
 ;
 S CMD="curl -k -m 40 -s -H "_HEADER_" -H "_HEADER1_" -d @"_POST_" "_URL
 S CMD=CMD_"|xmllint --format --encode cp862 - "
 S ^CMD=CMD 
 S CON="CPNF"
 O CON:(COMMAND=CMD:READONLY)::"PIPE"
 U CON 
 ;
 S VL=""
 ;
 F  D  Q:$ZEOF
 .R A
 .S I=I+1,@GL@(I)=$E(A,1,450)
 .I A[TAG S VL=$P($P(A,TAG,2),"</")
 ;
 C CON
 ;
 S COUPPH=VL
 S COUPPH("RES")=$P(VL,"|")
 S COUPPH("TRID")=$P(VL,"|",2)
 S COUPPH("SUM")=$TR($P(VL,"|",3),",","")
 I $E($$SPA^%L1FRM(COUPPH("SUM")))?1N S COUPPH("SUM")=$J(COUPPH("SUM"),2,2)
 S COUPPH("DISC")=$G(SUM)-COUPPH("SUM")
 ;
 Q
 ;
 ;
FOOT ;
 W " </soap:Body>",!
 W "</soap:Envelope>",!
 Q
 ;
BIT(HZM,SUM,DISC,CARD,TRID) ;
 N (JB,%ARG,%REM,HZM,SUM,DISC,CARD,TRID,COUPPH)
 I $G(CARD)="" S CARD=0
 D PUT^%W3DEB("W4COUPPH-BIT","HZM=HZM&SUM=SUM&DISC=DISC&CARD=CARD&TRID=TRID")
 S SUM=+$G(SUM)
 I SUM<0 Q "-2*WRONGSUM"
 S ER=0,ER1=""
 S @$$^W4GL("CPPROT")@($$^W4DZ,HZM,CARD,-SUM)=$ZD($H,"DD.MM.YY  24:60")_"^"_TRID
 ;
 D REFUND(TRID)
 ;
 I $G(COUPPH)="" Q "-1*NOANSWER"
 ;
 S RES=+$G(COUPPH("RES"))
 I RES'=2000 Q RES_"*"_$P($G(@$$^W4GL("W4CPERR")@(RES)),"^",2)_"*"_$G(COUPPH("SUM"))
 ;
 N IND S IND=$O(@$$^W4ORD@(HZM,"CPN",9999),-1)+1
 ;
 S @$$^W4ORD@(HZM,"CPN",IND)=$G(COUPPH)
 S @$$^W4ORD@(HZM,"CPN",IND,"CARD")=CARD
 S @$$^W4ORD@(HZM,"CPN",IND,"SUM")=-SUM
 S @$$^W4ORD@(HZM,"CPN",IND,"DISC")=-$G(DISC)
 S @$$^W4ORD@(HZM,"CPN",IND,"TRID")=TRID
 S @$$^W4ORD@(HZM,"CPN",IND,"RES")="OK"
 ;
 Q "OK"
 ;
 ;
REFUND(TRID)
 N (JB,%ARG,TRID,COUPPH) 
 ;
 D KOT ; --> TERMID,REST
 ;
 W "<RefundTransaction xmlns=""http://tempuri.org/"">",!
 W "     <TransactionID>"_TRID_"</TransactionID>",!
 W "     <RestaurantID>"_REST_"</RestaurantID>",!
 W "</RefundTransaction>",!
 ;
 D FOOT
 C OUT
 D ANS("<RefundTransactionResult>","RefundTransaction")
 Q
 ;
 ;
GL ; 
 S GL=$$^W4MAIN("TMPCP")
 Q
 ;
DIR(STAM) ;
 Q "/tmp/"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
