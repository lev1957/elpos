W4SPDOC ; [ 06.05.26 12:27 ] [ 21.07.24 13:00 ] [ 06.02.24 11:15 ] 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%L1TS
 N SPK S SPK=$TR($G(%ARG("CODE")),"-","")
 N LNG S LNG=$$^%W1LNG
 N SHOWKIND S SHOWKIND=$G(%ARG("SHOWKIND"))
 I 'SHOWKIND S SHOWKIND=1
 S ONCLICKSHOW=" onClick=""OnClickShow(this)"" "
 S BORDER="border:solid gray 1px"
 ;
 D OPCSV
 W "<div align=""center"">",!
 ;----------------------------------------------------
 I $G(%ARG("PRINT")),$$IHZ D  Q  ; PRINT IHZ LIST
 .D INVOICESLIST("IHZ","",1)
 .W "</div>",!
 ;
 I $G(%ARG("PRINT")),$$HB D  Q  ; PRINT INVOICES LIST
 .D INVOICESLIST("IHB","",1)
 .W "</div>",!
 ;
 I $G(%ARG("PRINT")),$$TM D  Q  ; PRINT ITM LIST
 .D INVOICESLIST("ITM","",1)
 .W "</div>",!
 ;
 I $G(%ARG("PRINT")),$$ITZ D  Q  ; PRINT ITZ LIST
 .D INVOICESLIST("ITZ","",1)
 .W "</div>",!
 ;
 I $G(%ARG("PRINT")),$$PY D  Q  ; PRINT RECEIPTES LIST
 .D PAYMENTSLIST(1)
 .W "</div>",!
 ;----------------------------------------------------
 ;
 D SPKCARD(SPK)
 ;
 W "<tr><td colspan=""6"">&nbsp;</td></tr>",!
 ;
 D BUTTONS
 ;
 D LINE
 W "</table>",!
 W "</div>",!
 ;
 W "<br /><br />",!
 W "<div>",!
 ;
 D
 .I $G(%ARG("VD"))["IHB" D  Q
 ..D INVOICESLIST($$CODDOC,$G(%ARG("INVC")))
 .
 .I $$PY D PAYMENTSLIST(0) Q
 ..W "<br /><br />",!
 ..S %ARG("OPNINV")=1
 ..D INVOICESLIST("IHB",$$ALLHB)
 .
 .I $$TM D INVOICESLIST("ITM") Q
 .I $$ITZ D INVOICESLIST("ITZ") Q
 .I $$IHZ D INVOICESLIST("IHZ",$G(%ARG("ORDKND"))) Q
 .
 W "</div>",!
 Q
 ;
 ;
GLS(CODDOC)
 I $G(CODDOC)="IPY" Q $$^W4MAIN("TMPTS")
 Q $$^W4GLS
 ;
 ;
SPKCARD(SPK) ;
 N W4HSB
 I $G(%ARG("NOM")),'$G(%ARG("NEWSPK")) D
 .N NOM S NOM=+$G(%ARG("NOM"))
 .D ^W4HSBGET(NOM,$$CODDOC,SPK)
 ;
 W "<br><span style=""color:red;text-align:center"">"_$$^%W1DICT("FLDMUSTASTR")_"</span><br><br>",!
 W "<table width=""90%"" cellpadding=""3"" border=""0"" style=""padding:10px;border:ridge;2px"" dir="""_$$^%W1DIR_""">",!
  D LINE
  W "<tr>"
     W "<td width=""20%""> "
      W $$ZV_$$^%W1DICT("SUPPLCODE")
      I $$W4LKH D
      .W "<br><span style=""font-size:"_$$^W3FSZ(8)_";color:gray"">"
      .W "</span>"
     W "</td>",!
     W "  <td width=""34%"">"
      W "<input type=""text"" tabindex=""1"" id=""supplcd""  maxlength=""14"" "
       W "size=""14"" value="""_SPK_""" onClick=""this.select()"" "
       W "onKeyUp=""ChangeCd()"" "
       W "onKeyPress=""OnKeyPress(event)"" "
       W "onChange=""Find('supplcd','supplcd!','W4SPK')"" >",!
      W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" onClick=""Find('supplcd','supplcd!','W4SPK')"" >",!
     W "  </td>",!
     W "  <td width=""18%"" >"_$$ZV_$$^%W1DICT("NAME")_"</td>",!
     W "  <td "_$$^%W1ALIGN_" colspan=""3"">"
      N SPKNAME S SPKNAME=$$NAME^W4SPK(SPK)
      I $L($G(W4HSB("SPKNAME"))) S SPKNAME=W4HSB("SPKNAME")
      W "<input type=""text"" tabindex=""2"" id=""supplnm"" "
      W $S($$W4LKH:"",1:" readonly=""readonly"" ")_" size=""30"" "
      W " value="""_$$H2U^%L1FRM(SPKNAME)_""">",!
     W "  </td>",!
     ;
   W "</tr>",!
     ;
   W "<tr>",!
     W " <td >"_$$^%W1DICT("TEL")_"</td>"
     W " <td >"
      D
      .N TELB S TELB=$$TELB^W4SPK(SPK)
      .I TELB="",$L(SPK)>6 S TELB=$TR(SPK,"! ","")
      .I $L($G(W4HSB("TEL"))) S TELB=W4HSB("TEL")
      .W "<input tabindex=""3"" id=""TELB"" type=""text"" "
      .W $S($$W4LKH:"",1:" readonly=""readonly"" ")
      .W " size=""11"" value="""_TELB_""" >"
     W " </td>",!
     W " <td >&nbsp;"_$$^%W1DICT("PELE")_"</td>"
     W " <td colspan=""3"">"
      N PELE S PELE=$$PELE^W4SPK(SPK)
      I $L($G(W4HSB("PELE"))) S PELE=W4HSB("PELE")
      W "<input tabindex=""4"" id=""PELE"" type=""text"" "
      W $S($$W4LKH:"",1:" readonly=""readonly"" ")
      W " size=""11"" value="""_PELE_""" >"
     W " </td>",!
   W "</tr>",!
     ;
   W "<tr>",!
     W " <td>"_$$^%W1DICT("FAX")_"</td>"
     W " <td>"
      W "<input tabindex=""5"" id=""FAX"" type=""text"" "
      W $S($$W4LKH:"",1:" readonly=""readonly"" ")
      W " size=""11"" value="""_$$FAX^W4SPK(SPK)_""" >"
     W " </td>",!
     ;
     W " <td>&nbsp;"_$$^%W1DICT("EMAIL")_"</td>"
     W " <td colspan=""3"">"
      W "<input tabindex=""6"" id=""EMAIL"" type=""text"" size=""40"" "
      W " value="""_$$EMAIL^W4SPK(SPK)_""""
       I $$W4LKH D
       .W " onKeyUp=""EnglishOnly(event,'EMAIL')"""
       I '$$W4LKH D
       .W "readonly=""readonly"" "
      W ">"
     W " </td>",!
    ;W " </tr></table>",!
    ;W "</td>",!
  W "</tr>",!
  ;
  I $$W4LKH D
  .D ^W4SPKADR
  ;
  I '$$W4LKH D
  .W "<tr>",!
  .W " <td>"_$$^%W1DICT("ADDR")_"</td>",!
  .W "<td colspan=""4"">",!
  .  W " <input type=""text"" onKeyUp=""NoChangeCd()"" "
  .  W " readonly=""readonly"" size=""45"" "
  .  W "value="""_$$H2U^%L1FRM($$KTVM^W4SPK(SPK))_"""</td>",!
  .W "</td>",!
  .W "</tr>",!
  ;
  W "<tr>",!
  W "    <td > "_$$^%W1DICT("HOV")_" </td>",!
  W $$TDL_" "_$$^%W1ALIGN_" >",!
  W "     <input type=""text"" style=""text-align:right;font-weight:bold"" id=""balance"" size=""10"" readonly=""readonly"" id=""balance"" value="""_$J($$COMPITRA^W4SPK(SPK),2,2)_""" >",!
  W "    </td>",!
  ;;
  W "    <td >"_$$ZV_$$^%W1DICT("BUSINESSID")_" </td>",!
  W "    <td colspan=""3"" "_$$STYLE^%W1DIR("LTR")_" "_$$^%W1ALIGN_" style=""font-weight:bold"">"
   W "     <input type=""text"" style=""text-align:right"" id=""TZ"" size=""9"" value="""_$$TZ^W4SPK(SPK)_""" >",!
  W " </td>",!
  W "</tr>",!
  ;
  I $$TM!$$ITZ!$$IHZ D
  .W " <tr>"
  .  W "  <td>"_$$^%W1DICT("TODATE")_"</td>"
  .  W $$TDL_" "_$$^%W1ALIGN_" >" D ^%W1DAT("DAT") W "</td>"
  .  W "<td colspan=""5"">&nbsp;</td>"
  .W "</tr>",!
 Q
 ;
 ;
BUTTONS ;
 W "<tr>",!
   I $$HB!$$TM!$$HBZ D
   .W "<td width=""16%"">"_$$^%W1DICT("DOCNUMBER")_"</td>"
   .W "<td width=""34%"" >"
   . W "<input type=""text"" size=""8"" id=""docnumber"" onClick=""this.select()"" >"
   .W "</td>"
   ;
   S W4BUTTON("CLICK")=""
   ;
   I $$ITZ D
    .W "<td>&nbsp;</td>",!
    .W "<td>"
    . D ROUNDBUT^%W1JS("newdlvdoc",$$^%W1DICT("NEWDLVBACKDOC"),"NewInvoice('"_$$CODDOC_"')","color:green","wh,22")
    .W "</td>",!
   ;
   I $$IHZ D
    .W "<td>&nbsp;</td>",!
    .W "<td>",!
    .D ROUNDBUT^%W1JS("neworder",$$^%W1DICT("NEWORDER"),"NewInvoice('"_$$CODDOC_"')","color:green","wh,22")
    .W "</td>",!
   ;
   W "<td>&nbsp;</td>",!
   ;
   W " <td "_$$^%W1ALIGN_">",!
      D ROUNDBUT^%W1JS("clear",$$^%W1DICT("FULLSUPPLCARD"),"ShowSupplCard()","color:brown","wh,22,,90")
   W " </td>",!
   ;
   W " <td align=""center"">",!
         D ROUNDBUT^%W1JS("item",$$^%W1DICT("ITEMCARD"),"ItemCard()","color:darkblue","wh,22")
   W " </td>",!                                         
   ;
   W " <td align=""center"">",!
         D ROUNDBUT^%W1JS("clear",$$^%W1DICT("CLEAR"),"ClearHrf()","color:blue","wh,22")
   W " </td>",!
  ;
  W "  <td align=""center"">",!
   D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
  W "  </td>",!
  W " </tr>"
  I $$ITZ!$$IHZ Q
  ;
  W " <tr><td colspan=""7""><hr></td></tr>",!
  W " <tr>"
   I $$HB!$$HBZ,$$NEWMLY^W3PRM,'$G(%ARG("ARM")) D
    .W "  <td>"_$$^%W1DICT("TODATE")_"</td>"
    .W $$TDL_" "_$$^%W1ALIGN_" >" D ^%W1DAT("DAT") W "</td>"
   ;
   W "<td colspan=""6"">",!
    W "<table width=""100%"">",!
     W "<tr>"
      I $$HB!$$HBZ,$$NEWMLY^W3PRM,'$G(%ARG("ARM")) D
      .W "  <td>"
      .  D ROUNDBUT^%W1JS("newinvoicetm",$$^%W1DICT($S($$IHBZ:"NEWBACKINVOICEASSEMBLY",1:"NEWINVOICEASSEMBLY")),"NewInvoice('"_$$CODDOC_"TM')","color:green","wh,22,,220")
      .W "  </td>"
      W "<td>"
       I $$HB!$$HBZ D
       .D ROUNDBUT^%W1JS("newinvoice",$$^%W1DICT("NEWINVOICETYPING"),"NewInvoice('"_$$CODDOC_"')","color:green","wh,22,,220")
       .I $$HB W "</td><td width=""10%"">&nbsp;"
       ;
       I $$PY D
        .D ROUNDBUT^%W1JS("newpy",$$^%W1DICT("NEWPAYMENT"),"NewPayment('"_(1+$G(%ARG("ADV")))_"')","color:green","wh,22")
       I $$TM D
        .D ROUNDBUT^%W1JS("newdlvdoc",$$^%W1DICT("NEWDLVSPDOC"),"NewInvoice('"_$$CODDOC_"')","color:green","wh,22")
      W "</td>"
     W "</tr>"
    W "</table>",!
  ;
 W " </td>",!
 W "</tr>",!
 ;
 Q
 ;
 ;
TD W "<td width=""32%"">"
 Q
 ;
LINE ;
 W "<tr><td></td><td></td></tr>",!
 Q
 ;
TDL(STAM) ;
 Q "<td style=""direction:ltr;text-align:right"" "
 ;
TEST(SPK) ;
 I $TR(SPK,"-","")?1N.N,$$DC^W4SPK(SPK) Q 1
 I $TR(SPK,"-","")?1N.N,'$$DC^W4SPK(SPK) Q 0
 Q "FIND"
 ;
HB(STAM) ;
 I $G(%ARG("VD"))="IHB" Q 1
 I $$GET^%W1PRM("VD")="IHB" Q 1
 Q 0
 ;
PY(STAM) ;
 I $G(%ARG("IPY")) Q 1
 I $$GET^%W1PRM("VD")="IPY" Q 1
 Q 0
 ;
TM(STAM)
 I $G(%ARG("VD"))="ITM" Q 1
 I $$GET^%W1PRM("VD")="ITM" Q 1
 Q 0
 ;
WEX(RKV,PR)
 D ^W4EX(RKV,$G(PR))
 Q
 ;
WEXR ;
 D WEXR^W4EX
 Q
 ;
INVOICESLIST(CODDOC,INVC,PRINT) ;
 N INVLIST S INVC=$G(INVC)
 N INVD S INVD="INCOMEINVOICESLIST"
 S INVLIST=$$^%W1DICT(INVD)
 ;
 I $$DOCTM(CODDOC) S INVD="SUPPLDLVDOCLIST",INVLIST=$$^%W1DICT(INVD)
 I $$DOCHBZ(CODDOC) S INVD="INCOMEDEBETINVOICESLIST",INVLIST=$$^%W1DICT(INVD)
 I $$DOCITZ(CODDOC) S INVD="INCOMEDLVBACKLIST",INVLIST=$$^%W1DICT(INVD)
 I $$DOCIHZ(CODDOC) S INVD="ORDER2SUPPLIERLIST",INVLIST=$$^%W1DICT(INVD)
 I $$DOCPY(CODDOC) S INVD="PAYMENTSLIST",INVLIST=$$^%W1DICT(INVD)
 ;
 S WD="30%"
 ;
 I $G(SPK) D
 .N SPKSPK1 S SPKSPK1=SPK_"<>"_$$H2U^%L1FRM($$NAME^W4SPK(SPK))
 .S INVD="SUPPLINVOICESLIST"
 .S INVLIST=$$^%W1DICT(INVD,SPKSPK1)
 .I $$DOCTM(CODDOC) S INVD="SUPPLDLVDOCLIST",INVLIST=$$^%W1DICT(INVD,SPKSPK1)
 .I $$DOCHBZ(CODDOC) S INVD="SUPPLINCOMEDEBETINVOICESLIST",INVLIST=$$^%W1DICT(INVD)
 .I $$DOCITZ(CODDOC) S INVD="SUPPLINCOMEDLVBACKLIST",INVLIST=$$^%W1DICT(INVD)
 .I $$DOCIHZ(CODDOC) S INVD="SUPPLORDERLIST",INVLIST=$$^%W1DICT(INVD)
 .I $$DOCPY(CODDOC) S INVD="SUPPLPAYMENTSLIST",INVLIST=$$^%W1DICT(INVD)
 .S WD="16%"
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
 W "<tr>"
 W " <td width="""_WD_""">"
  W "&nbsp;"
 W " </td>",!
 W " <td"
 W "  style=""color:black;font-size:"_$$^W3FSZ(14)
 W """>"_INVLIST_"</td>"
 ;
 D WEX(""),WEX(""),WEX("")
 D WEX(INVD,"DICT")
 D WEXR
 ;
 I $G(%ARG("PRINT")) D  G INVCTB
 .W "</tr>",!
 .W "</table>",!
 ;
 W " <td width=""3%"">&nbsp;</td>",!
 W " <td>"
 I '$G(PRINT),CODDOC["IHB"!(CODDOC["ITM") D
 .D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"PrintInvoices('HRFB')","color:blue","wh,22")
 W " </td>",!
 W " <td width=""10%"">&nbsp;</td>",!
 W " <td id=""excel"">"
 W " </td>",!
 W "</tr>",!
 W "</table>",!
 ;
 I '$$PY D
 .N WDTB S WDTB=80
 .D RADIOSHOW^W4LHB
 .
 .I '$$TM,'$$ITZ,'$$IHZ D KINDSHOW
 .
 .I $$IHZ D ORDKINDSHOW
 .
 .I $$TM!$$ITZ!$$IHZ D
 ..W "<table width=""70%"" align=""center"" dir="""_$$^%W1DIR_""">",!
 ..N WD2 S WD2=70 I $$ITZ S WD2=40
 ..
 ..W "<tr>"
 .. W "<td width="""_WD2_"%"" "_$$INV^%W1ALIGN_" >"
 ..  W $$^%W1DICT("SHOWDOCSWITHOUTINVOICES")_"&nbsp;"
 ..  W "<input type=""checkbox"" id=""noinvc"""
 ..   W $S($G(%ARG("NOINVC")):" checked='checked'",1:"")
 ..   W " onClick=""ShowRed()"""
 ..  W " >",!
 .. W "</td>"
 ..
 .. W "<td width=""20%"">"
 ..  D SORTSP
 .. W "</td>",!
 .. W "<td>"
 .. D SHOWBUT
 .. W "</td>",!
 ..
 .. I $$ITZ D
 .. .W "<td width=""10%"">&nbsp;</td>"
 .. .W "<td width=""25%"">"
 .. .W " <span style=""font-size:"_$$^W3FSZ(10)_";color:darkblue"" >"_$$^%W1DICT("PLUSMININVOICES")_"</span>",!
 .. .W "</td>",!
 ..W "</tr>",!
 ..W "</table>",!
 ;
INVCTB ;
 N WDT S WDT=98
 I $$TM S WDT=70
 W "<br>",!
 ;
 W "<table id=""listinvoices"" border=""1""  width="""_WDT_"%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 N PY D KOT
 ;
 I $$DOCHB(CODDOC) D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("PAYMENTDATE")
 .D WEX("PAYMENTDATE","DICT")
 .W "   </th>",!
 .W "   <th>",!
 .W "    "_$$^%W1DICT("PAID")
 .D WEX("PAID","DICT")
 .W "   </th>",!
 .I '$G(PRINT) D
 ..W "   <th>",!
 ..W "    "_$$^%W1DICT("PAYMENT")
 ..W "   </th>",!
 .W "   <th>",!
 .W "    "_$$^%W1DICT("BALANCE")
 .D WEX("BALANCE","DICT")
 .W "   </th>",!
 ;
 W "  </tr>",!
 D WEXR
 ;
 N STOT,SHSB,SSHUL,SITRA,SPY S (STOT,SHSB,SSHUL,SITRA,SPY)=0
 N DIR D DIR
 ;
 N NOM,SP,SP0,A,ENDCYC S ENDCYC=0
 S MAX=$$SHOWLAST I $G(%ARG("COLMAX")) S MAX=%ARG("COLMAX")
 I '$G(%ARG("COLMAX")),MAX S %ARG("COLMAX")=MAX
 ;
 I $G(SPK) D
 .N VRM S VRM=$$^W4MAIN("VRM")
 .I CODDOC["IHB" D SHOWALL(SPK,MAX,INVC) Q
 .I '$G(MAX) S MAX=$$MAX9
 .S NOM="" F  S NOM=$O(@$$GLS@(SPK,CODDOC,NOM),-1) Q:NOM=""  D
 ..I $E($G(^(NOM)),1,8)?.P K ^(NOM) Q
 ..D CRVRM(SPK,CODDOC,NOM)
 .S NOM="" F  S NOM=$O(@VRM@(SPK,CODDOC,NOM),-1) Q:NOM=""  D  Q:ENDCYC
 ..D LINEINVC($P(NOM,"-",2,20),SPK,CODDOC,$G(PRINT),INVC)
 .K @VRM
 ;
 I '$G(SPK) D
 .I $G(PRINT)!($$SHOWKIND>1)!$G(%ARG("OPNINV"))!$G(%ARG("ADDAT"))!$G(%ARG("SORTSPK")) S MAX=$$MAX9
 .I $G(%ARG("OPNINV")),'$$PY D
 ..S MAX=$S($G(%ARG("COLMAX")):%ARG("COLMAX"),1:$$MAX9)
 .
 .;
 .I CODDOC["IHB" D SHOWALL("",MAX,INVC) Q
 .
 .I $$SORTSPK D SHOWSPK(CODDOC) Q
 .
 .S DT="" F  S DT=$O(@DIR@(DT),-1) Q:DT=""  I DT D  Q:ENDCYC
 ..S SPK="" F  S SPK=$O(@DIR@(DT,SPK)) Q:SPK=""  D  Q:ENDCYC
 ...S NOM="" F  S NOM=$O(@DIR@(DT,SPK,CODDOC,NOM),-1) Q:NOM=""  D  Q:ENDCYC
 ....D LINEINVC(NOM,SPK,CODDOC,$G(PRINT),INVC)
 ;
INVCTB1 ;-- TOTALS
 I $G(%ARG("OPNINV"))!$$SORTSPK!$G(SPK)!(SHOWKIND=2) N PY D TOT("")
INVCTBEND ;
 W "</table>",!
 D CLCSV
 Q
 ;
 ;
KINDSHOW ;
 W "<table dir="""_$$^%W1DIR_""" width=""90%"">",!
   W "<tr>",!
   W " <td style=""background-color:lightyellow;"_BORDER_";width:17%"" >",!
    W " "_$$^%W1DICT("DETAILEDINVOICES")_" "
    W "<input type=""checkbox"" id=""iteminvc"" "
      W $S($$INVCHB(INVC):" checked=""checked"" ",1:"")
      W " onClick=""ShowRed()"" "
    W " />"
   W "</td>",!
   ;
   W "<td>&nbsp;</td>"
   ;
   W " <td style=""background-color:lightblue;"_BORDER_";width:17%"" >",!
    W " "_$$^%W1DICT("SERVICEINVOICES")_" "
    W "<input type=""checkbox"" id=""arminvc"" "
      W $S($$INVCARM(INVC):" checked=""checked"" ",1:"")
      W " onClick=""ShowRed()"" "
    W " />"
   W "</td>",!
   ;
   W "<td>&nbsp;</td>"
   ;
   W " <td style="""_BORDER_";width:17%"" >",!
    W " "_$$^%W1DICT("CONCENTRATEDINVOICES")_" "
    W "<input type=""checkbox"" id=""autoinvc"" "
      W $S($$INVCHBTM(INVC):" checked=""checked"" ",1:"")
      W " onClick=""ShowRed()"" "
    W " />"
   W "</td>",!
   ;
   W "<td>&nbsp;</td>"
   ;
   W " <td style=""background-color:pink;"_BORDER_";width:15%"" >",!
    W " "_$$^%W1DICT("DEBETINVOICES")_" "
    W "<input type=""checkbox"" id=""debetinvc"" "
      W $S($$INVCDEB(INVC):" checked=""checked"" ",1:"")
      W " onClick=""ShowRed()"" "
    W " />"
   W " </td>",!
   ;
   W "<td>&nbsp;</td>",!
   W "<td>"
   W $$^%W1DICT("SHOWOPENINVOICESONLY")_"&nbsp;"
   W "<input type=""checkbox"" id=""openinv"""
     W $S($G(%ARG("OPNINV")):" checked='checked'",1:"")
     W " onClick=""ClickOpenInvoices()"""
   W " >",!
   W "</td>",!
   ;
   W "<td>"
    D SORTSP
   W "</td>"
   ;
   W " <td>",!
    D SHOWBUT
   W " </td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
ORDKINDSHOW ;
 W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr>",!
   W "<td>"_$$^%W1DICT("OPENORDERS")
    W "&nbsp;<input id=""openord"" type=""checkbox"" "
    W $S($$ORDOPEN($G(%ARG("ORDKND"))):" checked=""checked"" ",1:"")
   W "></td>",!
   W "<td>"_$$^%W1DICT("CLOSEDORDERS")
    W "&nbsp;<input id=""closedord"" type=""checkbox"" "
    W $S($$ORDCLOSED($G(%ARG("ORDKND"))):" checked=""checked"" ",1:"")
   W " ></td>"
   W "<td>"_$$^%W1DICT("DELETEDORDERS")
    W "&nbsp;<input id=""delord"" type=""checkbox"" "
    W $S($$ORDDEL($G(%ARG("ORDKND"))):" checked=""checked"" ",1:"")
   W " ></td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
SORTSP ;
 W $$^%W1DICT("SORTBYSUPPLIERS")_"&nbsp;"
 W "<input type=""checkbox"" id=""sortspk"""
  W $S($$SORTSPK:" checked='checked'",1:"")
  W " onClick=""ShowRed()"""
 W " >",!
 Q
 ;
SHOWBUT ;
 ;;D ROUNDBUT^%W1JS("ShowInvc",$$^%W1DICT("SHOW"),"ShowInvoices('"_$G(%ARG("VD"))_"')","color:green","wh,22")
 D ^W4BUTTON("ShowInvc",$$^%W1DICT("SHOW"),"ShowInvoices('"_$G(%ARG("VD"))_"')","color:green")
 Q
 ;
KOT ;
 W "  <tr>",!
 W "   <th>",!
 N HD S HD=$S($$IHZ:"ORDER2SUPPLIER",$$TM:"DELIVERYDOC",$$ITZ:"INCOMEDLVBACKDOC",$D(PY):"PAYMENT",1:"INVOICE")
 W "    "_$$^%W1DICT(HD)
 D WEX(HD,"DICT")
 W "   </th>",!
 I '$D(PY) D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("TODATE")
 .D WEX("TODATE","DICT")
 .W "   </th>",!
 I '$G(PRINT)!$D(PY) D
 .W "   <th>",!
 .I '$D(PY) W "    "_$$^%W1DICT("TYPINGTIME")
 .I $D(PY) W "    "_$$^%W1DICT("PAYMENTDAT")
 .W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SPKNUMBER")
 D WEX("SPKNUMBER","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SPKNAME")
 D WEX("SPKNAME","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUM")
 D WEX("SUM","DICT")
 W "   </th>",!
 I $$CODDOC="ITM"!($$CODDOC="ITZ")!($$CODDOC="IHZ") D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("INVOICE")
 .D WEX("INVOICE","DICT")
 .W "   </th>",!
 .
 .W "   <th>",!
 .W "    "_$$^%W1DICT("COMMENT")
 .D WEX("COMMENT","DICT")
 .W "   </th>",!
 Q
 ;
 ;
TOT(SPK) ;
 I $G(SPK),'$G(SHSB(SPK)) Q
 ;
 N BGCOLOR S BGCOLOR="yellow"
 I $G(SPK) S BGCOLOR="orange"
 ;
 W "<tr style=""background-color:"_BGCOLOR_";color:black;font-weight:bold"">",!
 W "<td>"_$$^%W1DICT("TOTAL")_"</td>",!
 ;
 W "<td align=""center"">"
  I $G(SPK)="" W $G(SHSB)
  I $G(SPK) W SHSB(SPK)
 W "</td>",!
 ;
 I '$G(PRINT),'$D(PY) D
 .W "<td align=""center"">"
 .D
 ..I $G(SPK)=""!($$CODDOC'="IHB") W "&nbsp;" Q
 ..I $G(SPK) D
 ...I '$J($G(SITRA(SPK)),1,1) W "&nbsp;" Q
 ...D ^W4BUTTON("pay","PAY","Pay2Suppl('"_SPK_"','"_$G(%ARG("MEDAT"))_"','"_$G(%ARG("ADDAT"))_"')","color:blue")
 .W "</td>"
 ;
 I $G(SPK)="" D
 .W "<td>&nbsp;</td>",!
 .W "<td>&nbsp;</td>",!
 ;
 I $G(SPK) D
 .W "<td>"_SPK_"</td>",!
 .W "<td>"_$$H2U^%L1FRM($$NAME^W4SPK(SPK))_"</td>",!
 ;
 W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN($S($G(SPK):$G(STOT(SPK)),1:STOT),1)_"</td>",!
 I $$TM!$$ITZ!$$IHZ D  Q
 .W "<td>&nbsp;</td>",!
 ;
 I '$D(PY) D
 .W "<td>&nbsp;</td>",!
 .W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN($S($G(SPK):$G(SSHUL(SPK)),1:SSHUL),1)_"</td>",!
 ;
 I $D(PY) W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN($S($G(SPK):STOPAY(SPK),1:STOPAY),1)_"</td>",!
 ;
 I '$G(PRINT) W "<td>&nbsp;</td>",!
 W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN($S($G(SPK):$G(SITRA(SPK)),1:SITRA),1)_"</td>",!
 ;;W "<td "_$$NUM^%W1ALIGN_" >&nbsp;</td>",!
 W "</tr>",!
 Q
 ;
 ;
PAYMENTSLIST(PRINT) ;
 N (SPK,NOM,PRINT,JB,SHOWKIND,ONCLICKSHOW,BORDER,%ARG,%REM,FLCSV)
 N INVLIST D ^%L1TS
 S INVLIST=$$^%W1DICT("PAYMENTSLIST")
 ;
 S WD="30%"
 ;
 I $G(SPK) D
 .N SPKSPK1 S SPKSPK1=SPK_"<>"_$$H2U^%L1FRM($$NAME^W4SPK(SPK))
 .S INVLIST=$$^%W1DICT("SUPPLPAYMENTSLIST")
 .S WD="16%"
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
 W "<tr>"
 W " <td width="""_WD_""">"
  W "&nbsp;"
 W " </td>",!
 W " <td"
 W "  style=""color:black;font-size:"_$$^W3FSZ(14)
 W """>"_INVLIST_"</td>"
 W " <td width=""3%"">&nbsp;</td>",!
 W " <td>"
 I '$G(PRINT) D
 .D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"PrintInvoices('HRFB')","color:blue","wh,22")
 W " </td>",!
 W "</tr>",!
 W "</table>",!
 ;
 D RADIOSHOW^W4LHB
 ;
 D SORTSP
 ;
PAYMTB ;
 N WDT S WDT=98
 I $$TM S WDT=70
 N STOT,SPY,SITRA,STOPAY S (STOT,SPY,STOPAY,SITRA)=0
 N DIR D DIR
 N NOM,SP,SP0,A
 ;
 W "<table id=""listpayments"" border=""1""  width="""_WDT_"%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 S PY="" D KOT
 W "   <th>",!
 W "    "_$$^%W1DICT("TOPAY")
 D WEX("TOPAY","DICT")
 W "   </th>",!
 I '$G(PRINT) D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("INVOICES")
 .W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("BALANCE")
 D WEX("BALANCE","DICT")
 W "   </th>",!
 D WEXR
 W "</tr>",!
 ;
 N MAX
 S MAX=$$SHOWLAST
 I $G(PRINT)!$G(%ARG("OPNINV")) S MAX=$$MAX9
 S ENDCYC=0
 ;
 I $$SORTSPK,'$G(SPK) D  G PAYMTB1
 .N N,SPK,TMPTS
 .S TMPTS=$$^W4MAIN("TMPTS") K @TMPTS
 .N DRC,I S DRC=1
 .I $$SHOWKIND=1,COLMAX S DRC=-1
 .S N="",I=0 F  S N=$O(@$$^W4GL("W4TSHL")@(N),DRC) Q:N=""  S I=I+1 Q:COLMAX&(I>COLMAX)  D
 ..S SPK=$P($G(^(N)),"\") Q:'SPK
 ..S @TMPTS@(SPK,N)=$G(@$$^W4GL("W4TSHL")@(N))
 .S SPK="" F  S SPK=$O(@TMPTS@(SPK)) Q:SPK=""  D
 ..S N="" F  S N=$O(@TMPTS@(SPK,N)) Q:N=""  D
 ...D LINEPY(N,$$SPK^W4PY(N),$G(PRINT))
 ..N SHSB S SHSB(SPK)=$G(SPY(SPK))
 ..D TOT(SPK)
 .K @TMPTS
 ;
 S NOM="" F  S NOM=$O(@$$^W4GL("W4TSHL")@(NOM),-1) Q:NOM=""  D  Q:ENDCYC
 .I $G(SPK),$$SPK^W4PY(NOM)'=SPK Q
 .D LINEPY(NOM,$$SPK^W4PY(NOM),$G(PRINT))
 ;
PAYMTB1 ;-- TOTALS
 I $G(%ARG("OPNINV"))!$$SORTSPK!$G(SPK)!(SHOWKIND=2) D
 .S PY="" D TOT("")
PAYMTBEND ;
 W "</table>",!
 Q
 ;
 ;
MAX9() Q 99999999
 ;
SP(SP0)
 N SP
 S SP=SP0
 I SP0["+" S SP=$P(SP0,"+")
 I SP0["^" S SP=$P(SP0,"^")
 I SP0["W" S SP=$P(SP0,"W")
 Q SP
 ;
 ;
IHB(SPK,CODDOC,N)
 N IHB
 I $G(SPK)="" Q ""
 I $G(CODDOC)="" Q ""
 I $G(N)="" Q ""
 S IHB=$G(@$$^W4GL("W4INP")@(SPK,CODDOC,N,"IHB"))
 I 'IHB S IHB=-$G(@$$^W4GL("W4INP")@(SPK,CODDOC,N,"IHBZ"))
 I IHB>0 S IHB1=+IHB
 I IHB<0 S IHB1=-IHB
 Q IHB
 ;
 ;
LINEINVC(N,SPK,CODDOC,PRINT,INVC) ;
 ;
 D ^W4HSBGET(N,CODDOC,SPK) Q:$D(W4HSB)<10
 ;
 I $$PY,$J($G(W4HSB("PAID")),1,1)'<$J($G(W4HSB("TOT")),1,1)&(W4HSB("TOT")>0) Q
 I $$PY,$J($G(W4HSB("PAID")),1,1)'>$J($G(W4HSB("TOT")),1,1)&(W4HSB("TOT")<0) Q
 ;
 I '$$PY,$$SHOWKIND=2,$G(W4HSB("DT"))<$$^%L1DC($G(%ARG("MEDAT")),3)!($G(W4HSB("DT"))>$$^%L1DC($G(%ARG("ADDAT")),3)) Q
 I '$$PY,$$SHOWKIND=3,$G(%ARG("NOMDOC"))'=N Q
 ;
 ;
 I CODDOC="IHBZ",INVC,INVC<8 Q
 I CODDOC="IHB",INVC,'$$IHBTM(SPK,+N),'$$NODET(SPK,CODDOC,+N),'$$INVCHB(INVC) Q
 I CODDOC="IHB",INVC,'$$IHBTM(SPK,+N),$$NODET(SPK,CODDOC,+N),'$$INVCARM(INVC) Q
 I CODDOC="IHB",INVC,$$IHBTM(SPK,+N),'$$INVCHBTM(INVC) Q
 ;
 I CODDOC="IHZ",INVC,'$$ORDCLOSED(INVC),$$CLOSEBYHB(SPK,CODDOC,N) Q
 I CODDOC="IHZ",INVC,'$$ORDOPEN(INVC),'$$CLOSEBYHB(SPK,CODDOC,N),'$$DELETED(SPK,CODDOC,N) Q
 I CODDOC="IHZ",INVC,'$$ORDDEL(INVC),$$DELETED(SPK,CODDOC,N) Q
 ;
 I $G(%ARG("NOINVC")),$$IHB(SPK,CODDOC,+N) Q
 ;
LI1 N ITRA S ITRA=""
 S ITRA=$J(W4HSB("TOT")-W4HSB("PAID"),1,1)
 ;;I $$IPY S ITRA=-ITRA
 ;
 I +ITRA=0,'$$TM,$G(%ARG("OPNINV")) Q
 ;
 I '$G(MAX) S MAX=$$MAX9
 I SHSB+1>MAX S ENDCYC=1 Q
 S SHSB=SHSB+1
 I $G(SPK) S SHSB(SPK)=$G(SHSB(SPK))+1
 ;
 W "<tr "
  D
  .I $$DOCHBZ(CODDOC)!$$ITZ D  Q
  ..W $$TRSTYLE("pink")
  .I $$DOCHB(CODDOC),$$NODET(SPK,CODDOC,+N) D  Q
  ..W $$TRSTYLE("lightblue")
  .I $$DOCTM(CODDOC)!($$DOCHB(CODDOC)&'$$IHBTM(SPK,+N)) D
  ..W $$TRSTYLE("lightyellow")
  .I $$DOCIHZ(CODDOC) D
  ..I $$DELETED(SPK,CODDOC,+N) W $$TRSTYLE("pink") Q
  ..W $$TRSTYLE("#BEFFDC")
 W ">"
 ;
 W $$TDL_" "
 W " id=""td"_+N_"_"_SPK_"_"_CODDOC_""" "
 W " style="""
 N LHBCUR
 S LHBCUR=$$GET^%W1PRM("LHBCUR")
 S LHBCUR=$P(LHBCUR,";")_";"_$P(LHBCUR,";",2)
 I $$DOCHBZ(CODDOC),N'["[-]",$G(PRALL) S N=N_"[-]"
 ;;I (N_";"_SPK)=LHBCUR W "border:solid 2px brown;"
 ;;I N["[-]" W "color:darkred;"
 W "text-align:center;cursor:pointer"
 W """"
 D ONCLICKHB(CODDOC,SPK,N)
 W ">&nbsp;&nbsp;&nbsp;"_N_"</td>"
 D WEX(N)
 ;
 W "<td " D ONCLICKHB(CODDOC,SPK,N) W ">&nbsp;&nbsp;"_W4HSB("TODATE")_"</td>",!
 D WEX(W4HSB("TODATE"),"D")
 ;
 I '$G(PRINT) D
 .W "<td " D ONCLICKHB(CODDOC,SPK,N) W ">&nbsp;&nbsp;"_W4HSB("TYPINGTIME")_"</td>",!
 ;
 W "<td " D ONCLICKHB(CODDOC,SPK,N) W ">&nbsp;"_SPK_"</td>",!
 D WEX(SPK)
 ;
 W "<td " D ONCLICKHB(CODDOC,SPK,N) W " >&nbsp;"_$$H2U^%L1FRM(W4HSB("SPKNAME"))_"</td>",!
 D WEX(W4HSB("SPKNAME"),"H")
 ;
 I $$DOCHBZ(CODDOC),$$HBZ S W4HSB("TOT")=$G(W4HSB("TOT"))*-1,ITRA=-ITRA
 ;
 W $$TDL_" "_$$^%W1ALIGN_" " D ONCLICKHB(CODDOC,SPK,N) W ">"
  W "&nbsp;"_$$RKVN(W4HSB("TOT"))
  D WEX(W4HSB("TOT"),"N")
 W "</td>",!
 ;
 S STOT=$G(STOT)+W4HSB("TOT")
 I $G(SPK) S STOT(SPK)=$G(STOT(SPK))+W4HSB("TOT")
 ;;S SHSB=$G(SHSB)+1
 ;
 I '$$DOCHB(CODDOC) D  G ELINE
 .N IHB,IHB1 S IHB=$$IHB(SPK,CODDOC,N)
 .I 'IHB S IHB1="&nbsp;"
 .W "<td align=""center"" " D ONCLICKHB("IHB",SPK,IHB1_$S(IHB<0:"IHBZ",IHB>0:"IHB",1:""),"'ifr'","1")
 .  W ">"_IHB1 I $$ITZ W $S(IHB<0:"[-]",IHB>0:"[+]",1:"")
 .  D WEX(IHB1_$S(IHB<0:"[-]",IHB>0:"[+]",1:""))
 .W "</td>",!
 .
 .W "<td " D ONCLICKHB(CODDOC,SPK,N) W " >&nbsp;"_$$H2U^%L1FRM(W4HSB("COMMENT"))_"</td>",!
 .D WEX(W4HSB("COMMENT"),"H")
 .
 ;
 ;
 S SSHUL=SSHUL+W4HSB("PAID")
 I $G(SPK) S SSHUL(SPK)=$G(SSHUL(SPK))+W4HSB("PAID")
 ;
 W $$TDL_" "_$$^%W1ALIGN_" " D ONCLICKHB(CODDOC,SPK,N)
   W ">&nbsp;"_W4HSB("PDATE")
   D WEX(W4HSB("PDATE"),"D")
 W "</td>",!
 ;
 W $$TDL_" "_$$^%W1ALIGN_" " D ONCLICKHB(CODDOC,SPK,N)
   W ">&nbsp;"_$S(W4HSB("TOT")<0:"",1:$$RKVN(W4HSB("PAID")))
   D WEX($S(W4HSB("TOT")<0:"",1:$$RKVN(W4HSB("PAID"))))
 W "</td>",!
 ;
 I '$G(PRINT) D
 .W "<td "_$$^%W1ALIGN_" >"
 . D SHOWPY(N,CODDOC,SPK)
 .W "</td>",!
 ;
 W $$TDL_" "_$$^%W1ALIGN_" >"
  W "&nbsp;"_$S(ITRA'="":$$RKVN(ITRA),1:"")
  D WEX(ITRA)
 W "</td>",!
 ;
 S SITRA=SITRA+ITRA
 I $G(SPK) S SITRA(SPK)=$G(SITRA(SPK))+ITRA
ELINE ;
 W "</tr>",!
 D WEXR
 Q
 ;
 ;
TRSTYLE(BGCOLOR)
 Q "style=""background-color:"_$G(BGCOLOR)_";cursor:pointer"" "
 ;
LINEPY(N,SPK,PRINT) ;
 ;
 S CODDOC="IPY"
 D ^W4HSBGET(N,CODDOC,SPK) Q:$D(W4HSB)<10
 I $G(%ARG("MESUM")),$G(W4HSB("TOT"))<%ARG("MESUM") Q
 I $G(%ARG("ADSUM")),$G(W4HSB("TOT"))>%ARG("ADSUM") Q
 ;
 I $$PY,$$SHOWKIND=2,$G(W4HSB("DT"))<$$^%L1DC($G(%ARG("MEDAT")),3)!($G(W4HSB("DT"))>$$^%L1DC($G(%ARG("ADDAT")),3)) Q
 I $$PY,$$SHOWKIND=3,$G(%ARG("NOMDOC"))'=N Q
 N OK
 I $$PY,$$SHOWKIND=4,$G(%ARG("CONTENT"))'="" D  Q:'OK
 .S OK=0 
 .N CONT S CONT=%ARG("CONTENT")
 .N GL S GL=$$^W4GL("W4TSHL")_"(N)"
 .N J F J=1:1:$L($G(@GL),"\") D  Q:OK
 ..I $P($G(@GL),"\",J)=CONT S OK=1
 .Q:OK
 .N I S I="" F  S I=$O(@GL@("C",I)) Q:I=""  I I D  Q:OK
 ..F J=1:1:$L($G(@GL@("C",I)),"\") I $P($G(@GL@("C",I)),"\",J)=CONT S OK=1
 .Q:OK
 .I CONT'="",$D(@GL@("H",CONT)) S OK=1 Q
 .N I S I="" F  S I=$O(@GL@("H",I)) Q:I=""  I I D  Q:OK
 ..F J=1:1:$L($G(@GL@("H",I)),"\") I $P($G(@GL@("H",I)),"\",J)=CONT S OK=1
 ;
 N ITRA S ITRA=""
 ;;S ITRA=$J(W4HSB("PAID")-W4HSB("TOPAY"),1,1)
 S ITRA=$J(W4HSB("TOPAY")-W4HSB("PAID"),1,1)
 ;
 I +ITRA=0,$G(%ARG("OPNINV")) Q
 ;
 I SPY+1>MAX S ENDCYC=1 Q
 S SPY=SPY+1
 I $G(SPK) S SPY(SPK)=$G(SPY(SPK))+1
 ;
 W "<tr "
 W ">"
 ;
 W " <td style=""direction:ltr;"
 N LHBCUR
 S LHBCUR=$$GET^%W1PRM("LHBCUR")
 S LHBCUR=LHBCUR_";"_$P(LHBCUR,";",2)
 I (N_";"_SPK)=LHBCUR W "border:solid 2px brown;"
 I N["[-]" W "color:darkred;"
 W "text-align:center;cursor:pointer"
 W """"
 D ONCLICKPY(N)
 W ">&nbsp;&nbsp;&nbsp;"_N_"</td>"
 D WEX(N)
 ;
 W "<td " D ONCLICKPY(N) W ">&nbsp;&nbsp;"_W4HSB("PDATE")_"</td>",!
 D WEX(W4HSB("PDATE"),"D")
 ;
 W "<td " D ONCLICKPY(N) W ">&nbsp;"_W4HSB("SPK")_"</td>",!
 D WEX(W4HSB("SPK"))
 ;
 W "<td " D ONCLICKPY(N) W " >&nbsp;"_$$H2U^%L1FRM(W4HSB("SPKNAME"))_"</td>",!
 D WEX(W4HSB("SPKNAME"),"H")
 ;
 W $$TDL_" "_$$^%W1ALIGN_" " D ONCLICKPY(N) W ">"
  W "&nbsp;"_$$RKVN(W4HSB("PAID"))
  D WEX(W4HSB("PAID"),"N")
 W "</td>",!
 ;
 S STOT=$G(STOT)+W4HSB("PAID")
 I $G(SPK) S STOT(SPK)=$G(STOT(SPK))+W4HSB("PAID")
 ;;S SPY=$G(SPY)+1
 ;
 S STOPAY=STOPAY+W4HSB("TOPAY")
 I $G(SPK) S STOPAY(SPK)=$G(STOPAY(SPK))+W4HSB("TOPAY")
 ;
 W $$TDL_" "_$$^%W1ALIGN_" " D ONCLICKPY(N)
   W ">&nbsp;"_$$RKVN(W4HSB("TOPAY"))
   D WEX(W4HSB("TOPAY"),"N")
 W "</td>",!
 ;
 I '$G(PRINT) D
 .W "<td "_$$^%W1ALIGN_" >"
 . D SHOWHB(N,"IPY",W4HSB("SPK"))
 .W "</td>",!
 ;
 W $$TDL_" "_$$^%W1ALIGN_" >"
  W "&nbsp;"_$S(ITRA:$$RKVN(ITRA),1:"")
  D WEX($S(ITRA'="":$$RKVN(ITRA),1:""))
 W "</td>",!
 ;
 S SITRA=SITRA+ITRA
 I $G(SPK) S SITRA(SPK)=$G(SITRA(SPK))+ITRA
ELINEPY W "</tr>",!
 D WEXR
 Q
 ;
W4LKH(STAM) ;
 Q +$$^W4LKH
 ;
 ;
NEWINVOICE(PRM) ;
 D GETDETSPK(PRM)
 D IFNEWSPK(PRM)
 N STHD
 K @$$^W4MAIN("TMPHB")
 S STHD=W4SPK_"\"_W4SPK1_"\"_W4KTV
 S $P(STHD,"\",15)=W4TZ
 S @$$^W4MAIN("TMPHB")=STHD
 Q
 ;
IFNEWSPK(SPK) ;
 D PUT^%W3DEB("W4SPDOC-IFNEWSPK","SPK=SPK")
 N W4SPK,W4SPK1,W4KTV,W4CITY,W4STREET,W4HOME,W4FLAT,W4FAX,W4EMAIL,W4ZIP,W4TZ
 S W4SPK=0,W4SPK1="",W4KTV=""
 ;
 I SPK["~" D GETDETSPK(SPK)
 ;
 S SPK=$P(SPK,"~")
 S SPK=$TR(SPK,"-","") Q:SPK=""
 ;
 I W4SPK,$L(W4SPK1) D
 .S @$$^W4GL("W4SPK")@(SPK)=W4SPK1
 .D
 ..I W4TEL'?.P D PUT^W4SPK(SPK,W4TEL,"TELB")
 ..I W4PELE'?.P D PUT^W4SPK(SPK,W4PELE,"PELE")
 ..I W4STREET'?.P D PUT^W4SPK(SPK,W4STREET,"KTV")
 ..I W4CITY'?.P D PUT^W4SPK(SPK,W4CITY,"IR")
 ..I W4HOME'?.P D PUT^W4SPK(SPK,W4HOME,"BAIT")
 ..I $L(W4FLAT) D PUT^W4SPK(SPK,W4FLAT,"DIRA")
 .I W4FAX D PUT^W4SPK(SPK,W4FAX,"FAX")
 .I $L(W4EMAIL) D PUT^W4SPK(SPK,W4EMAIL,"EMAIL")
 .I W4ZIP D PUT^W4SPK(SPK,W4ZIP,"MIKUD")
 .I W4TZ D PUT^W4SPK(SPK,W4TZ,"TZ")
 .I '$$D2^W4SPK(SPK) S @$$^W4GL("W4SPK")@(SPK,2)="*1*90000"
 .I '$$D3^W4SPK(SPK) S @$$^W4GL("W4SPK")@(SPK,3)=""
 ;
 Q
 ;
GETDETSPK(SPK) ;
 S W4SPK=$P(SPK,"~",1),W4SPK1=$P(SPK,"~",3)
 S W4SPK=$TR(W4SPK,"~-!.","")
 S W4SPK1=$$INVH^%L1FRM($$CNWEB^%L1FRM(W4SPK1))
 S W4TEL=$$CNWEB^%L1FRM($P(SPK,"~",4))
 I W4TEL?.P,$L($P(SPK,"~"))>6 S W4TEL=$$TEL($P(SPK,"~"))
 S W4PELE=$$CNWEB^%L1FRM($P(SPK,"~",5))
 S W4FAX=$$CNWEB^%L1FRM($P(SPK,"~",6))
 S W4EMAIL=$$CNWEB^%L1FRM($P(SPK,"~",7))
 S W4CITY=$P(SPK,"~",8)
 S W4CITY=$$INVH^%L1FRM($$CNWEB^%L1FRM(W4CITY))
 S W4STREET=$P(SPK,"~",9)
 S W4STREET=$$INVH^%L1FRM($$CNWEB^%L1FRM(W4STREET))
 S W4HOME=$$CNWEB^%L1FRM($P(SPK,"~",10))
 S W4FLAT=$$CNWEB^%L1FRM($P(SPK,"~",11))
 S W4ZIP=$$CNWEB^%L1FRM($P(SPK,"~",12))
 S W4TZ=$$CNWEB^%L1FRM($P(SPK,"~",13))
 S W4KTV=W4STREET
 I $L(W4HOME),$L(W4FLAT) S W4KTV=W4HOME_"/"_W4FLAT_" "_W4KTV
 I $L(W4HOME),'$L(W4FLAT) S W4KTV=W4HOME_" "_W4KTV
 I $L(W4CITY) S W4KTV=W4CITY_" , "_W4KTV
 I $L(W4ZIP) S W4KTV=W4ZIP_" "_W4KTV
 Q
 ;
 ;
TEL(SPK) ;
 S SPK=$TR(SPK,"-","")
 I $E(SPK)="1" Q $E(SPK)_"-"_$E(SPK,2,4)_"-"_$E(SPK,5,20)
 I $E(SPK)'="0" Q SPK
 I $E(SPK,1,2)="02"!($E(SPK,1,2)="03")!($E(SPK,1,2)="04")!($E(SPK,1,2)="08") Q $E(SPK,1,2)_"-"_$E(SPK,3,20)
 Q $E(SPK,1,3)_"-"_$E(SPK,4,20)
 ;
NOIDKKTV(SPK) ;
 I '$G(SPK) Q 0
 I $L($$BAIT^W4SPK(SPK)) Q 1
 I $L($$DIRA^W4SPK(SPK)) Q 1
 I $L($$CITY^W4SPK(SPK)) Q 1
 Q 0
 ;
ONCLICKHB(CODDOC,SPK,NOM,IFR,VW) ;
 ;;W " style=""cursor:pointer";
 ;;W """"
 I $$TM,NOM?1N.N S NOM=NOM_"ITM"
 I $$ITZ,NOM?1N.N S NOM=NOM_"ITZ"
 I $$IHZ,NOM?1N.N S NOM=NOM_"IHZ"
 I $G(IFR)="" S IFR="self"
 I $G(VW)="" S VW=""
 W " onClick=""ShowSupplInvoice('"_SPK_"','"_NOM_"',"_IFR_",'"_CODDOC_"','"_VW_"')"" "
 Q
 ;
ONCLICKPY(N) ;
 W " style=""cursor:pointer";
 W """"
 W " style=""cursor:pointer"" onClick=""ShowPayment('"_N_"')"""
 Q
 ;
CODDOC(STAM) ;
 I $G(%ARG("VD"))="IHBZ" Q "IHBZ"
 I $$GET^%W1PRM("VD")="IHBZ" Q "IHBZ"
 I $G(%ARG("VD"))="ITZ" Q "ITZ"
 I $$GET^%W1PRM("VD")="ITZ" Q "ITZ"
 I $G(%ARG("VD"))="IHZ" Q "IHZ"
 I $$GET^%W1PRM("VD")="IHZ" Q "IHZ"
 I $$TM Q "ITM"
 I $G(%ARG("VD"))="IPY" Q "IPY"
 I $$GET^%W1PRM("VD")="IPY" Q "IPY"
 Q "IHB"
 ;
HBZ(STAM)
 I $$CODDOC="IHBZ" Q 1
 Q 0
 ;
ITZ(STAM)
 I $$CODDOC="ITZ" Q 1
 Q 0
 ;
IHZ(STAM)
 I $$CODDOC="IHZ" Q 1
 Q 0
 ;
IPY(STAM)
 I $$CODDOC="IPY" Q 1
 Q 0
 ;
 ;
SHOWALL(SPK,MAX,INVC) ;
 N N,VRM,DT,CODDOC,PRALL,II,ENDCYC,NOM
 I '$G(MAX) S MAX=$$MAX9
 S PRALL=1,ENDCYC=0
 S II=0
 ;
 I $$SORTSPK,'$G(SPK) D  Q
 .N VRM,W4HSB,SPK,CODDOC,NOM,DT
 .S VRM=$$^W4MAIN("VRM") K @VRM
 .
 .S SPK="" F  S SPK=$O(@$$GLS@(SPK),-1) Q:SPK=""  D
 ..F CODDOC="IHB","IHBZ" D
 ...S NOM="" F  S NOM=$O(@$$GLS@(SPK,CODDOC,NOM)) Q:NOM=""  D
 ....I $D(^(NOM))=1,$E(^(NOM),1,5)="\\\\\" K ^(NOM) Q
 ....D ^W4HSBGET(NOM,CODDOC,SPK)
 ....N DT S DT=$G(W4HSB("DT"))
 ....S @VRM@(SPK,DT_"-"_CODDOC_"-"_NOM)=""
 ..
 ..S NOM="" F  S NOM=$O(@VRM@(SPK,NOM)) Q:NOM=""  D
 ...N NOM1 S NOM1=$P(NOM,"-",3,20)
 ...S CODDOC=$P(NOM,"-",2)
 ...D LINEINVC(NOM1,SPK,CODDOC,$G(PRINT),INVC)
 ..
 ..D TOT(SPK)
 .K @VRM
 ;
 D DIR
 ;
 N DRC S DRC=-1
 I $$SORTSPK S DRC=1
 ;
 S DT="" F  S DT=$O(@DIR@(DT),DRC) Q:DT=""  I DT D  Q:ENDCYC
 .I 'SPK D  Q
 ..F CODDOC="IHB","IHBZ" D
 ...S SPK="" F  S SPK=$O(@DIR@(DT,SPK)) Q:SPK=""  D SHOWALL1(DT,CODDOC,SPK,INVC) Q:ENDCYC
 .
 .F CODDOC="IHB","IHBZ" D
 ..D SHOWALL1(DT,CODDOC,SPK,INVC)
 ;
 I $$SORTSPK D TOT(SPK)
 Q
 ;
 ;
SHOWALL1(DT,CODDOC,SPK,INVC) ;
 N NOM
 I '$G(MAX) S MAX=$$MAX9
 N DRC S DRC=-1
 I $$SORTSPK S DRC=1
 S NOM="" F  S NOM=$O(@DIR@(DT,SPK,CODDOC,NOM),DRC) Q:NOM=""  D  Q:ENDCYC
 .D LINEINVC(NOM,SPK,CODDOC,$G(PRINT),INVC)
 Q
 ;
 ;
SHOWSPK(CODDOC) ;
 N N,VRM,DT,PRALL,II,ENDCYC,NOM,GLS
 N MAX I $$SHOWKIND'=1 S MAX=$$MAX9
 ;
 S PRALL=1,ENDCYC=0
 S II=0
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 S SPK="" F  S SPK=$O(@$$GLS(CODDOC)@(SPK)) Q:SPK=""  D
 .S NOM="" F  S NOM=$O(@$$GLS(CODDOC)@(SPK,CODDOC,NOM)) Q:NOM=""  D
 ..D CRVRM(SPK,CODDOC,NOM)
 .S NOM="" F  S NOM=$O(@VRM@(SPK,CODDOC,NOM)) Q:NOM=""  D
 ..D LINEINVC($P(NOM,"-",2,20),SPK,CODDOC,$G(PRINT),INVC)
 .D TOT(SPK)
 K @VRM
 ;
 Q
 ;
 ;
CRVRM(SPK,CODDOC,NOM) ;
 N (JB,%ARG,SPK,CODDOC,NOM,VRM)
 ;;S NOM="" F  S NOM=$O(@$$GLS(CODDOC)@(SPK,CODDOC,NOM)) Q:NOM=""  D
 D
 .D ^W4HSBGET(NOM,CODDOC,SPK)
 .I $G(%ARG("MESUM")),$G(W4HSB("TOT"))<%ARG("MESUM") Q
 .I $G(%ARG("ADSUM")),$G(W4HSB("TOT"))>%ARG("ADSUM") Q
 .S DT=$G(W4HSB("DT"))
 .S @VRM@(SPK,CODDOC,DT_"-"_NOM)=""
 Q
 ;
RKVN(RKV,DR) ;
 I $G(DR)="" S DR=2
 N ST S ST=""
 I RKV<0 S ST="<span style=""color:darkred"">"
 S ST=ST_$J(RKV,DR,DR)
 I RKV<0 S ST=ST_"</span>"
 Q ST
 ;
ZV(STAM) ;
 Q "<span style=""color:red"">*</span>"
 ;
INIT ;
 I $G(%ARG("FIRST")) D
 .D KILL^%W1PRM("DAT")
 .D KILL^%W1PRM("LHBCUR")
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 D KILL^%W1PRM("VD")
 I $L($G(%ARG("VD"))) D PUT^%W1PRM("VD",%ARG("VD"))
 D KILL^%W1PRM("DOC")
 I $L($G(%ARG("DOC"))) D PUT^%W1PRM("DOC",%ARG("DOC"))
 D PUT^%W1PRM("IFRURSH",1)
 K @$$^W4MAIN("TMP")
 K @$$^W4MAIN("TMPHM")
 K @$$^W4MAIN("TMPY")
 K @$$^W4MAIN("TMPHB")
 Q
 ;
HEAD ;
 I $$PY D  Q
 .I '$G(%ARG("ADV")) W $$^%W1DICT("PAYMENTS") Q
 .I $G(%ARG("ADV")) W $$^%W1DICT("PAYMENTS2SUPPLIERSINADVANCE") Q
 I $$HBZ D  Q
 .W $$^%W1DICT("INCOMEDEBETINVOICES")
 I $$TM D  Q
 .W $$^%W1DICT("SUPPLDLVDOC")
 I $$ITZ D  Q
 .W $$^%W1DICT("INCOMEDLVBACKDOC")
 I $$IHZ D  Q
 .W $$^%W1DICT("ORDER2SUPPLIER")
 I '$G(%ARG("ARM")) D  Q
 .W $$^%W1DICT("SUPPLINVOICE")
 I $G(%ARG("ARM")) D  Q
 .W $$^%W1DICT("SUPPLSERVICEINVOICE")
 Q
 ;
DIR ;
 S DIR=$$^W4GL("W4INPDIR")
 Q
 ;
INVCHBTM(INVC) ; MERUCEZET
 I +$G(INVC)#2!(+$G(INVC)=0) Q 1
 Q 0
 ;
INVCARM(INVC) ;
 I (+$G(INVC)\2)#2!(+$G(INVC)=0) Q 1
 Q 0
 ;
INVCHB(INVC) ;
 I ($G(INVC)\4)#2!(+$G(INVC)=0) Q 1
 Q 0
 ;
INVCDEB(INVC) ;
 I (+$G(INVC)\8)#2!(+$G(INVC)=0) Q 1
 Q 0
 ;
SHOWHB(N,COODC,SPK) D SHOWPY(N,CODDOC,SPK)
 Q
 ;
SHOWPY(N,CODDOC,SPK) ;
  N (N,CODDOC,SPK,%ARG,JB,%REM,FLCSV) D ^%L1TS
  D ^W4HSBGET(N,CODDOC,SPK)
  I $G(W4HSB("NPY"))?.P W "&nbsp;" Q
  ;
  W "<table width=""100%"" cellspacing=""0"" ><tr>",!
  W " <td width=""55%"">",!
  I W4HSB("NPY")'["," D
  . W " <input type=""text"" size=""4"" id=""hbpy"_N_""" readonly=""readonly"""
  . W " value="""_$P(W4HSB("NPY"),":",2)_""" >",!
  ;
  I W4HSB("NPY")["," D
  .W "<select id=""hbpy"_N_""" >"
  .N K F K=1:1:$L(W4HSB("NPY"),",") D
  ..N DOC S DOC=$P($P(W4HSB("NPY"),",",K),":",2) Q:'DOC
  ..W "<option>"_DOC_"</option>",!
  .W "</select>",!
  W "</td>",!
  ;
  W "<td width=""45%"">"
   I '$$DOCPY(CODDOC) D ROUNDBUT^%W1JS("showpy",$$^%W1DICT("SHOW"),"ShowPayment(GetVl('hbpy"_N_"'),'1','ifr')","color:green","wh,22")
   I $$DOCPY(CODDOC) D ROUNDBUT^%W1JS("showhb",$$^%W1DICT("SHOW"),"ShowSupplInvoice('"_SPK_"',GetVl('hbpy"_N_"'),'ifr','','1')","color:green","wh,22")
  W "</td>",!
  W "</tr></table>",!
  Q
  ;
ALL(STAM) ;
 I $$CODDOC'["IHB" Q 0
 N INVC S INVC=+$G(%ARG("INVC"))
 I INVC=0 Q 1
 I INVC=15 Q 1
 Q 0
 ;
ALLHB(STAM) Q 15 ;9
 ;
DOCTM(CODDOC) ;
 I CODDOC="ITM" Q 1
 Q 0
 ;
DOCHB(CODDOC) ;
 I CODDOC["IHB" Q 1
 Q 0
 ;
IHBTM(SPK,NOM) ;
 I $D(@$$^W4GL("W4INP")@(SPK,"IHB",NOM,"ITM")) Q 1
 I $D(@$$^W4GL("W4INP")@(SPK,"IHB",NOM,"ITZ")) Q 1
 Q 0
 ;
DOCHBZ(CODDOC) ;
 I CODDOC["IHBZ" Q 1
 Q 0
 ;
DOCITZ(CODDOC) ;
 I CODDOC["ITZ" Q 1
 Q 0
 ;
DOCIHZ(CODDOC) ;
 I CODDOC["IHZ" Q 1
 Q 0
 ;
DOCPY(CODDOC) ;
 I CODDOC["IPY" Q 1
 Q 0
 ;
SHOWKIND(STAM) ;
 Q $G(%ARG("SHOWKIND"))
 ;
SHOWLAST(STAM) ;
 Q $$SHOWLAST^W4LHB
 ;
DOCEXIST(PRM) ;
 N SPK,VD,NOM
 S SPK=$P(PRM,";")
 S VD=$P(PRM,";",2)
 S NOM=+$P(PRM,";",3)
 I $G(SPK)=""!($G(VD)="")!($G(NOM)="") Q 0
 ;;I 'NOM Q 0
 I $L(VD)>4,$E(VD,$L(VD)-1,$L(VD))="TM" S VD=$E(VD,1,$L(VD)-2)
 I $D(@$$^W4GL("W4INP")@(SPK,VD,NOM))=11,$$NEWMLY^W3PRM Q 1
 I $D(@$$^W4GL("W4INP")@(SPK,VD,NOM)),'$$NEWMLY^W3PRM Q 1
 Q 0
 ;
IHBZ(STAM) ;
 I $G(%ARG("VD"))="IHBZ" Q 1
 I $$GETP^%W1PRM("VD")="IHBZ" Q 1
 Q 0
 ;
OFINVC(PRM) ;
 N SPK,VD,NOM
 S SPK=$P(PRM,";")
 S VD=$P(PRM,";",2)
 S NOM=$P(PRM,";",3)
 I $G(SPK)=""!($G(VD)="")!($G(NOM)="") Q 0
 I '$D(@$$^W4GL("W4INP")@(SPK,VD,NOM)) Q 0
 S OK=+$G(@$$^W4GL("W4INP")@(SPK,VD,NOM,"IHB"))
 I 'OK S OK=+$G(@$$^W4GL("W4INP")@(SPK,VD,NOM,"IHBZ"))
 Q OK
 ;
FREE(PRM) ;
 N SPK,VD,NOM
 S SPK=$P(PRM,";")
 S VD=$P(PRM,";",2)
 S NOM=$P(PRM,";",3)
 I $G(SPK)=""!($G(VD)="")!($G(NOM)="") Q 0
 I $D(@$$^W4GL("W4FREE")@(SPK,VD,NOM)) Q 1
 Q 0
 ;
NODET(SPK,VD,NOM) ;
 Q $$NODET^W4SPHBY(SPK,VD,NOM)
 ;
CLOSEBYHB(SPK,CODDOC,N) ;
 I $D(@$$^W4GL("W4INP")@(SPK,CODDOC,N,"IHB")) Q 1
 I $D(@$$^W4GL("W4INP")@(SPK,CODDOC,N,"IHBZ")) Q 1
 Q 0
 ;
DELETED(SPK,CODDOC,N) ;
 I $D(@$$^W4GL("W4INP")@(SPK,CODDOC,N,"DELETED")) Q 1
 Q 0
 ;
ORDOPEN(ORDKND) ;
 I ORDKND#2 Q 1
 Q 0
 ;
ORDCLOSED(ORDKND)
 I (ORDKND\2)#2 Q 1
 Q 0
 ;
ORDDEL(ORDKND) ;
 I (ORDKND\4)#2 Q 1
 Q 0
 ;
OPCSV ;
 D OPCSV^W4EX("W4SPDOC")
 Q
 ;
CLCSV ;
 D CLCSV^W4EX
 Q
 ;
DIRL(STAM) ;
 N DIR S DIR=$$WEBL^W3MAIN_+$$GET^%W1PRM("MSD")_"/"
 Q DIR
 ;
EXCEL(STAM) ;
 Q $$EXCEL^W4EX
 ;
SORTSPK(STAM) ; 
 Q $G(%ARG("SORTSPK")) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
