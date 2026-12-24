WBBELONG(SH) ;  [ 26.10.15 16:52 ] [ 30.08.15 13:43 ] [ 29.07.15 09:38 ]
 N (JB,%ARG,%REM,SH)
 S (BSCARD,BSNAME,BSCLUB,BSCLUB1)=""
 S INDEX=+$G(%ARG("INDEX"))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" style=""width:98%;height:98%;border:2px solid grey"" >",!
  D ^%L1WEBHD("BELONGCARD2CUST")
  W "<br>",!
  W "<table style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" width=""60%"" cellpadding=""20px"" align=""center"" >",!
   W "<tr colspan=""3"">"
    W "<td >"
      W $$VWCLUB^WBCARD
    W "<td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td colspan=""3"">"
      W $$^%W1DICT("CUSTOMNAME")_" : "_$$H2U^%L1FRM($$NAME^WBVRM(INDEX))
    W "</td>",!
   W "</tr>",!
   ;
   W "<tr>"
    W "<td colspan=""3"">"
     W "<span style=""color:brown"">"_$$^%W1DICT("MOVECARD")_"</span>"
     W "<br>"
     W "<input type=""text"" size=""50"" id=""card"" "
     W " onClick=""this.select()"" "
     W " onKeyPress=""OnKeyPress(event,'"_SH_"')"" "
     W " style=""font-size:"_$$^W3FSZ(12)_""">"
    W "</td>"
    W "<td>"
      D ^W4BTN("SUBMIT","Submit('"_SH_"')","green")
    W "</td>"
    W "<td>"
      D ^W4BTN("BACK","Back()","red")
    W "</td>"
   W "</tr>",!
   ;;W "<tr><td>&nbsp;</td></tr>",!
   W "<tr>"
    W "<td colspan=""3"">"
     D ^W4NUMKB("card",50)
    W "</td>",!
   W "</tr>",!
  W "</table>",!
  ;
  W "<br>",!
  ;
 W "</div>",!
 Q
 ;
 ;
BELONG(PRM) ;
 N (JB,%ARG,%REM,PRM)
 S IND=$P(PRM,";")
 S BSCARD=$P(PRM,";",2)
 S CUSTID=$$CUSTID^WBVRM(IND)
 ;
 D ^%W3DEB("WBBELONG-BELONG","PRM=PRM&BSCARD=BSCARD&CUSTID=CUSTID")
 D ACTCRD^WBFUNC(BSCARD,CUSTID)
 ;
 S BSCARD="" I $G(BZLER) Q "ERR\"_BZLER_"\"_BZLER1
 S ERR=$$^WBERR I ERR Q $$VWERR^WBERR(ERR)
 ;
 S BSOK=$$GETVL("AttachCustomer")
 S BSFNAME=$$GETVL("FirstName")
 S BSLNAME=$$GETVL("LastName")
 S BSCARD=$$GETVL("CardNumber")
 ;
 I BSCARD D SET^WBPARAM("BSCARD",BSCARD)
 ;
 I $$^WBPARAM("STAT") Q $$^WBSTAT("LKHSTA")
 I $$^WBPARAM("CUSTDET")!$$^WBPARAM("CUSTNEW") Q $$^WBSTAT("LKHGETDATA")
 ;
 N TMP S TMP=$$TMP^WBSTAT
 K @TMP
 S @TMP@(1)=$$VWCLUB^WBCARD_": oecren"
 S @TMP@(2)=BSFNAME_": ihxt my"
 S @TMP@(3)=BSLNAME_": dgtyn my"
 S @TMP@(4)=BSCARD_": qihxk 'qn"
 ;
 I $D(@$$^W4TMPORD)=11 D
 .N BSNAME S BSNAME=BSFNAME_" "_BSLNAME
 .N BSCLUB S BSCLUB=$$CLUB^WBCLUB
 .N BSCLUB1 S BSCLUB1=$$NAME^WBCLUB
 .D SETORD^WBCARD
 Q 1
 ;
ANS(COD,RKV)
 Q $$^WBANS(COD,RKV)
 ;
GETVL(TAG) ;
 Q $$^WBGETVL(TAG)
