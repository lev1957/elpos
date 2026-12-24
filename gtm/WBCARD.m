WBCARD ;  [ 19.09.23 14:09 ] [ 14.09.23 15:04 ] [ 15.05.17 17:58 ] 
 N (JB,%ARG,%REM)
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 S (BSCARD,BSNAME,BSCLUB,BSCLUB1)=""
 S BSCLUB=$$ARGCLUB
 I BSCLUB="",$$ONE^WBCLUB S BSCLUB=$$ONE^WBCLUB
 ;
 D SET^WBPARAM("CLUB",BSCLUB)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" style=""width:98%;height:98%;border:2px solid grey"" >",!
  ;
  I $L($G(%ARG("HD"))) D
  .D ^%L1WEBHD(%ARG("HD"))
  ;
  W "<table style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" width=""60%"" cellpadding=""20px"" align=""center"" >",!
   W "<tr colspan=""3"">"
    W "<td >"
      W $$VWCLUB
    W "<td>"
   W "</tr>",!
   ;
   D CARD
   ;
   W "<tr>"
    W "<td>"
     D ^W4BTN("SEARCH","WbSearch()","blue")
    W "</td>"
    ;
    W "<td>"
     D ^W4BTN("ADVANCEDSEARCH","WbAdvancedSearch()","darkblue")
    W "</td>"
    ;
    W "<td>"
     D
     .N PROC S PROC="WbClose()"
     .I $$^WBPARAM("ORD") S PROC="Back()"
     .D ^W4BTN("BACK",PROC,"red")
    W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 ;
 ;
CARD ;
 W "<tr>"
  W "<td colspan=""3"">"
   W "<span style=""color:brown"">"_$$^%W1DICT("MOVECARD")_"</span>"
   W "<br>"
   W "<input type=""text"" size=""50"" id=""card"" "
   W " onClick=""Sel(this)"" "
   W " onKeyPress=""OnKeyPress(event)"" "
   I $$^W4TABLET W " readonly=""readonly"" "
   W " style=""font-size:"_$$^W3FSZ(12)_""">"
   W "&nbsp;&nbsp;&nbsp;"
   D ^W4BTN("SUBMIT","Sbm()","green")
   W "<br><br>"
   S %ARG("NODOT")=1
   D ^W4NUMKB("card",50)
  W "</td>"
 W "</tr>"
 Q
 ;
QUICKID(STAM) ;
 N (JB,%ARG,%REM)
 S COD="WBQIDNT"
 N B1STR S B1STR=$S($L($$ANS(COD,"B1TZ")):$$ANS(COD,"B1TZ"),$L($$ANS(COD,"B1TEL")):$$ANS(COD,"B1TEL"),1:$$ANS(COD,"B1CARD"))
 D CLEAR^WBANS(COD)
 Q $$QCKID(B1STR)
 ;
 ;
QCKID(B1STR) ;
 N (JB,%ARG,%REM,B1STR)
 ;
 D PUT^%W3DEB("WBCARD-QCKID","B1STR=B1STR")
 I B1STR["." S B1STR=$P(B1STR,".",2)
 ;
 D QCKSRC^WBFUNC(B1STR)
 ;
 S BSCARD="" I $G(BZLER) D CLRBSCARD Q "ERR\"_BZLER_"\"_$$MSG(BZLER1)
 S ERR=$$^WBERR I ERR D CLRBSCARD Q $$VWERR^WBERR(ERR)
 ;
 I $$^WBPARAM("ORD") D ^WBCLRINV($$GETP^%W1PRM("HZM"),$$^W4TMPORD)
 ;
 S BSCLUB=$$^WBPARAM("CLUB")
 S (BSCLUB1,MOADON)=$$NAME^WBCLUB
 ;
 S BSCARD=$$GETVL("CardNumber")
 ;
 I $G(B1STR) S BSCARD=B1STR ; *** 14/09/23 ???
 ;
 S BSNAME=$$GETVL("CustomerName")
 S BSITRA=$J($$GETVL("CurrentCredits"),2,2)
 S BSGEN=$$GETVL("IsGeneral")
 ;
 I $$^WBPARAM("CUSTNEW"),BSCARD,BSNAME=""!(BSNAME["illk gewl")!BSGEN D  Q 1
 .S BSCARD=B1STR
 .D SET^WBPARAM("BSCARD",BSCARD)
 ;
 I $$^WBPARAM("CUSTNEW") Q "ERRCD\CUSTEXIST"
 ;
 I '$$^WBPARAM("CUSTNEW"),BSCARD?.P D CLRBSCARD Q "ERRMSG\"_$$MSG("wi'bel qpfia zkxrna `vnp `l gewl")
 ;
 D CLEAR^WBANS("WBCARD")
 ;
 I '$$^WBPARAM("ORD") D
 .D SET^WBANS("WBCARD","BSCLUB",BSCLUB)
 .F I="BSCARD","BSCLUB1\H","BSNAME\H","BSITRA","BSGEN" D
 ..N RKV,VL,PRM
 ..S RKV=I,PRM=""
 ..I RKV["\" S PRM=$P(RKV,"\",2),RKV=$P(RKV,"\")
 ..S VL=$G(@RKV)
 ..D SET^WBANS("WBCARD",RKV,VL,PRM)
 ;
 I $$^WBPARAM("ORD") D SETORD
 ;
 I $$^WBPARAM("ORD")="PAY" D
 .D SET^WBANS("BSL","CARDNUMBER",BSCARD)
 ;
 D PUT^%W3DEB("WBCARD-QCKID","BSCARD=BSCARD")
 ;
 D SET^WBPARAM("BSCARD",BSCARD)
 ;
 I $$^WBPARAM("STAT")!$$^WBPARAM("ORD") Q $$^WBSTAT("LKHSTA")
 I $$^WBPARAM("CUSTDET")!$$^WBPARAM("CUSTUPD") Q $$^WBSTAT("LKHGETDATA")
 I $$^WBPARAM("ITRA") Q $$^WBSTAT("LKHDEBSTA")
 ;
 Q:$$^WBPARAM("NOHZG")!$$^WBPARAM("CUSTNEW") 1
 ;
 D ^WBCDATA($$TMP^WBSTAT) ; --> ^TMP($P)
 ;
 ;;I BSGEN=1,BSCARD Q "ASK\"_$$MSG("jiiyl m`d . gewll jiiy `l qihxk rbxk")_"\"_BSCARD_"~"_BSNAME
 Q 1
 ;
 ;
GETVL(EL) ;
 Q $$^WBGETVL(EL)
 ;
ARGCLUB(STAM) ;
 Q $G(%ARG("CLUB"))
 ;
VWCLUB(STAM)
 Q $$H2U^%L1FRM($$NAME^WBCLUB)
 ;
ANS(COD,RKV)
 Q $$^WBANS(COD,RKV)
 ;
MSG(MSG) ;
 Q $$CLWEB^%L1FRM(MSG)
 ;
INIT ;
 D ^W3CSS
 D ^W4CSS
 D KILL^%W1PRM("KBRKVTO")
 Q
 ;
SETCARD(CARD) ;
 D SET^WBANS("WBCARD","BSCARD",CARD)
 D SET^WBPARAM("BSCARD",CARD)
 Q
 ;
CLRBSCARD ;
 D SETCARD("")
 Q
 ;
DEACT(STAM) ;
 N (JB,%ARG)
 S BSCARD=$$^WBPARAM("BSCARD")
 D CANCRD^WBFUNC(BSCARD)
 I $G(BZLER) Q "ERR\"_BZLER_"\"_$G(BZLER1)
 S ERR=$$^WBERR I ERR Q $$VWERR^WBERR(ERR)
 Q "DEACT"
 ;
SETORD ;
 S @$$^W4TMPORD@("BSL","CARD")=BSCARD
 S @$$^W4TMPORD@("BSL","CLUB")=$$CLUB^WBCLUB
 S @$$^W4TMPORD@("BSL","CLUB1")=BSCLUB1
 S @$$^W4TMPORD@("BSL","NAME")=BSNAME
 S @$$^W4TMPORD@("NEW")=$H
 Q
 
 
 
 
