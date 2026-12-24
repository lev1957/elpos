W4HD ; [ 07.04.15 09:44 ] [ 26.03.15 10:33 ] [ 12.03.15 14:07 ]
 N STYLE S STYLE=""
 I $$HZM^W4MSL(HZM),$$DELORD^W4DLVORD(HZM) D
 .S STYLE=" style=""color:red"" "
 ;
 W "<table border=""0"" dir="""_$$^%W1DIR_""" width=""100%"" height=""100%"" padding=""0px"" cellpadding=""0px"" cellspacing=""0px"" class=""hdord"" "_STYLE_" >",!
   D SHOWHEAD
 ;
END I '$D(W4ORDVHD) W "</table>",!
 Q
 ;
SHOWHEAD ;
 I $$DLVORD D DLVORDHD Q  ;  - FROM ^W4DLVORD
 D SHOWHD
 Q
 ;
SHOWRKV(RKV,PRM) ;
 N OU
 I $G(RKV)'="" S OU=$S($G(PRM)="H":$$H2U^%L1FRM(RKV),1:RKV)
 I $G(RKV)="" S OU="&nbsp;"
 I '$$DLVORD Q "<span class=""hdordrkv"" "_$S($G(PRM)="E":"dir=""LTR""",1:"")_" >"_OU_"</span>"
 I $$DLVORD Q "<span style=""font-weight:bold"">"_OU_"</span>"
 Q ""
 ;
DLVCSR(STAM) ;
 I $G(NMB) Q $$^W4MSL(NMB)
 Q $$DLV^W4DLVCSR
 ;
DLVORD(STAM) ;
 Q +$G(%ARG("W4DLVORD"))
 ;
 ;
DLVORDHD ; -- FROM ^W4DLVORD ( ORDERS LIST )
  W "<tr>"
   W "<td colspan=""3"">&nbsp;"_$$SHOWRKV(NMB_" "_$$H2U^%L1FRM($G(NAME)))_"</td>",!
   W "<td width=""6%"">"_$$^%W1DICT("ADDRESS")_"</td>"
   W "<td colspan=""2"">"_$$SHOWRKV($$H2U^%L1FRM(ADDRESS))_"</td>",!
   W "<td width=""12%"">"_$$^%W1DICT("TODATE")_"&nbsp;&nbsp;"_$$SHOWRKV($G(DAT))_"</td>",!
   W "<td width=""8%"">&nbsp;&nbsp;"_$$^%W1DICT("TOTIME")_"&nbsp;&nbsp;"_$$SHOWRKV($G(SHAA))_"&nbsp;</td>",!
  W "</tr>",!
  ;
  ;---------------- LINE 2
  W "<tr>"
   W " <td colspan=""3"">&nbsp;"_$$^%W1DICT("COMPANYNAME")_" "_$$SHOWRKV($$COMP^W4HZMST(HZM),"H")_"</td>",!
   W " <td colspan=""2"">"_$$^%W1DICT("PELE")_"&nbsp;&nbsp;&nbsp;&nbsp;"_$$SHOWRKV($G(PELE))_"</td>",!
   W " <td colspan=""3"">"_$$^%W1DICT("ZMANK")_" "_$$SHOWRKV(ZMANK)_"</td>",!
  W "</tr>",!
  ;---------------- LINE 3
  D
  .W "<tr>"
   .W " <td>&nbsp;"_$$^%W1DICT("RECEIVER")_"</td>"
   .W " <td colspan=""2"">"_$$SHOWRKV($G(MLZR1),"H")_"</td>",!
   .W " <td colspan=""5"">"_$$SHOWRKV($G(HRAED),"H")_"</td>",!
  .W "</tr>"
  ;
  D CHKPAYCA(HZM)
  Q
  ;
  ;----------------------------------------------------------------------
SHOWHD ; -- FROM CSR
  I $$^W4SMALL D HDSMALL Q
  ;
  W "<tr>"
   N WD S WD="8%"
   W "<td width="""_WD_""">"_$$^%W1DICT("ORDERNUMBER")_"</td>"
   W "<td width="""_WD_""">"_$$SHOWRKV($S(HZM>0:HZM,1:""))_"</td>",!
   ;
   I '$$DLVCSR D
   .W "<td width="""_WD_""">"_$$^W4DICTBL_"</td>"
   .;;N NAMETB S NAMETB=$S($$LKH^W4L(NMB)?1N.N:$$SUGL1^W4L(NMB),1:$$LKH^W4L(NMB))
   .N NAMETB S NAMETB=$$SUGL1^W4L(NMB)
   .W "<td width="""_(2*WD)_"%"">"_$$SHOWRKV(NMB)_" &nbsp;"_$$H2U^%L1FRM(NAMETB)_"</td>",!
   .W "<td width="""_WD_""">"_$$^W4WAITER_"</td>"
   .W "<td>"_$$SHOWRKV($G(MLZR1),"H")_"</td>",!
   .W "<td colspan=""2"" width=""30%"">",!
   . W "<table width=""100%"" cellspacing=""0"" cellpadding=""0"" >",!
   .  W "<tr>"
   .   W "<td style=""font-weight:bold"" >"_$$^%W1DICT("CSRDATE")_"&nbsp;&nbsp;"_$$SHOWRKV($G(DATK))_"</td>",!
   .   W "<td id=""curtime"" "_$$INV^%W1ALIGN_" style=""font-size:"_$$^W3FSZ(10)_""" ></td>"
   .   W "<td>&nbsp;</td>",!
   .  W "</tr>",!
   . W "</table>",!
   .W "</td>",!
   ;
   I $$DLVCSR D
   .I '$$DLVORD W "<td width=""10%"">"_$$^%W1DICT("CUSTOMER")_"</td>"
   .W "<td colspan=""2"">"_$$SHOWRKV(NMB_" "_$$H2U^%L1FRM($G(NAME)))_"</td>",!
   .W "<td width=""6%"">"_$$^%W1DICT("ADDRESS")_"</td>"
   .W "<td colspan=""2"">"_$$SHOWRKV($$H2U^%L1FRM(ADDRESS))_"</td>",!
   .W "<td width=""18%"">"_$$^%W1DICT("TODATE")_"&nbsp;&nbsp;"_$$SHOWRKV($G(DAT))_"</td>",!
   .W "<td width=""8%"">"_$$^%W1DICT("TOTIME")_"&nbsp;&nbsp;"_$$SHOWRKV($G(SHAA))_"</td>",!
   ;
  W "</tr>",!
  ;
  ;---------------- LINE 2
  I '$G(SOAD) D
  .N DIAPSD S DIAPSD=$$DIAPSD^W4KB
  .N HZM S HZM=$$GET^%W1PRM("HZM") I HZM>0 Q
  .I DIAPSD?1N.N D
  ..S SOAD=DIAPSD
  ..D PUT^W3HZMST(JB,"SOAD",SOAD)
  ..I $$RESTORAN^W4PRM D ^W4RSTRN(1,0,$$NMB^W3HZMST(JB),SOAD)
  ;
  W "<tr>"
   I '$$DLVCSR D
   .I $G(SOAD)=""&$$SCANER^W4HZTFR S SOAD=1 D PUT^W3HZMST(JB,"SOAD",SOAD)
   .W "<td>"_$$^%W1DICT("GUESTSQN")_"</td><td id=""soadid"">"_$$SHOWRKV(SOAD,"E")_"</td>",!
   .W "<td>"_$$^%W1DICT("POSNUMBER")_"</td><td>"_$$SHOWRKV($$^W4MYDVN)_"</td>",!
   .W "<td>"_$$^%W1DICT("CLIENT")_"</td>"
   .W "<td id=""custid"" >"
   .I $G(LKHN),$G(LKHN1)="" S LKHN1=$$LKH^W4L(LKHN)
   .I $G(LKHN),$$^W4MSL(LKHN) W $$SHOWRKV(LKHN)_" "_$$SHOWRKV(LKHN1,"H")
   .I $L($G(HRAED)) W " [ "_$$H2U^%L1FRM(HRAED)_" ] "
   .W "</td>",!
   .W "<td>"_$$^%W1DICT("ZMANK")_" "_$$SHOWRKV(ZMANK)_"</td>",!
   ;
   I $$DLVCSR D
   .W "<td colspan=""2"">"_$$^%W1DICT("PELE")_"&nbsp;&nbsp;&nbsp;&nbsp;"_$$SHOWRKV(PELE)_"</td>",!
   .W "<td>"_$$^%W1DICT("COMPANYNAME")_"</td>"
   .W "<td>"_$$SHOWRKV($G(COMPANY),"H")_"</td>",!
   .W "<td>&nbsp;</td>",!
   .W "<td>"_$$^%W1DICT("RECEIVER")_"</td>"
   .W "<td colspan=""2"">"_$$SHOWRKV(MLZR1,"H")_"</td>",!
   .W "<td colspan=""1"">"_$$^%W1DICT("CSRDATE")_"&nbsp;&nbsp;"_$$SHOWRKV(DATK)_"</td>",!
   .W "<td >"_$$^%W1DICT("POSNUMBER")_"&nbsp;&nbsp;"_$$SHOWRKV($$^W4MYDVN)_"</td>",!
  W "</tr>",!
  ;
LINE3 ;
  I $$DLVCSR D
  .W "<tr>"
  .W " <td colspan=""2"">"_$$^%W1DICT("ZMANK")_"</td>",!
  .W " <td colspan=""2"" dir=""LTR"" "_$$^%W1ALIGN_" >"_$$SHOWRKV(ZMANK)_"</td>",!
  .I '$$DLVWEB^W4DLVCSR D
  ..W " <td>&nbsp;</td>",!
  ..W " <td colspan=""4"">"_$$SHOWRKV($G(HRAED),"H")_"</td>",!
  .I $$DLVWEB^W4DLVCSR D
  ..W " <td colspan=""2"">"_$$SHOWRKV($G(HRAED),"H")_"</td>",!
  .I $G(HB) D  ; -- HESHB
  ..W "<td>"_$$^%W1DICT("INVOICE")_"&nbsp;&nbsp;"_$$SHOWRKV(HB)_"</td>",!
  .I '$G(HB) W "<td>&nbsp;</td>",!
  .I $$DLVWEB^W4DLVCSR D
  ..W " <td colspan=""2"">"_$$^%W1DICT("SEARCHNAMEORCODE")
  ..W " <input type=""text"" id=""srcid"" name=""SRCH"" size=""12"" onFocus=""Select('srcid')"" onKeyPress=""KeyPress(this.value)"" /></td>",!
  ..W " <td>" D ROUNDBUT^%W1JS("rbtsubmhip",$$^%W1DICT("SEARCH"),"ClickSrch()",$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_";color:black") W "</td>",!
  .W "</tr>",!
  ;
  N MZMNM S MZMNM=$$MZMNM^W4HZMST(HZM)
  N LL S LL=$$LL^W4HZMST(HZM)
  ;
  I LL!(MZMNM'="") D
  .W "<tr>"
  . W "<td>"_$$^%W1DICT("KINDOFORDER")_"</td>"
  . W "<td>"_$S(LL=1:$$SHOWRKV($$^%W1DICT("STAY")),LL=2:$$^%W1DICT("TAKE"),1:"&nbsp;")_"</td>"
  . W "<td>"_$$^%W1DICT("MAZMIN")_"</td>"
  . W "<td colspan=""2"">"_$$SHOWRKV($$H2U^%L1FRM(MZMNM))_"</td>"
  .W "</tr>",!
  Q  ;
  ;
HDSMALL ;
  W "<tr>"
   W "<td width=""14%"">"_$$^W4DICTBL_"</td>"
   W "<td width=""11%"">&nbsp;"_$$SHOWRKV(NMB)_"</td>",!
   ;
   W "<td width=""13%"">"_$$^W4WAITER_"</td>"
   W "<td width=""32%"">"_$$SHOWRKV(MLZR1,"H")_"</td>",!
   W "<td width=""18%"">"_$$^%W1DICT("GUESTS")_"</td>"
   W "<td id=""soadid"">&nbsp;"_$$SHOWRKV(SOAD,"E")_"</td>",!
  W "</tr>",!
  Q
  ;
CHKPAYCA(HZM) ;
 I $$CODTS^W4HZMST(HZM)=3,'$$CA^W4HZMST(HZM),$G(@$$^W4ORD@(HZM,"CREDCARD")) D
 .W "<tr><td colspan=""8"" "
 . W "style=""text-align:center;color:red;font-size:"_$$^W3FSZ(14)_""">"
 . W $$^%W1DICT("CREDITPAYMENTFAULT")
 . N OU S OU=$G(@$$^W4ORD@(HZM,"CB","V",1,"STROU"))
 . N STA,STA1 S STA=$E(OU,1,3),STA1=""
 . I STA D
 .. S STA1=$G(@$$^W4GL("KOD")@(+STA))
 .. W "&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("ERROR")_" : "_$$H2U^%L1FRM(STA1)
 Q
