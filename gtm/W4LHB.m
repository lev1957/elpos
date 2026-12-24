W4LHB ; [ 07.05.26 09:22 ] [ 06.05.26 12:59 ] [ 21.03.25 13:03 ] 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $$DENIED Q
 N (JB,%ARG,%REM)
 N LKH S LKH=$$^W4CDLK($G(%ARG("CODE")))
 I LKH="",$$HMK,$$^W4LKHCSR S LKH=$$LKHDFLT^W4LKHCSR
 I LKH="",$G(%ARG("VD"))="TM" S LKH=$G(@$$^W4PRM@("LKHTM"))
 N SHOWKIND S SHOWKIND=$G(%ARG("SHOWKIND"))
 I 'SHOWKIND S SHOWKIND=1
 S ONCLICKSHOW=" onClick=""OnClickShow(this)"" "
 S (MAX,COLMAX)=$$SHOWLAST
 S W4LHB=""
 ;
 ;;I $$CODDOC="TZ",$G(%ARG("INVC"))="" S %ARG("INVC")=8
 ;
 D OPCSV^W4EX("W4LHB")
 ;
 S CODDOC=$$CODDOC
 I $G(%ARG("VD"))="HBZ" D PUT^%W1PRM("VD","HBZ")
 ;
 W "<div align=""center"" onKeyPress=""w4lhbKeyPress(event)"" >",!
 ;----------------------------------------------------
 I $G(%ARG("PRINT"))!$G(%ARG("SEND2MAIL")) D  Q  ; PRINT INVOICES LIST
 .D LIST
 .W "</div>",!
 ;----------------------------------------------------
 ;
 D CUSTCARD(LKH)
 ;
 W "<tr><td colspan=""6"">&nbsp;</td></tr>",!
 ;
 D BUTTONS
 ;
 D LINE
 ;
 W "</table>",!
 W "</div>",!
 ;
 W "<br />",!
 W "<div>",!
 ;
 D LIST
 W "</div>",!
 D CLCSV^W4EX
 Q
 ;
 ;
LIST ;
 N VD S VD=$G(%ARG("VD"))
 D
 .I $$HB,'$$HI D:$$^W4LKH!$$NEWMLY^W3PRM  D INVOICESLIST("ALL") Q
 ..Q:$G(PRINT)
 ..Q:$$HBZ(VD)
 ..S %ARG("VD")="TM"
 ..N TMHB S TMHB=1
 ..D INVOICESLIST("TM") ; -----TM LIST
 ..S %ARG("VD")=VD
 .
 .I $$HBZ(VD) D:$$^W4LKH!$$NEWMLY^W3PRM  D INVOICESLIST("ALL") Q
 ..Q:$G(PRINT)
 ..N VD S VD=$G(%ARG("VD"))
 ..Q:$$HBZ(VD)
 ..S %ARG("VD")="TMZ"
 ..N TMHBZ S TMHBZ=1
 ..D INVOICESLIST("TMZ") ; -----TM LIST
 ..S %ARG("VD")=VD
 .
 .I $$HI D INVOICESLIST("HI") Q
 .
 .;;I $$CB D RECEIPTLIST D:'$G(PRINT)  Q
 ..W "<br /><br />",!
 ..D INVOICESLIST("ALL")
 .
 .I $$CB D RECEIPTLIST W "<p></p><table><tr>" D PRNEX W "</tr></table>",! Q
 .
 .I $$HMK D INVOICESLIST("HMK") Q
 .
 .I $$TM D INVOICESLIST("TM") Q
 .
 .I $$TMZ D INVOICESLIST("TMZ") Q
 .
 .I $$HZ D ORDLIST("HZ") Q
 .
 .I $$HZMH D ORDLIST("HZMH") Q
 .
 .I $$HZMHC D PRCOFRCLIST Q
 .
 .I $$SRV D SRVCARDLIST Q
 .
 Q
 ;
 ;
WEX(VL,PR)
 Q:$G(TMHB)
 Q:$G(TMHBZ)
 D ^W4EX(VL,$G(PR))
 Q
 ;
WEXR ;
 D WEXR^W4EX
 Q
 ;
CUSTCARD(LKH) ;
 N W4HSB
 I $G(%ARG("NOM")),$G(%ARG("NEWCUST"))=""!($G(%ARG("NEWCUST"))=0) D
 .N NOM S NOM=$G(%ARG("NOM"))
 .D ^W4HSBGET(NOM,$$CODDOC)
 ;
 W "<br><span style=""color:red;text-align:center"">"_$$^%W1DICT("FLDMUSTASTR")_"</span><br><br>",!
 I $$^W4TABLET=2 G CUSTCARDPHONE
 ;
 W "<table width=""85%"" cellpadding=""3"" border=""0"" style=""padding:10px;border:ridge;2px"" dir="""_$$^%W1DIR_""">",!
  D FIRSTLINE
  W "<tr>"
   D TDCUST
   D TDNAME
  W "</tr>",!
     ;
  W "<tr>",!
   D TDTEL
   D TDPELE
  W "</tr>",!
  ;
  W "<tr>",!
   D TDFAX
   D TDEMAIL 
  W "</tr>",!
  ;
  D TRADDR
  ;
  W "<tr>",!
   D TDHOV
   D TDDATE 
  W "</tr>",!
  ;
  I $$HZ D
  .W "<tr>"
  . D TDDOCNUM
  .W "</tr>",!
 Q
 ;
 ;
CUSTCARDPHONE ;
 W "<table cellpadding=""3"" border=""0"" "
  W "style=""padding:10px;border:ridge;2px"" dir="""_$$^%W1DIR_""" "
 W ">",!
  D FIRSTLINE
  W "<tr>"
   D TDCUST
  W "</tr>",!
  ;
  W "<tr>"
   D TDNAME
  W "</tr>",! 
     ;
  W "<tr>",!
   D TDTEL
  W "</tr>",!
  ;
  W "<tr>"
   D TDPELE
  W "</tr>",!
  ;
  W "<tr>",!
   D TDFAX
  W "</tr>",!
  ;
  W "<tr>"
   D TDEMAIL 
  W "</tr>",!
  ;
  D TRADDR
  ;
  W "<tr>",!
   D TDHOV
  W "</tr>",!
  ;
  W "<tr>"
   D TDDATE 
  W "</tr>",!
  ;
  I $$HZ D
  .W "<tr>"
  . D TDDOCNUM
  .W "</tr>",!
 Q 
 ;
 ;
TDCUST ;
 W "<td width=""16%""> "
  W $$ZV_$$^%W1DICT("CUSTCODE")
  I $$W4LKH D
  .W "<br><span style=""font-size:"_$$^W3FSZ(8)_";color:gray"">"
  . W $$^%W1DICT("TELREC")
  .W "</span>"
 W "</td>",!
 ;
 W "  <td width="""_$S($$^W4TABLET=2:"45%",1:"34%")_""">"
  W "<div style=""display:flex"">",!
  W "<input type=""text"" tabindex=""1"" id=""custcd""  "
  W "maxlength=""14"" size=""14"" value="""_LKH_""" "
  I $$VIEW W " readonly=""readonly"" "
  I '$$VIEW D
  .W " onClick=""this.select()"" onKeyDown=""OnKeyDownCd(event,this)"" "
  .W " onChange=""Find('custcd','custcd!','LKH')"" "
  .;;W " onBlour=""ClrCookieCd()"" "
  W ">",!
  I '$$VIEW D
  .W $$NBSP^%L1FRM(2)
  .W "<img width="""_$$^W4KF(20)_"px"" id=""filter"" src=""w3filter.jpg"" onClick=""Find('custcd','custcd!','LKH')"" >",!
  W "</div>",!
 W "  </td>",!
 Q
 ;
TDNAME ;
 W "  <td width=""12%"" >"_$$ZV_$$^%W1DICT("NAME")_"</td>",!
 W "  <td "_$$^%W1ALIGN_" colspan=""3"">"
  N LKHNAME S LKHNAME=$$LKH^W4L(LKH)
  I $L($G(W4HSB("LKHNAME"))) S LKHNAME=W4HSB("LKHNAME")
  I $$^W4LKHCSR,LKHNAME="",LKH=$$LKHDFLT^W4LKHCSR S LKHNAME="oncfn gewl"
  W "<input type=""text"" tabindex=""2"" id=""custnm"" "
   W $S($$W4LKH:"",1:" readonly=""readonly"" ")
   W " size=""40"" maxlength=""45"" value="""_$$H2U^%L1FRM(LKHNAME)_""">",!
 W "  </td>",!
 Q
 ;
TDTEL ;
 W " <td >"_$$^%W1DICT("TEL")_"</td>"
 W " <td >"
   D
   .N TELB S TELB=$$TELB^W4L(LKH)
   .I TELB="",$L(LKH)>6 S TELB=$TR(LKH,"! ","")
   .I $L($G(W4HSB("TEL"))) S TELB=W4HSB("TEL")
   .W "<input tabindex=""3"" id=""TELB"" type=""text"" "
   .  W $S($$W4LKH:"",1:" readonly=""readonly"" ")_" size=""11"" "
   .  W "value="""_TELB_""" >"
  W " </td>",!
  I $$^W4TABLET'=2 D
  .W " <td >"_$$^%W1DICT("PELE")_"</td>"
 Q
 ;
TDPELE ;
  I $$^W4TABLET=2 D
  .W " <td >"_$$^%W1DICT("PELE")_"</td>"
 W " <td colspan=""3"">"
  N PELE S PELE=$$PELE^W4L(LKH)
  I $L($G(W4HSB("PELE"))) S PELE=W4HSB("PELE")
  W "<input tabindex=""4"" id=""PELE"" type=""text"" "
   W $S($$W4LKH:"",1:" readonly=""readonly"" ")_" size=""11"" "
   W "value="""_PELE_""" >"
 W " </td>",!
 Q
 ;
TDFAX ;
 W " <td>"_$$^%W1DICT("FAX")_"</td>"
 W " <td>"
   W "<input tabindex=""5"" id=""FAX"" type=""text"" "
   W $S($$W4LKH:"",1:" readonly=""readonly"" ")_" size=""11"" "
   W "value="""_$$FAX^W4L(LKH)_""" >"
  W " </td>",!
 Q
 ;
TDEMAIL ;
 W " <td>"_$$^%W1DICT("EMAIL")_"</td>"
 W " <td colspan=""3"">"
  W "<input tabindex=""6"" id=""EMAIL"" type=""text"" size=""40"" value="""_$$EMAIL^W4L(LKH)_""""
  I $$W4LKH D
  .W " onKeyUp=""EnglishOnly(event,'EMAIL')"""
  I '$$W4LKH D
  .W "readonly=""readonly"" "
  W ">"
 W " </td>",!
 Q 
 ;
 ;
TRADDR ;
 I $$W4LKH D
 .D ^W4LKADR
 ;
 I '$$W4LKH D
 .W "<tr>",!
 .W " <td>"_$$^%W1DICT("ADDR")_"</td>",!
 .W "<td colspan=""4"">",!
 .  W " <input type=""text"" onKeyUp=""NoChangeCd()"" readonly=""readonly"" size=""45"" value="""_$$H2U^%L1FRM($$KTVMM^W4L(LKH))_"""</td>",!
 .W "</td>",!
 .W "</tr>",!
 Q
 ;
TDHOV ;
 W "    <td > "_$$^%W1DICT("HOVHBC")_" </td>",!
 W "    <td dir=""LTR"" "_$$^%W1ALIGN_" >",!
 W "     <input type=""text"" style=""text-align:right;font-weight:bold"" "
  W " id=""balance"" size=""10"" readonly=""readonly"" "
  W " value="""_$S($G(LKH):$J($$CBH^W4KLOST(LKH,+$H),2,2),1:"")_""" >",!
 W "    </td>",!
 Q
 ;
TDDATE ;
 W "    <td >"_$$ZV_$$^%W1DICT("TODATE")_" </td>",!
 W "    <td colspan=""5"" id=""todate"" dir=""LTR"" "_$$^%W1ALIGN_" style=""font-weight:bold"">"
 D
 .I $$HB!$$HZ D  Q
 ..S %W1DAT("NODAY")=""
 ..N TODATE S TODATE=$ZD($H,"DD.MM.YY")
 ..I $$GET^%W1PRM("DAT") S TODATE=$$GET^%W1PRM("DAT")
 ..I TODATE<3,$G(@$$^W4GL("W3PRM")@("ENDMONTHDATE")) S TODATE=$$^%L1DC($$LM^%L1DC($H-5),1)
 ..W "&nbsp;&nbsp;"
 ..D
 ...N DT,DT0,DTLAST,DTCUR,MIN,PLUS
 ...S DTCUR=$$^%L1DC(TODATE,3)
 ...S (MIN,PLUS)=60
 ...S DT0=DTCUR-MIN
 ...S DTLAST=DTCUR+PLUS
 ...N LASTDT S LASTDT=$$LASTDT
 ...I '$G(@$$^W4PRM@("NOCHKDAT")),'$D(W4SPK) D
 ....I '$$W4LKH,'$$HZ D ^W4IN S PLUS=P1DZ
 ....I DT0<LASTDT S MIN=LASTDT
 ....I DTLAST<DT0 S PLUS=DT0
 ...D SELDAT(TODATE,MIN,PLUS)
 .
 .I $$CB!$$SRV!$$TM!$$TMZ!$$HZMH!$$HMK!$$HMKI D
 ..D ^W4IN W $ZD($S($$W4LKH:$H,1:P1DZ),"DD.MM.YY")
 W " </td>",!
 Q
 ;
TDDOCNUM ;
 W "<td width=""16%"">"_$$^%W1DICT("DOCNUMBER")_"</td>"
  W "<td width=""34%"" >"
   W "<input type=""text"" size=""11"" maxlength=""8"" id=""docnumber"" "
   W " onClick=""this.select()"" >"
 W "</td>"
 Q
 ;
BUTTONS ;
 W "<tr>",!
 W " <td colspan=""6"" align=""center"">",!
 W "  <table "
 W ">",!
  S FS=11
  I $$^W4LKHCSR S FS=9
  W "<tr>",!
   W " <td>"
   I $$VIEWONLY!$$DENIED W "&nbsp;" G ETD
   I $$^W4ISCDLK($G(LKH)),$$CUSTCLOSED(LKH)!$$VIEW W "&nbsp;" G ETD
   ;
   S W4BUTTON("CLICK")=""
   I $$HB D
   .D ROUNDBUT^%W1JS("new",$$^%W1DICT("NEWINVOICE"),"NewInvoice()","color:green","wh,22,,,"_FS)
   ;
   I $$HMK!$$HMKI D
   .D ROUNDBUT^%W1JS("new",$$^%W1DICT("NEWINVOICERECEIPT"),"NewInvoice()","color:green","wh,22,,,"_FS)
   ;
   I $$CB D
   .D ROUNDBUT^%W1JS("new",$$^%W1DICT("NEWRECEIPT"),"NewReceipt()","color:green","wh,22,,,"_FS)
   ;
   I '$$CB,$$SRV D
   .D ROUNDBUT^%W1JS("new",$$^%W1DICT("NEWSERVICECARD"),"NewSrvCard()","color:green","wh,22,,,"_FS)
   ;
   I $$TM D
   .D ROUNDBUT^%W1JS("new",$$^%W1DICT("NEWDLVDOC"),"NewInvoice()","color:green","wh,22,,,"_FS)
   ;
   I $$TMZ D
   .D ROUNDBUT^%W1JS("new",$$^%W1DICT("NEWDLVBACKDOC"),"NewInvoice()","color:green","wh,22,,,"_FS)
   ;
   I $$HZMH D
   .D ROUNDBUT^%W1JS("new",$$^%W1DICT("NEWPRCOFR"),"NewInvoice()","color:green","wh,22,,,"_FS)
   ;
   I $$HZMHC D
   .D ROUNDBUT^%W1JS("new",$$^%W1DICT("NEWPRCOFR"),"NewPrcOfr()","color:green","wh,22,,,"_FS)
   ;
   I $$HZ D
   .D ROUNDBUT^%W1JS("new",$$^%W1DICT("NEWORDER"),"NewInvoice()","color:green","wh,22,,,"_FS)
ETD ;
   W " </td>",!
   ;
   I $G(%ARG("VIEW"))'=1 D
   .W " <td align=""center"">",!
   .      D ROUNDBUT^%W1JS("custrep",$$^%W1DICT("SHOWCUSTREPORT"),"ShowCustReport()","color:darkblue","wh,22")
   .W " </td>",!
   ;
   I '$$VIEW D
   .W " <td align=""center"">",!
   .      D ROUNDBUT^%W1JS("custcard",$$^%W1DICT("FULLCUSTCARD"),"ShowCustCard()","color:brown","wh,22")
   .W " </td>",!
   .;
   .I $$^W4TABLET=2 D
   .. W "</tr></table>",!
   .. W "<table cellpadding=""3"" border=""0"" dir="""_$$^%W1DIR_""" >"
   ..  W "<tr>" 
   .
   .W " <td align=""center"">",!
   .      D ROUNDBUT^%W1JS("custlist",$$^%W1DICT("ADVCUSTSEARCH"),"AdvCustSearch()","color:darkviolet","wh,22")
   .W " </td>",!
   .
   .W " <td align=""center"">",!
   .      D ROUNDBUT^%W1JS("clear",$$^%W1DICT("CLEAR"),"ClearHrf()","color:blue","wh,22")
   .W " </td>",!
   .;
   .I $$^W4LKHCSR!'$$^W4LKH D
   ..W " <td align=""center"">",!
   ..      D ROUNDBUT^%W1JS("clear",$$^%W1DICT("SERKUPREPORT"),"CSRFilm()","color:blue","wh,22")
   ..W " </td>",!
   ..I $$^W4LKHCSR D
   ...W " <td align=""center"">",!
   ...      D ROUNDBUT^%W1JS("opendraw",$$^%W1DICT("OPENDRAW"),"OpenDraw()","color:brown","wh,22")
   ...W " </td>",!
   .;
   .Q:$$DENIED
   .W "  <td align=""center"">",!
   . D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
   .W "  </td>",!
  W " </tr></table>",!
 W " </td>",!
 W "</tr>",!
 ;
 I '$$VIEW,$G(%ARG("DOC"))="HBW",$$GETP^%W1PRM("ELPOS") D
 .W "<tr><td colspan=""10"" style=""text-align:center;color:red;font-weight:bold"">"
 . W $$^%W1DICT("TO-ISSUE-CONC-INVOICE-GO")
 .W "</td></tr>",!
 Q
 ;
 ;
VIEW(STAM)
 I $G(%ARG("VIEW")) Q 1
 I $G(%ARG("SEND2MAIL")) Q 1
 Q 0
 ;
VIEWONLY(STAM)
 Q $$VIEWONLY^W3PRM
 ;
ARM(LK0) ;
 I LK0'["+",LK0'["^",LK0'["W" Q 1
 I LK0["W" Q 2
 Q 0
 ;
TD W "<td width=""32%"">"
 Q
 ;
FIRSTLINE ;
 W "<tr style=""color:red;font-weight:bold"">"
  W "<td colspan=""2"">"
  D
  .I $$^W4ISCDLK(LKH),$$CUSTCLOSED(LKH) D  Q
  ..W $$^%W1DICT("CUSTCLOSED")
  .W "&nbsp;"
  W "</td>",!
  W "<td colspan=""2"">"
  D
  .I $$^W4ISCDLK($G(LKH)),$L($$CMNT^W4L(LKH)) D  Q
  ..W $$H2U^%L1FRM($$CMNT^W4L(LKH))
  .W "&nbsp;"
  W "</td>",!
 W "</tr>",!
 Q
 ;
LINE ;
 W "<tr>"
  W "<td>"
  W "</td>",!
  W "<td>"
  W "</td>",!
 W "</tr>",!
 Q
 ;
TEST(LKH) ;
 N ID S ID=""
 I LKH[";" S ID=$P(LKH,";",2),LKH=$P(LKH,";")
 S ID=$$FUNC^%UCASE(ID)
 I $E(ID)="S" Q $$TEST^W4SPDOC(LKH)
 I $$ISCODE(LKH),$L(LKH)<4 Q "SHORT"
 I $$DC^W4L(LKH) Q 1
 I $$ISCODE(LKH),'$$DC^W4L(LKH) Q 0
 Q "FIND"
 ;
ISCODE(LKH) ;
 Q $$^W4ISCDLK(LKH)
 ;
CHKDAT(PRM) ;
 N LKH,DAT D ^W4IN
 D PUT^%W3DEB("W4LHB","PRM=PRM")
 ;
 S PRM=$$CLEAR^%L1FRM($$CNWEB^%L1FRM(PRM))
 S LKH=$P(PRM,";",1)
 S DATF=$P(PRM,";",2)
 S P1LHBS=$P(PRM,";",3)
 S P1LHBM=$P(PRM,";",4)
 ;
 S DF=$$^%L1DC(DATF,3)
 ;
 D IFNEWLKH(LKH) ; -- WRITE CUST DETAILS TO ^LKH ( LKH - ALL CUST DETAILS )
 ;
 S LKH=$$^W4CDLK($P(LKH,"~"))
 ;
 Q $$CHKDT(DF)
 ;
 ;
CHKDT(DF) ;
 D ^W4IN
 I '$$W4LKH,DF>P1DZ Q "INVOICEISSUENOTLATER;"_$ZD(P1DZ,"DD.MM.YY")
 I '$$W4LKH,DF=P1DZ,'$D(@$$^W4GL("Z")@(P1DZ)),'$G(P1LHBS),'$G(P1LHBM) Q "AFTERZONLY;"_DATF
 ;
 N H,D,LK0,LK
 N CODDOC S CODDOC=$$CODDOC
 D KLIN
 S H=$O(@KLIN@(CODDOC,999999),-1) I 'H Q 1
 ;
 D ^W4HSBGET(H,CODDOC) I '$D(W4HSB("DT")) Q 1
 ;
 S D=$G(W4HSB("DT"))
 ;;I $G(@$$^W4PRM@("BDDTH")),DF<D Q "LASTINVOICEWAS;"_H_";"_D
 I DF<D Q "LASTINVOICEWAS;"_H_";"_$ZD(D,"DD.MM.YY")
 ;
 Q 1
 ;
 ;
HB(STAM) ;
 I '$$CB,'$$SRV,'$$HMK,'$$TM,'$$TMZ,'$$HZMH,'$$HZ,'$$IPY Q 1
 Q 0
 ;
CB(STAM) ;
 I $G(%ARG("CB")) Q 1
 Q 0
 ;
SRV(STAM) ;
 I $G(%ARG("SRVC")) Q 1
 Q 0
 ;
HI(STAM) ;
 I $G(%ARG("VD"))'="" Q $G(%ARG("VD"))="HI"
 Q $$GETP^%W1PRM("VD")="HI"
 ;
HIDOC(CODDOC) ;
 Q $G(CODDOC)="HI"
 ;
HBHI(NOM) ;
 Q $G(W4HSB("HBHI"))
 ;
HMK(STAM)
 I $G(%ARG("VD"))="HMK" Q 1
 I $$GET^%W1PRM("VD")="HMK" Q 1
 I $G(%ARG("VD"))="HMKI" Q 2
 I $$GET^%W1PRM("VD")="HMKI" Q 2
 Q 0
 ;
HMKI(STAM)
 I $$HMK=2 Q 1
 Q 0
 ;
TM(STAM)
 I $G(%ARG("VD"))="TM" Q 1
 I $$GET^%W1PRM("VD")="TM" Q 1
 Q 0
 ;
TMZ(STAM)
 I $G(%ARG("VD"))="TMZ" Q 1
 I $$GET^%W1PRM("VD")="TMZ" Q 1
 Q 0
 ;
HZ(STAM)
 I $G(%ARG("VD"))="HZ" Q 1
 I $$GETP^%W1PRM("VD")="HZ" Q 1
 Q 0
 ;
HZMH(STAM)
 I $G(%ARG("VD"))="HZMH" Q 1
 I $$GETP^%W1PRM("VD")="HZMH" Q 1
 Q 0
 ;
HZMHC(STAM)
 I $G(%ARG("VD"))="HZMHC" Q 1
 I $$GETP^%W1PRM("VD")="HZMHC" Q 1
 Q 0
 ;
IPY(STAM)
 I $G(%ARG("VD"))="IPY" Q 1
 I $$GETP^%W1PRM("VD")="IPY" Q 1
 Q 0
 ;
 ;
INVOICESLIST(CODDOC,PRINT) ;
 D INVLISTKOT
 ;
 ;------------------------ BODY ----------------------------------
 N STOT,SHSB,SITRA,SSHUL,N,LK,LK0,A
 S (STOT,STOPAY,SHSB,SSHB,SSHUL,SITRA)=0
 N KLIN D KLIN
 N GLHB S GLHB=$$^W4GL("P1LHB")
 N ENDCYC S ENDCYC=0
 ;
 I $$^W4ISCDLK($G(LKH)),$$HB,'$$HI,'$$LKHMKDFLT,$$HBNOW^W4L(LKH),$G(@$$^W4PRM@("NOVWIMD")) D  Q
 .W "</table>",!
 .W "<script>",!
 . W "MsgA(""NOSHOWCUSTIMD"")",!
 .W "</script>",!
 ;
 I $$^W4ISCDLK($G(LKH)),'$$LKHMKDFLT D
 .I CODDOC="ALL" D SHOWALL(LKH) Q
 .S N="" F  S N=$O(@KLIN@(CODDOC,N),-1) Q:N=""  D LINEINVC(N,LKH,CODDOC,$G(PRINT)) Q:ENDCYC
 ;
 ;
 I '$$^W4ISCDLK($G(LKH))!$$LKHMKDFLT D
 .N II,MAX
 .D
 ..S MAX=$$SHOWLAST
 ..I '$G(%ARG("COLMAX")) S %ARG("COLMAX")=MAX
 ..;;I $G(PRINT)!($$SHOWKIND>1)!$G(%ARG("OPNINV")) S MAX=99999999
 ..I $G(PRINT)!($$SHOWKIND>1) S MAX=$$MAX9
 ..I $G(%ARG("OPNINV")),'$$CB D
 ...S MAX=$S($G(%ARG("COLMAX")):%ARG("COLMAX"),1:999999) ;
 ..I $G(%ARG("MEDAT"))!$G(%ARG("ADDAT"))!$G(%ARG("MESUM"))!$G(%ARG("ADUM"))!$L($G(%ARG("CONTENT")))!$G(%ARG("GROUP")) S MAX=$$MAX9 Q
 ..;;W "CODDOC="_CODDOC,!
 .
 .I CODDOC="ALL" D SHOWALL("",MAX) Q
 .N ENDCYC S ENDCYC=0
 .S N="" F II=1:1 S N=$O(@KLIN@(CODDOC,N),-1) Q:N=""  D LINEINVC(N,"",CODDOC,$G(PRINT)) Q:ENDCYC
 ;
INVCTB1 ;------------- TOTALS --------------------
 I $G(%ARG("OPNINV"))!$G(%ARG("NPDT"))!$$^W4ISCDLK($G(LKH))!(SHOWKIND=2) D
 .W "<tr style=""background-color:yellow;color:black;font-weight:bold"">",!
 .W "<td>&nbsp;</td>",!
 .W "<td>&nbsp;</td>",!
 .I '$G(PRINT) W "<td>&nbsp;</td>",!
 .W "<td>"_$$^%W1DICT("TOTAL")_"</td>",!
 .W "<td "_$$NUM^%W1ALIGN_" >"_SHSB_"</td>",!
 .W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN(STOT)_"</td>",!
 .I $$HMK!$$TM!$$TMZ W "</tr>",! Q
 .I '$$HI W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN(STOPAY)_"</td>",!
 .W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN(SSHUL)_"</td>",!
 .I '$G(PRINT) W "<td>&nbsp;</td>",!
 .W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN(STOT-SSHUL)_"</td>",!
 .
 .I $$TM!$$TMZ D
 ..W "<td>"
 .. W "&nbsp;"
 ..W "</td>"
 .
 .I $$HI D
 ..I '$G(PRINT) W "<td>&nbsp;</td>",!
 ..W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN(SSHB)_"</td>",!
 .I $$CORR^W4PRM D
 ..W "<td>"
 .. W "&nbsp;"
 ..W "</td>"
 .W "</tr>",!
 ;
INVCTBEND ;
 W "</table>",!
 W "<table id=""dlvfoot"" style=""visibility:hidden"">",!
 D LINE,LINE
 W "</table>",!
 Q
 ;
 ;
INVLISTKOT ;
 N INVLIST
 N KW S KW="INVOICESLIST"
 S INVLIST=$$^%W1DICT(KW)
 I $$HMK S KW="INVCRCPLIST"
 I $$TM S KW="DLVDOCLIST"
 I $$TMZ S KW="DLVBACKDOCLIST"
 I $G(TMHB) S KW="DLVDOCLISTWITHOUTINVOICE"
 I $G(TMHBZ) S KW="DLVBACKDOCLISTWITHOUTINVOICE"
 I $$HZ S KW="ORDLIST"
 I $$HBZ(CODDOC) S KW="DEBETINVOICESLIST"
 I $$HI S KW="DEALINVOICESLIST"
 S INVLIST=$$^%W1DICT(KW)
 ;
 S WD="30%"
 ;
 I $$^W4ISCDLK($G(LKH)) D
 .N LKHLKH1 S LKHLKH1=LKH_"<>"_$$LKH^W4L(LKH)
 .S INVLIST=$$^%W1DICT("CUSTOMERINVOICESLIST",LKHLKH1)
 .I $$HMK S INVLIST=$$^%W1DICT("CUSTINVCRCPLIST",LKHLKH1)
 .I $$TM S INVLIST=$$^%W1DICT("CUSTDLVDOCLIST",LKHLKH1)
 .I $$TMZ S INVLIST=$$^%W1DICT("CUSTDLVBACKDOCLIST",LKHLKH1)
 .I $G(TMHB) S INVLIST=$$^%W1DICT("CUSTDLVDOCLISTWITHOUTINVOICE",LKHLKH1)
 .I $G(TMHBZ) S INVLIST=$$^%W1DICT("CUSTDLVBACKDOCLISTWITHOUTINVOICE",LKHLKH1)
 .I $$HZ S INVLIST=$$^%W1DICT("CUSTORDLIST",LKHLKH1)
 .;I $$HZMH S INVLIST=$$^%W1DICT("CUSTPRCOFRLIST",LKHLKH1)
 .I $$HI S INVLIST=$$^%W1DICT("CUSTDEALINVOICESLIST",LKHLKH1)
 .S WD="16%"
 ;
 I $G(TMHB)!$G(TMHBZ) D  G INVCTB
 .W "<div id=""dlvdochd"" dir="""_$$^%W1DIR_""" style=""color:black;font-size:"_$$^W3FSZ(14)_""" >"
 .W INVLIST
 .W "</div>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width="""_$$WDTBL_"%"" dir="""_$$^%W1DIR_""" ",!
  I $G(PRINT) D PRINTSIZE
 W ">",!
 W "<tr>"
 W " <td width="""_WD_""">"
  I '$$CB D GROUPS
 W " </td>",!
 W "<td width=""2%"">&nbsp;</td>",!
 W " <td"
 W "  style=""color:black;font-size:"_$$^W3FSZ(14)
 W """>"_INVLIST_"</td>"
 W " <td width=""2%"">&nbsp;</td>",!
 ;
 D PRNEX
 ;
 W "</tr>",!
 W "</table>",!
 ;
 I '$$CB D RADIOSHOW
 ;
 S INVC=$G(%ARG("INVC"))
 S BORDER="border:solid gray 1px"
 ;
 I $$HMK!$$TM!$$TMZ G INVCTB
 ;
 D INVCHK ; ---- CHECK BOXES
 ;
INVCTB ;
 D INVCHD ; ---- KOTERET
 Q
 ;
 ;
INVCHK ;
 N PRINT S PRINT=$G(%ARG("PRINT"))
 W "<table dir="""_$$^%W1DIR_""" width="""_$$WDTBL_"%"" "
  I $G(PRINT) D PRINTSIZE
 W ">",!
   W "<tr align=""center"" >",!
   ;
   I $$HI G INVCHK1
   ;
   D
    .W " <td style=""border:solid gray 1px"" >",!
    . W " "_$$^%W1DICT("AUTOINVOICES")_" "
    . W "<input type=""checkbox"" id=""autoinvc"" "
    .  W $S($$INVCAU(INVC):" checked=""checked"" ",1:"")
    .  W " onClick=""ShowRed()"" "
    . W "/>"
    .W " </td>",!
    .W "<td>&nbsp;</td>",!
    ;
   W " <td style=""background-color:lightblue;"_BORDER_""" >",!
    W " "_$S($$W4LKH:$$^%W1DICT("SERVICEINVOICES"),1:$$^%W1DICT("ARMINVOICES"))_" "
    W "<input type=""checkbox"" id=""arminvc"" "
      W $S($$INVCARM(INVC):" checked=""checked"" ",1:"")
      W " onClick=""ShowRed()"" "
    W " />"
   W "</td>",!
   ;
   I $$W4LKH!$$NEWMLY^W3PRM D
   .W "<td>&nbsp;</td>",!
   .W " <td style=""background-color:lightyellow;"_BORDER_""" >",!
   . W " "_$$^%W1DICT("ITEMINVOICES")_" "
   . W "<input type=""checkbox"" id=""iteminvc"" "
   .  W $S($$INVCIT(INVC):" checked=""checked"" ",1:"")
   .  W " onClick=""ShowRed()"" "
   . W " />"
   .W " </td>",!
   ;
   W "<td>&nbsp;</td>",!
   W " <td style=""background-color:pink;"_BORDER_""" >",!
    W " "_$$^%W1DICT("DEBETINVOICES")_" "
    W "<input type=""checkbox"" id=""debetinvc"" "
      W $S($$INVCDEB(INVC):" checked=""checked"" ",1:"")
      W " onClick=""ShowRed()"" "
    W " />"
   W " </td>",!
   ;
   W "<td>&nbsp;</td>",!
   W " <td style=""background-color:lightgreen;"_BORDER_""" >",!
    W " "_$$^%W1DICT("DEALINVOICES")_" "
    W "<input type=""checkbox"" id=""dealinvc"" "
      W $S($$INVCHI(INVC):" checked=""checked"" ",1:"")
      W " onClick=""ShowRed()"" "
    W " />"
   W " </td>",!
   ;
INVCHK1 ;
   W "<td>&nbsp;</td>",!
   W "<td>"
   ;D
   .W $$^%W1DICT("SHOWOPENINVOICESONLY")
   .W "<input type=""checkbox"" id=""openinv"""
   .  W $S($G(%ARG("OPNINV")):" checked='checked'",1:"")
   .  W " onClick=""ClickOpenInvoices()"""
   .  W " onClick=""ShowRed()"" "
   .W " >",!
    W "&nbsp;"
   W "</td>",!
   ;
   I $$HI D
   .W "<td>"
   .W $$^%W1DICT("SHOWOPENDEALSONLY")
   .W "<input type=""checkbox"" id=""opendeal"""
   .  W $S($G(%ARG("OPNDEAL")):" checked='checked'",1:"")
   .  W " onClick=""ClickOpenDeals()"""
   .  W " onClick=""ShowRed()"" "
   .W " >",!
   .W "</td>",!
   ;
   W "<td>&nbsp;</td>"
   D SHOWBUT("ShowInvc")
   W " </td>",!
   D TDMAIL
  W "</tr>",!
  ;
 W "</table>",!
 Q
 ;
 ;
MAX9() ;
 Q 9999999
 ;
SHOWBUT(ID) ;
 W " <td>",!
  I '$G(PRINT) D
  .;;D ROUNDBUT^%W1JS(ID,$$^%W1DICT("SHOW"),"ShowInvoices()","color:green","wh,22")
  .D ^W4BUTTON(ID,$$^%W1DICT("SHOW"),"ShowInvoices()","color:green")
  W " </td>",!
 Q
 ;
INVCHD ;
 N WDT,ID S WDT=98
 I $$HMK!$$TM!$$TMZ S WDT=70
 S ID="listinvoices"
 I $G(TMHB)!$G(TMHBZ) S ID="listdlvdoc"
 W "<table id="""_ID_""" border=""1""  width="""_WDT_"%"" cellspacing=""0"" dir="""_$$^%W1DIR_""" "
  I $G(PRINT) D PRINTSIZE
 W ">",!
 W "  <tr>",!
 W "   <th>",!
 S KW=$S($$HMK:"INVCRCP",$$TM:"DELIVERYDOC",$$TMZ:"DLVBACKDOC",1:"INVOICE")
 W "    "_$$^%W1DICT(KW)
 W "   </th>",!
  D WEX(KW,"DICT")
 W "   <th>",!
 S KW="TODATE"
 W "    "_$$^%W1DICT(KW)
 W "   </th>",!
  D WEX(KW,"DICT")
 I '$G(PRINT) D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("ISSUETIME")
 .W "   </th>",!
 W "   <th>",!
 S KW="CUSTOMNUMBER"
 W "    "_$$^%W1DICT(KW)
  D WEX(KW,"DICT")
 W "   </th>",!
 W "   <th>",!
 S KW="CUSTOMNAME"
 W "    "_$$^%W1DICT(KW)
 W "   </th>",!
  D WEX(KW,"DICT")
 W "   <th>",!
 S KW="SUM"
 W "    "_$$^%W1DICT(KW)
 W "   </th>",!
  D WEX(KW,"DICT")
 ;
 I $$TM!$$TMZ D
 .W "   <th>",!
 .S KW="COMMENT"
 .W "    "_$$^%W1DICT(KW)
 .W "   </th>",!
 .D WEX(KW,"DICT")
 ;
 I '$$HMK,'$$TM,'$$TMZ D
 .I '$$HI D
 ..W "   <th>",!
 ..S KW="TOPAY"
 ..W "    "_$$^%W1DICT(KW)
 ..W "   </th>",!
 .. D WEX(KW,"DICT")
 .W "   <th>",!
 .S KW="PAID"
 .W "    "_$$^%W1DICT(KW)
 .W "   </th>",!
 . D WEX(KW,"DICT")
 .I '$G(PRINT) D
 ..W "   <th>",!
 ..W "    "_$$^%W1DICT("RECEIPT")
 ..W "   </th>",!
 .W "   <th>",!
 .S KW="BALANCE"
 .W "    "_$$^%W1DICT(KW)
 . D WEX(KW,"DICT")
 .W "   </th>",!
 .I $$HI D
 ..I '$G(PRINT) D
 ...W "   <th>",!
 ...W "    "_$$^%W1DICT("INVOICETX")
 ...W "   </th>",!
 ..W "   <th>",!
 ..S KW="INVOICEBALANCE"
 ..W "    "_$$^%W1DICT(KW)
 ..W "   </th>",!
 .. D WEX(KW,"DICT")
 ..
 .I $$CORR^W4PRM D
 ..W "<th>"
 .. W $$^%W1DICT("CORRESPONDENCE")
 ..W "</th>"
 W "  </tr>",!
 D WEXR
 Q
 ;
 ;
PRNEX ;
 W " <td>"
 N PRINT S PRINT=$G(%ARG("PRINT"))
 I '$G(PRINT) D
 .D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"PrintInvoices()","color:blue","wh,22")
 W " </td>",!
 W "<td width=""2%"">&nbsp;</td>"
 I '$G(PRINT) W "<td id=""excel"">&nbsp;</td>"
 Q
 ;
SHOWLAST(STAM) ;
 N LAST
 I $G(%ARG("MEDAT"))!$G(%ARG("ADDAT")) Q 999999
 I $G(%ARG("COLMAX")) Q %ARG("COLMAX")
 Q $$SHOWLAST1
 ;
SHOWLAST1()
 S LAST=$G(@$$^W4PRM@("SHOWLAST"))
 I LAST<10 S LAST=100
 Q LAST
 ;
 ;
CHECKED(SK,I) ;
 I SK=I Q " checked=""checked"" "
 Q ""
 ;
RADIOSHOW ;
 S PRINT=$G(%ARG("PRINT"))
 I '$G(WDTB) S WDTB=$S($$1024^W4WDSCR:100,1:90)
 W "<table dir="""_$$^%W1DIR_""" border=""0"" width="""_$G(WDTB)_"%"" ",!
  I $G(PRINT) D PRINTSIZE
 W ">",!
  W "<tr>",!
   W "<td>",!
    I '$$^W4ISCDLK($G(LKH))!$$LKHMKDFLT W $$^%W1DICT("BYLASTMOVEMENTS")_"&nbsp;"
    I $$^W4ISCDLK($G(LKH)),'$$LKHMKDFLT W $$^%W1DICT("SHOWALLMOVEMENTS")_"&nbsp;"
    W "<input type=""radio"" name=""showkind"" "_$$CHECKED(SHOWKIND,1)_" "_ONCLICKSHOW_" />"
   W "</td>",!
   W "<td>",!
    W $$^%W1DICT("BYDATERANGE")_"&nbsp;"
    W "<input type=""radio"" name=""showkind"" "_$$CHECKED(SHOWKIND,2)_" "_ONCLICKSHOW_"/>"
   W "</td>",!
   W "<td>",!
    W $$^%W1DICT("BYDOCNUMBER")_"&nbsp;"
    W "<input type=""radio"" name=""showkind"" "_$$CHECKED(SHOWKIND,3)_" "_ONCLICKSHOW_"/>"
   W "</td>",!
   ;
   S CODD=$$CODDOC
   I CODD="H"!(CODD="TZ")!(CODD="CB")!(CODD="HMK")!(CODD="HI")!(CODD="IPY") D
   .W "<td>",!
   . W $$^%W1DICT("BYCONTENT")_"&nbsp;"
   . W "<input type=""radio"" name=""showkind"" "_$$CHECKED(SHOWKIND,4)_" "_ONCLICKSHOW_"/>"
   .W "</td>",!
   .
   .W "<td>",!
   . W $$^%W1DICT("BYSUM")_"&nbsp;"
   . W "<input type=""radio"" name=""showkind"" "_$$CHECKED(SHOWKIND,5)_" "_ONCLICKSHOW_"/>"
   .W "</td>",!
   ;
   W "<td id=""tdprm"" >",!
    W "<table id=""tblprm"" border=""0"" width=""100%"">",!
     W "<tr id=""tblprmtr""><td>",!
      W $$SHOWPRM(SHOWKIND_";"_$$SHOWLAST_";"_$G(%ARG("CODE"))_";"_$G(%ARG("MEDAT"))_";"_$G(%ARG("ADDAT"))_";"_$G(%ARG("NOMDOC"))_";"_$G(%ARG("OPNINV"))_";"_$$CONT_";"_$G(%ARG("MESUM"))_";"_$G(%ARG("ADSUM")))
     W "</td></tr>",!
    W "</table>",!
   W "</td>",!
   I '$$HB,'$G(PRINT) D
   .D SHOWBUT("Show")
   .D TDMAIL
  W "</tr>",!
  ;
  W "<tr >"
  I $$PRKUP?1N D
  . W "<td style=""font-weight:bold"">"
  .   I '$$PRKUP W $$^%W1DICT("MLYITEMSDOCS")
  .   I $$PRKUP W $$^%W1DICT("CSRITEMSDOCS")
  .   W "&nbsp;"
  .   W "<input type=""radio"" id=""typedocs"" name=""showdocs"" "
  .    I '$$ALLDOCS W " checked=""checked"" "
  .    W " onClick=""ShowInvoices()"" "
  .   W " />"
  .   W "</td>"
  . W "<td style=""font-weight:bold"">"
  .   W $$^%W1DICT("ALLDOCS")
  .   W "&nbsp;"
  .   W "<input type=""radio"" id=""alldocs"" name=""showdocs"" "
  .    I $$ALLDOCS W " checked=""checked"" "
  .    W " onClick=""ShowInvoices()"" "
  .   W " />"
  . W "</td>"
  I $E(CODD)="H" D VWOPNINV
  W "</tr>",!
 ;
 W "</table>",!
 Q
 ;
 ;
VWOPNINV ;
 ;;W "<table>",!
 ;; W "<tr>"
   W "<td>"
    W $$^%W1DICT("SHOWOPENINVOICESONLY")
    W "<input type=""checkbox"" id=""openinv"""
     W $S($G(%ARG("OPNINV")):" checked='checked'",1:"")
     W " onClick=""ClickOpenInvoices()"""
     W " onClick=""ShowRed()"" "
    W " >",!
   W "</td>",!
   W "<td>"
    W $$^%W1DICT("SHOWINVOICESNOTPAIDEDINTIME")
    W "<input type=""checkbox"" id=""npdt"""
     W $S($G(%ARG("NPDT")):" checked='checked'",1:"")
     W " onClick=""ClickNpdtInvoices()"""
     W " onClick=""ShowRed()"" "
    W " >",!
   W "</td>",!
 ;; W "</tr>",!
 ;;W "</table>",!
 Q
 ;
 ;
SHOWPRM(PRM)
 N SHOWKIND,MEDAT,ADDAT,NOMDOC,LKH,CONTENT,MESUM,ADSUM
 S SHOWKIND=$P(PRM,";")
 S COLMAX=$P(PRM,";",2)
 S LKH=$P(PRM,";",3)
 S MEDAT=$P(PRM,";",4)
 S ADDAT=$P(PRM,";",5)
 S NOMDOC=$P(PRM,";",6)
 S OPNINV=$P(PRM,";",7)
 S CONTENT=$P(PRM,";",8)
 S MESUM=$P(PRM,";",9)
 S ADSUM=$P(PRM,";",10)
 N A,W4LHB S W4LHB=""
 I SHOWKIND=1 S A=$$LASTPRM(COLMAX) G SHOWPRME
 I SHOWKIND=2 S A=$$MEADDAT(MEDAT,ADDAT,SHOWKIND) G SHOWPRME
 I SHOWKIND=3 S A=$$NOMDOCPRM(NOMDOC,SHOWKIND) G SHOWPRME
 I SHOWKIND=4 S A=$$BYCONTENT G SHOWPRME
 I SHOWKIND=5 S A=$$BYSUM(MESUM,ADSUM,SHOWKIND) G SHOWPRME
 Q "&nbsp;"
 ;
SHOWPRME Q "<table dir="""_$$^%W1DIR_""" width=""100%""><tr>"_A_"</tr></table>"
 ;
 ;
LASTPRM(MAX)
 I $$^W4ISCDLK($G(LKH)) Q "<td>&nbsp;</td>"
 I '$$^W4ISCDLK($G(LKH)),$G(SPK) Q "<td>&nbsp;</td>"
 N ST S ST="<td id=""tdcolmax"" >"
 S ST=ST_$$^%W1DICT("SHOW")_"&nbsp;"
 S ST=ST_"<input type=""text"" id=""colmax"" size=""3"" maxlength=""4"" value="""_MAX_""" onClick=""ShowRed();this.select()"" />"
 S ST=ST_"&nbsp;"_$$^%W1DICT("LASTMOVEMENTS")
 S ST=ST_"</td>"
 Q ST
 ;
LASTPRMCB(MAX)
 N ST S ST="<td>"
 S ST=ST_$$^%W1DICT("SHOW")_"&nbsp;"
 S ST=ST_"<input type=""text"" id=""colmaxcb"" size=""3"" maxlength=""4"" value="""_MAX_""" />"
 S ST=ST_"&nbsp;"_$$^%W1DICT("LASTMOVEMENTS")
 S ST=ST_"</td>"
 Q ST
 ;
MEADDAT(MEDAT,ADDAT,SHOWKIND) ;
 S SHOWKIND=$G(SHOWKIND)
 N DD1,MM1,YY1,DD2,MM2,YY2
 I $G(MEDAT)="" S MEDAT=$ZD($H,"DD.MM.YY")
 I $G(ADDAT)="" S ADDAT=$ZD($H,"DD.MM.YY")
 S DD1=MEDAT,DD2=ADDAT
 S (MM1,MM2,YY1,YY2)=""
 ;
 D 
 .S %ARG("OLDDAT")=1
 .S DD1=$E($TR(MEDAT,"./",""),1,2)
 .S MM1=$E($TR(MEDAT,"./",""),3,4)
 .S YY1=$E($TR(MEDAT,"./",""),5,6)
 .S DD2=$E($TR(ADDAT,"./",""),1,2)
 .S MM2=$E($TR(ADDAT,"./",""),3,4)
 .S YY2=$E($TR(ADDAT,"./",""),5,6)
 ;
 N ST
 S ST=""
   I $G(SHOWKIND) S ST=ST_"<td width=""2%"">&nbsp;</td>"
   S ST=ST_"<td id=""ASKMEDAT"" "_$$HIDDEN(SHOWKIND,2)_" >"_$$^%W1DICT("MEDAT")
   ;;S %W1DAT("NODAY")=""
   I $$1024^W4WDSCR&$D(W4LHB) D
   .S %W1DAT("NOEQ")=""
   .S ST=ST_"<BR><BR><BR>"_$$^%W1DICT("ADDAT")
   ;
   S ST=ST_"</td>"
   N DOPVSB S DOPVSB="text-align:right"
   S ST=ST_"<td id=""VMEDAT"" "_$$HIDDEN(SHOWKIND,2)_">"
   ;
   I '$G(PRINT) D
   .S ST=ST_$$STDT^%W1DAT("MEDAT","",DD1,MM1,YY1)
   ;
   I $G(PRINT) D
   .S ST=ST_MEDAT
   ;
  I $$1024^W4WDSCR&$D(W4LHB) D  Q ST
   .S ST=ST_"<BR>"
   .S ST=ST_$$STDT^%W1DAT("ADDAT","",DD2,MM2,YY2)
   .S ST=ST_"</td>"
   ;
   S ST=ST_"</td>"
   S ST=ST_"<td width=""2%"">&nbsp;</td>"
   K DOPVSB
   S ST=ST_"<td id=""ASKADDAT"" "_$$HIDDEN(SHOWKIND,2)_" >"_$$^%W1DICT("ADDAT")_"</td>"
   S DOPVSB="text-align:right"
   S ST=ST_"<td id=""VADDAT"" "_$$^%W1ALIGN_$$HIDDEN(SHOWKIND,2)_">"
   I '$G(PRINT) D
   .S ST=ST_$$STDT^%W1DAT("ADDAT","",DD2,MM2,YY2)
   I $G(PRINT) D
   .S ST=ST_ADDAT
   S ST=ST_"</td>"
 Q ST
 ;
NOMDOCPRM(NOMDOC,SHOWKIND) ;
 N ST
  S ST="<td id=""asknomdoc"" "_$$HIDDEN(SHOWKIND,3)_" >"_$$^%W1DICT("DOCNUMBER")_"</td>"
  S ST=ST_"<td id=""vnomdoc"" "_$$HIDDEN(SHOWKIND,3)_">"
  S ST=ST_"<input type=""text"" id=""nomdoc"" size=""6"" maxlength=""7"" value="""_NOMDOC_""" onClick=""this.select()"" />"
  S ST=ST_"</td>"
 Q ST
 ;
BYCONTENT(STAM) ;
 N ST
  S ST="<td id=""askcont"" "_$$HIDDEN(SHOWKIND,4)_" >"_$$^%W1DICT("CONTENT")_"</td>"
  S ST=ST_"<td id=""tdcont"" "_$$HIDDEN(SHOWKIND,4)_">"
  S ST=ST_"<input type=""text"" id=""content"" size=""20"" maxlength=""20"" value="""_$$H2U^%L1FRM($$CONT)_"""/>"
  S ST=ST_"</td>"
 Q ST
 ;
BYSUM(MESUM,ADSUM,SHOWKIND) ;
 S SHOWKIND=$G(SHOWKIND)
 N ST
 S ST=""
   I $G(SHOWKIND) S ST=ST_"<td width=""2%"">&nbsp;</td>"
   S ST=ST_"<td id=""ASKMESUM"" "_$$HIDDEN(SHOWKIND,5)_" >"_$$^%W1DICT("FROMSUM")_"</td>"
   S ST=ST_"<td dir=""LTR"" "_$$^%W1ALIGN_" "_$$HIDDEN(SHOWKIND,5)_">"
   I '$G(PRINT) D
   .S ST=ST_"<input type=""text"" id=""MESUM"" size=""6"" maxlength=""8"" value="""_MESUM_""" onClick=""this.select()"" />"
   I $G(PRINT) D
   .S ST=ST_MESUM
   S ST=ST_"</td>"
   S ST=ST_"<td width=""2%"">&nbsp;</td>"
   S ST=ST_"<td id=""ASKADSUM"" "_$$HIDDEN(SHOWKIND,5)_" >"_$$^%W1DICT("UNTILSUM")_"</td>"
   S ST=ST_"<td dir=""LTR"" "_$$^%W1ALIGN_$$HIDDEN(SHOWKIND,5)_">"
   ;
   I '$G(PRINT) D
   .S ST=ST_"<input type=""text"" id=""ADSUM"" size=""6"" maxlength=""8"" value="""_ADSUM_""" onClick=""this.select()"" />"
   I $G(PRINT) D
   .S ST=ST_ADSUM
   ; 
   S ST=ST_"</td>"
 Q ST
 ;
 ;
SHOWKIND(STAM) ;
 Q $G(%ARG("SHOWKIND"))
 ;
HIDDEN(SK,I) ;
 I $G(SK)="" Q ""
 N VSB S VSB=" style=""visibility:visible"
 I $L($G(DOPVSB)) S VSB=VSB_";"_DOPVSB
 S VSB=VSB_""" "
 I $G(SK)=$G(I) Q VSB
 Q " style=""visibility:hidden"" "
 ;
LKN(CODDOC,N) ;
 N LK S N=$$SPA^%L1FRM(N)
 I $E(N)="[" S N=$TR(N,"[] ","") ; -- H-I
 S LK0=$G(@KLIN@(CODDOC,+N))
 I LK0'="IN" S LK=$$LK(LK0)
 Q LK
 ;
LK(LK0)
 N LK
 S LK=LK0
 I LK0["+" S LK=$P(LK0,"+")
 I LK0["^" S LK=$P(LK0,"^")
 I LK0["W" S LK=$P(LK0,"W")
 Q LK
 ;
 ;
LINEINVC(N,LKH,CODDOC,PRINT) ;
 ;
 I $$DENIED Q
 ;
 D PUT^%W3DEB("W4LHB-LINEINVC","N=N&LKH=LKH&CODDOC=CODDOC&PRINT=PRINT")
 S INVC=$G(%ARG("INVC"))
 N LK0
 S LK=$$LKN(CODDOC,N)
 Q:LK0="IN"
 ;
 I LKH,$TR(LK,"-","")'=$TR(LKH,"-","") Q
 ;
 I '$$LKH,$G(%ARG("GROUP")),$$SUGL^W4L(LK)'=%ARG("GROUP") Q
 ;
 D ^W4HSBGET(+N,CODDOC) Q:$D(W4HSB)<10
 ;
 N NDOC S NDOC=$P(LK0,"W",2)
 I $G(TMHB),'NDOC Q
 I $G(TMHB),$D(@$$^W4GL("W4DOC")@(NDOC,"TM","HB")) Q
 I $G(TMHB),$$DEL^W4DOCVW("TM",NDOC) Q
 I $G(TMHB) G LI2
 ;
T I $G(TMHBZ),'NDOC Q
 I $G(TMHBZ),$D(@$$^W4GL("W4DOC")@(NDOC,"TMZ","HB")) Q
 I $G(TMHBZ),$$DEL^W4DOCVW("TMZ",NDOC) Q
 I $G(TMHBZ) G LI2
 I '$$CB,$$SHOWKIND=3,+$G(%ARG("NOMDOC"))=+N,$G(%ARG("OPNINV")),$G(W4HSB("TOT"))-$G(W4HSB("PAID")) G LI1
 I '$$CB,$$SHOWKIND=3,+$G(%ARG("NOMDOC"))=+N,'$G(%ARG("OPNINV")),'($G(W4HSB("TOT"))-$G(W4HSB("PAID"))) G LI1
 ;
 I '$$CB,$$SHOWKIND=2,$G(W4HSB("DT"))<$$^%L1DC($G(%ARG("MEDAT")),3)!($G(W4HSB("DT"))>$$^%L1DC($G(%ARG("ADDAT")),3)) Q
 I '$$CB,$$SHOWKIND=3,+$G(%ARG("NOMDOC"))'=+N Q
 I '$$CB,$$SHOWKIND=4,$$CONT'="",'$$FINDCONT(CODDOC,N,$$CONT) Q
 I '$$CB,$$SHOWKIND=5,$G(%ARG("MESUM"))!$G(%ARG("ADSUM")),$G(W4HSB("TOT"))<($G(%ARG("MESUM"))-.1)!($G(W4HSB("TOT"))>($G(%ARG("ADSUM"))+.1)) Q
 ;
 I $$TM!$$TMZ G LI1
 ;
 I $$HBZ(CODDOC),$$INVCDEB(INVC) G LI1
 I $$HBZ(CODDOC),'$$INVCDEB(INVC) Q
 ;
 I $$ARM(LK0)=1,'$$INVCARM(INVC),'$$HIDOC(CODDOC) Q
 I $$ARM(LK0)=2,'$$INVCARM(INVC) Q
 ;
 I INVC=2,CODDOC'="H" Q
 I INVC=16,'$$HIDOC(CODDOC) Q
 I $$HIDOC(CODDOC),'$$INVCHI(INVC) Q
 I $$HIDOC(CODDOC),$$INVCHI(INVC) G LI1
 ;
 I $$HMK G LI1
 S ^D=10
 I '$$ARM(LK0),'$$INVCAU(INVC) Q
 ;
LI1 N ITRA,ITRAHB S ITRA=""
 S ^D=11
 S ITRA=$G(W4HSB("TOT"))-$G(W4HSB("PAID"))
 S ITRAHB=$G(W4HSB("TOT"))-$G(W4HSB("HBHITOT"))
 ;
 I $G(%ARG("OPNINV")),+$J(ITRA,0,0)=0,'$$HMK,'$$TM,'$$TMZ Q
 I $G(%ARG("OPNINV")),$$^W4CLOSED(CODDOC,+N) Q
 I $G(%ARG("NPDT")),$$^W4CLOSED(CODDOC,+N) Q
 I $G(%ARG("OPNDEAL")),+ITRAHB=0,'$$HMK,'$$TM,'$$TMZ Q
 ;
LI2 ;
 I '$$ALLDOCS,$$PRKUP?1N,$G(W4HSB("PRKUP"))?1N,$$PRKUP'=$G(W4HSB("PRKUP")) Q
 ;
 I $G(MAX),$G(SHSB)+1>MAX S ENDCYC=1 Q
 S II=$G(II)+1
 S SHSB=$G(SHSB)+1
 ;
 W "<tr "
 W " style="""
 D
 .I $$HBZ(CODDOC)!$$DEL^W4DOCVW(CODDOC,NDOC) W "background-color:pink" S STYLE=1 Q
 .I $$HIDOC(CODDOC) W "background-color:lightgreen" Q
 .I $$ARM(LK0)=1 W "background-color:lightblue" Q
 .I $$ARM(LK0)=2 W "background-color:lightyellow" Q
 ;
 I $$ALLDOCS,$$PRKUP?1N,$G(W4HSB("PRKUP"))?1N,$$PRKUP'=W4HSB("PRKUP") D
 .W ";color:grey"
 ;
 W """ "
 W ">"
 ;
 W " <td dir=""LTR"" "
 N LHBCUR
 S LHBCUR=$$GET^%W1PRM("LHBCUR")
 S LHBCUR=+LHBCUR_";"_$P(LHBCUR,";",2)
 I (+N_";"_LK)=LHBCUR W " id=""curtd"" "
 W "style="""
 I (+N_";"_LK)=LHBCUR W "border:solid 2px brown;"
 I N["[-]" W "color:darkred;"
 W "text-align:center;cursor:pointer"
 W """ "
 ;
 D ONCLICKHB(CODDOC,N)
 W ">&nbsp;&nbsp;&nbsp;"_N_"</td>"
 D WEX(N)
 ;
 W "<td " D ONCLICKHB(CODDOC,N) W " style=""cursor:pointer"">"
  S KW=$G(W4HSB("TODATE"))
  W "&nbsp;&nbsp;"_KW
  D WEX(KW,"D")
 W "</td>",!
 ;
 I '$G(PRINT) D
 .W "<td " D ONCLICKHB(CODDOC,N) W " style=""cursor:pointer"" >"
 . W "&nbsp;&nbsp;"_W4HSB("ISSUETIME")
 .W "</td>",!
 ;
 W "<td " D ONCLICKHB(CODDOC,N) W " style=""cursor:pointer"">"
  W "&nbsp;"_LK
 W "</td>",!
 D WEX(LK)
 ;
 W "<td " D ONCLICKHB(CODDOC,N) W " style=""cursor:pointer"">"
  W "&nbsp;"_$$H2U^%L1FRM(W4HSB("LKHNAME"))
  D WEX(W4HSB("LKHNAME"),"H")
 W "</td>",!
 ;
 S W4HSB("TOT")=$J($G(W4HSB("TOT")),1,1)
 S W4HSB("PAID")=$J($G(W4HSB("PAID")),1,1)
 S ITRA=$J($G(ITRA),1,1)
 S ITRAHB=$J($G(ITRAHB),1,1)
 ;
 I CODDOC="TZ",'$G(PRALL) D
 .S W4HSB("TOT")=-W4HSB("TOT"),ITRA=-ITRA
 .S W4HSB("PAID")=-W4HSB("PAID")
 ;
 N COLOR I CODDOC="TZ" S COLOR="style=""color:darkred"" "
 W "<td dir=""LTR"" "_$$^%W1ALIGN_" " D ONCLICKHB(CODDOC,N) W "style=""cursor:pointer"" "
 W ">"
  W "&nbsp;"_$$RKVN(W4HSB("TOT"))
  D WEX(W4HSB("TOT"),"N")
 W "</td>",!
 ;
 S STOT=$G(STOT)+W4HSB("TOT")
 ;
 I $$TM!$$TMZ D  G ELINE
 . W "<td " D ONCLICKHB(CODDOC,N) W " style=""cursor:pointer"">"
 . W "&nbsp;"_$$H2U^%L1FRM($G(W4HSB("COMMENT")))
 . D WEX($G(W4HSB("COMMENT")),"H")
 ;
 I $$HMK!$$TM!$$TMZ G ELINE
 ;
 I '$$HI D
 .N TOPAY S TOPAY=$G(W4HSB("TOT"))
 .S STOPAY=$G(STOPAY)+TOPAY
 .W "<td dir=""LTR"" "_$$^%W1ALIGN
 .  I $$HBHI(N),'$$HIDOC(CODDOC) D
 .   .W " style=""cursor:pointer;background-color:lightgreen"" "
 .   .S TOPAY="[ "_$$HBHI(N)_" ]"
 .   .D SHOWHI($$HBHI(N)_"<"_N,LK)
 .  W ">&nbsp;"_$$RKVN(TOPAY)
 .  D WEX(TOPAY)
 .W "</td>",!
 ;
 S SSHUL=SSHUL+W4HSB("PAID")
 ;
 W "<td dir=""LTR"" "_$$^%W1ALIGN_" " D ONCLICKCB(N) W " style=""cursor:pointer"""
   W ">&nbsp;"_$$RKVN(W4HSB("PAID"))
   D WEX(W4HSB("PAID"),"N")
 W "</td>",!
 ;
 I '$G(PRINT) D
 .W "<td "_$$^%W1ALIGN_" >"
 .D SHOWCB
 .W "</td>",!
 ;
 W "<td dir=""LTR"" "_$$^%W1ALIGN
 W " >"
  W "&nbsp;"_$S(ITRA'="":$$RKVN(ITRA),1:"")
  D WEX(ITRA,"N")
 W "</td>",!
 ;
 S SITRA=SITRA+ITRA
 ;
 I $$HI D
 .I '$G(PRINT) D
 ..W "<td "_$$^%W1ALIGN_" >"
 .. D SHOWHBTAX
 ..W "</td>",!
 .;
 .W "<td dir=""LTR"" "_$$^%W1ALIGN
 .N ITRAHB S ITRAHB=$G(W4HSB("TOT"))-$G(W4HSB("HBHITOT"))
 .S SSHB=SSHB+ITRAHB
 .W " >"
 . W "&nbsp;"_$S(ITRAHB'="":$$RKVN(ITRAHB),1:"")
 .W "</td>",!
 ;
 I $$CORR^W4PRM D
 .W "<td align=""center"" >"
  .N CLRBUT S CLRBUT="green"
  .I $$ISCORHB(N) S CLRBUT="red"
  .D ^W4BUTTON("corr"_N,$$^%W1DICT("CORRESPONDENCE"),"ShowCorr('"_N_"')","color:"_CLRBUT)
 .W "</td>"
 ;
ELINE W "</tr>",!
 D WEXR
 Q
 ;
 ;
ISCORHB(N) ;
 N LK0,LK
 S LK=$$LKN("H",N)
 Q:LK0="IN" 0  Q:'LK 0
 I $D(@$$^W4GL("W4CORHB")@(LK,N))>9 Q 1
 Q 0
 ;
 ;
RECEIPTLIST ;
 I $$DENIED Q
 ;
 N STOT,SCB S (STOT,SCB)=0
 W "<table dir="""_$$^%W1DIR_""" width="""_$$WDTBL_"%"" ",!
  I $G(PRINT) D PRINTSIZE
 W ">",!
 W " <tr>"
  W "<td width=""20%"" "_$$^%W1ALIGN_" >" D GROUPS W "</td>"
  W "<td style=""font-size:"_$$^W3FSZ(14)_";text-align:center"">"_$$^%W1DICT("RECEIPTESLIST")_"</td>"
  W "<td width=""20%"">&nbsp;</td>"
 W " </tr>",!
 W "</table>",!
 ;;W "<span style=""color:black;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("RECEIPTESLIST")_"</span>"
 D RADIOSHOW
 ;
 W "<table id=""listreceiptes"" border=""1""  width=""70%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "  <tr>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("RECEIPT")
  D WEX("RECEIPT","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TODATE")
  D WEX("TODATE","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("ISSUETIME")
  D WEX("ISSUETIME","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNUMBER")
  D WEX("CUSTOMNUMBER","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNAME")
  D WEX("CUSTOMNAME","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUM")
  D WEX("SUM","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("PAYMENTKIND")
  D WEX("PAYMENTKIND","DICT")
 W "   </th>",!
 W "  </tr>",!
 D WEXR
 ;
 N KLIN S KLIN=$$^W4GL("KLIN")
 N GLHB S GLHB=$$^W4GL("P1LHB")
 ;
 N N,LK,LK0,A,ENDCYC S ENDCYC=0
 I $$^W4ISCDLK($G(LKH)) D
 .S N="",MAX=999999 ;
 .F  S N=$O(@KLIN@("CB",N),-1) Q:N=""  D LINECB(N,LKH)
 I '$$^W4ISCDLK($G(LKH)) D
 .N MAX S MAX=$$SHOWLAST
 .S N="" F II=1:1 S N=$O(@KLIN@("CB",N),-1) Q:N=""  D LINECB(N,"") Q:ENDCYC
 ;
 I $$^W4ISCDLK($G(LKH))!(SHOWKIND=2) D
 .W "<tr style=""background-color:yellow;color:black;font-weight:bold"">",!
 .W "<td>&nbsp;</td>",!
 .D WEX("")
 .W "<td>&nbsp;</td>",!
 .D WEX("")
 .W "<td>&nbsp;</td>",!
 .D WEX("")
 .W "<td>"_$$^%W1DICT("TOTAL")_"</td>",!
 .D WEX("TOTAL","DICT")
 .W "<td "_$$NUM^%W1ALIGN_" ><b>"_SCB_"</b></td>",!
 . D WEX(SCB,"N")
 .W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN(STOT)_"</td>",!
 . D WEX(STOT,"N")
 .W "<td "_$$NUM^%W1ALIGN_" >&nbsp;</td>",!
 . D WEX(" ","E")
 .W "</tr>",!
 .D WEXR
 W " </table>",!
 Q
 ;
LINECB(N,LKH) ;
 N LK
 S LK=$G(@KLIN@("CB",N))
 Q:LK="IN"
 I $$^W4ISCDLK($G(LKH)),$TR(LK,"-","")'=$TR(LKH,"-","") Q
 I '$$LKH,$G(%ARG("GROUP")),$$SUGL^W4L(LK)'=%ARG("GROUP") Q
 ;
 D ^W4CBGET(N) Q:$D(W4CB)<10
 ;
 I $$CB,$$SHOWKIND=2,$G(W4CB("DT"))<$$^%L1DC($G(%ARG("MEDAT")),3)!($G(W4CB("DT"))>$$^%L1DC($G(%ARG("ADDAT")),3)) Q
 I $$CB,$$SHOWKIND=3,+$G(%ARG("NOMDOC"))'=+N Q
 I $$CB,$$SHOWKIND=4,$$CONT'="",'$$FINDCONT("CB",N,$$CONT) Q
 I $G(%ARG("MESUM")),W4CB("TOT")<%ARG("MESUM") Q
 I $G(%ARG("ADSUM")),W4CB("TOT")>%ARG("ADSUM") Q
 I $G(MAX),SCB+1>MAX S ENDCYC=1 Q
 S SCB=SCB+1
 ;
 W "<tr style=""cursor:pointer"
 I W4CB("TOT")<0!$$^W4DELCB(N) W ";background-color:pink"
 W """"
 W " onClick=""ShowReceipt('"_N_"','"_LK_"','ifr')"""
 W " >",!
 W " <td id=""td"_N_""" "
 ;;I (N_";"_LK)=$$GET^%W1PRM("LHBCUR") W " style=""border:solid 2px brown"""
 W ">&nbsp;&nbsp;&nbsp;"_N_"</td>"
 D WEX(N)
 W "<td>&nbsp;&nbsp;"_W4CB("TODATE")_"</td>",!
 D WEX(W4CB("TODATE"))
 ;
 W "<td>&nbsp;&nbsp;"_W4CB("ISSUETIME")_"</td>",!
 D WEX(W4CB("ISSUETIME"))
 ;
 W "<td>&nbsp;"_LK_"</td>",!
 D WEX(LK)
 ;
 W "<td>&nbsp;"_$$H2U^%L1FRM(W4CB("LKHNAME"))_"</td>",!
 D WEX(W4CB("LKHNAME"),"H")
 ;
 W "<td dir=""LTR"" "_$$^%W1ALIGN
 I $P($G(@$$^W4GL("KLF")@(LK,"CBV",N,1)),"*",7) D
 .W " style=""font-weight:bold"" "
 W ">&nbsp;"_$J(W4CB("TOT"),2,2)_"</td>",!
 D WEX(W4CB("TOT"),"N")
 S STOT=STOT+W4CB("TOT")
 ;
 N SUGTS1 S SUGTS1=$$SUGTS($G(W4CB("SUGTS")))
 W "<td>&nbsp;"_$$H2U^%L1FRM(SUGTS1)_"</td>",!
 D WEX(SUGTS1,"H")
 
 W "</tr>",!
 D WEXR
 Q
 ;
SHOWCB ;
  I '$G(W4HSB("NCB")) W "&nbsp;" Q
  ;
  W "<table width=""100%"" cellspacing=""0"" ><tr>",!
  W " <td width=""55%"">",!
  I W4HSB("NCB")'["," D
  . W " <input type=""text"" size=""4"" id=""hbcb"_N_""" readonly=""readonly"""
  . W " value="""_W4HSB("NCB")_""" >",!
  ;
  I W4HSB("NCB")["," D
  .W "<select id=""hbcb"_N_""" >"
  .N K F K=1:1:$L(W4HSB("NCB"),",") D
  ..W "<option>"_$P(W4HSB("NCB"),",",K)_"</option>",!
  .W "</select>",!
  W "</td>",!
  ;
  W "<td width=""45%"">"
   I '$G(PRINT) D
   .D ROUNDBUT^%W1JS("showcb",$$^%W1DICT("SHOW"),"ShowReceipt(GetVl('hbcb"_N_"'),'"_LK_"','ifr')","color:green","wh,22")
   .;;D TDMAIL
  W "</td>",!
  W "</tr></table>",!
  Q
  ;
  ;
SHOWHBTAX ;
  I '$G(W4HSB("HBHI")) W "&nbsp;" Q
  ;
  W "<table width=""100%"" cellspacing=""0"" ><tr>",!
  W " <td width=""55%"">",!
  I W4HSB("HBHI")'["," D
  . W " <input type=""text"" size=""4"" id=""hbhi"_N_""" readonly=""readonly"""
  . W " value="""_W4HSB("HBHI")_""" >",!
  ;
  I W4HSB("HBHI")["," D
  .W "<select id=""hbhi"_N_""" >"
  .N K F K=1:1:$L(W4HSB("HBHI"),",") D
  ..W "<option>"_$P(W4HSB("HBHI"),",",K)_"</option>",!
  .W "</select>",!
  W "</td>",!
  ;
  W "<td width=""45%"">"
   I '$G(PRINT) D
   .D ROUNDBUT^%W1JS("showcb",$$^%W1DICT("SHOW"),"ShowArmInvoice(GetVl('hbhi"_N_"'),'"_LK_"','ifr')","color:green","wh,22")
   .;;D TDMAIL
  W "</td>",!
  W "</tr></table>",!
  Q
  ;
  ;
SRVCARDLIST ;
 W "<span style=""color:black;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("SRVCARDLIST")_"</span>"
 D RADIOSHOW
 W "<table id=""srvcards"" border=""1""  width=""50%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "  <tr>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SERVICECARD")
   D WEX("SERVICECARD","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("DATE")
   D WEX("DATE","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNUMBER")
   D WEX("CUSTOMNUMBER","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNAME")
   D WEX("CUSTOMNAME","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("DEVICE")
   D WEX("DEVICE","DICT")
 W "   </th>",!
 W "  </tr>",!
 D WEXR
 ;
 N I,N,A,CUST,CUSTNAME,SRV,STOT
 S (SRV,STOT)=0
 N GLS S GLS=$$^W4GL("SRVC")
 N ENDCYC S ENDCYC=0
 ;
 S N="",I=0 F  S N=$O(@GLS@(N),-1) Q:N=""  D  Q:ENDCYC
 .S A=$G(^(N))
 .S CUST=$P(A,"\",2) I $$^W4ISCDLK($G(LKH)),$TR(CUST,"-","")'=$TR(LKH,"-","") Q
 .N DT S DT=$$^%L1DC($$DAT^W4LSRVW(N),3)
 .I $$SHOWKIND=2,DT<$$^%L1DC($G(%ARG("MEDAT")),3)!(DT>$$^%L1DC($G(%ARG("ADDAT")),3)) Q
 .I $$SHOWKIND=3,+$G(%ARG("NOMDOC"))'=+N Q
 .I $G(MAX),SRV+1>MAX S ENDCYC=1 Q
 .S SRV=SRV+1
 .S CUSTNAME=$P(A,"\",3)
 .
 .W "<tr style=""cursor:pointer"
 .W """"
 .W " onClick=""ShowSrvCard('"_N_"')"""
 .W " >",!
 .W " <td>"
 .W " &nbsp;&nbsp;"_N
 . D WEX(N)
 .W " </td>"
 .W " <td>"
 .W $$DAT^W4LSRVW(N)
 . D WEX($$DAT^W4LSRVW(N),"D")
 .W " </td>"
 .W " <td>"
 .W $$LKH^W4LSRVW(N)
 . D WEX($$LKH^W4LSRVW(N))
 .W " </td>"
 .W " <td>"
 .W $$H2U^%L1FRM($$LKH1^W4LSRVW(N))
 . D WEX($$LKH1^W4LSRVW(N),"H")
 .W " </td>"
 .W " <td>"
 .W $$H2U^%L1FRM($$DEV^W4LSRVW(N))
 . D WEX($$DEV^W4LSRVW(N),"H")
 .W " </td>"
 .W "</tr>",!
 .D WEXR
 ;
 W " </table>",!
 Q
 ;
 ;
ORDLIST(DOC) ;
 W "<table dir="""_$$^%W1DIR_""">",!
 W "<tr>"
 W "<td style=""color:black;font-size:"_$$^W3FSZ(14)_""">"
 W $$^%W1DICT($S(DOC="HZMH":"PRICEOFFERSLIST",$G(LKH):"CUSTORDLIST",1:"ORDLIST"))
 W "</td>",!
 D PRNEX
 W "</tr>",!
 W "</table>",!
 ;
 N MAX S MAX=$$SHOWLAST
 D RADIOSHOW
 ;
 W "<table id=""orderlist"" border=""1""  width=""98%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "  <tr>",!
 W "   <th>"_$$^%W1DICT("NPP")_"</th>",!
   D WEX("NPP","DICT")
 W "   <th>",!
 N DOCNAME S DOCNAME=$S(DOC="HZ":"ORDER",1:"PRICEOFFER")
 W "    "_$$^%W1DICT(DOCNAME)
   D WEX(DOCNAME,"DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("DATE")
   D WEX("DATE","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNUMBER")
   D WEX("CUSTOMNUMBER","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNAME")
   D WEX("CUSTOMNAME","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TEL1")
   D WEX("TEL1","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TEL2")
   D WEX("TEL2","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUM")
   D WEX("SUM","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("INVOICE")
   D WEX("INVOICE","DICT")
 W "   </th>",!
 W "  </tr>",!
 D WEXR
 ;
 N I,N,A,CUST,CUSTNAME
 N GLHZ S GLHZ=$S(DOC="HZ":$$^W4GL("W4ORD"),1:$$^W4GL("W4DOC"))
 N ENDCYC S ENDCYC=0
 N SHZ,STOT S (SHZ,STOT)=0
 ;
 S N="",I=0 F  S N=$O(@GLHZ@(N),-1) Q:N=""  D  Q:ENDCYC
 .N A,LK,NUMBER S A=$G(^(N)) Q:A=""
 .;
 .I DOC="HZMH",'$G(@GLHZ@(N,"HZMH")) Q
 .D ^W4HSBGET(N,DOC)
 .S NUMBER=+$G(@GLHZ@(N,"NUMBER"))
 .I DOC="HZMH" S NUMBER=$G(@GLHZ@(N,"HZMH"))
 .;
 .S LK=$G(W4HSB("LKH")) Q:LK=""
 .I $$^W4ISCDLK($G(LKH)),$TR(LK,"-","")'=$TR(LKH,"-","") Q
 .I '$$ALLDOCS,$$PRKUP?1N,$G(W4HSB("PRKUP"))?1N,$$PRKUP'=W4HSB("PRKUP") Q
 .N DT S DT=$G(W4HSB("DT"))
 .I $$SHOWKIND=2,DT<$$^%L1DC($G(%ARG("MEDAT")),3)!(DT>$$^%L1DC($G(%ARG("ADDAT")),3)) Q
 .I $$SHOWKIND=3,+$G(%ARG("NOMDOC"))'=+NUMBER Q
 .I $G(MAX),SHZ+1>MAX S ENDCYC=1 Q
 .S SHZ=SHZ+1
 .
 .W "<tr "
 .I $$ALLDOCS,$$PRKUP?1N,$G(W4HSB("PRKUP"))?1N,$$PRKUP'=W4HSB("PRKUP") D
 ..W " style=""color:grey"" "
 .I $D(@GLHZ@(N,"DELETED")) W " style=""background-color:pink"" "
 .W " >",!
 .
 .W " <td style=""background-color:lightgrey;color:black;font-size:"_$$^W3FSZ(8)_";text-align:center"">"
 .  W SHZ
 . D WEX(SHZ)
 .
 .W " <td style=""cursor:pointer"
 .I +NUMBER=+$$GETP^%W1PRM("LHBCUR") W ";border:solid 2px brown;"
 .W """ "
 .W " onClick=""ShowItemsInvoice('"_+NUMBER_DOC_"','"_LK_"',self,'','0')"""
 .W ">"
 .W " &nbsp;&nbsp;"_NUMBER
 . D WEX(NUMBER)
 .W " </td>"
 .
 .W " <td>"
 . W $$RKV(W4HSB("TODATE"))
 . D WEX(W4HSB("TODATE"),"D")
 .W " </td>"
 .
 .W " <td>"
 . W LK
 . D WEX(LK)
 .W " </td>"
 .
 .W " <td>"
 . W $$RKV(W4HSB("LKHNAME"),"H")
 . D WEX(W4HSB("LKHNAME"),"H")
 .W " </td>"
 .
 .W " <td>"
 . W $$RKV($$TELB^W4L(LK))
 . D WEX($$TELB^W4L(LK))
 .W " </td>"
 .
 .W " <td>"
 . W $$RKV($$PELE^W4L(LK))
 . D WEX($$PELE^W4L(LK))
 .W " </td>"
 .
 .W " <td>"
 . W $J(W4HSB("TOT"),2,2)
 . S STOT=STOT+W4HSB("TOT")
 . D WEX(W4HSB("TOT"),"N")
 .W " </td>"
 .
 .W "<td "
 . W " style=""cursor:pointer"" "
 . W " onClick=""ShowItemsInvoice('"_$P($G(W4HSB("NHB")),";")_"','"_LK_"',self,'','0')"" "
 .W ">"
 . W $$RKV($P($G(W4HSB("NHB")),";"))
 . D WEX($P($G(W4HSB("NHB")),";"))
 .W "</td>"
 .W "</tr>",!
 .D WEXR
 ;
 D  ;
 .W "<tr style=""background-color:yellow;color:black;font-weight:bold"">",!
 .N J F J=1:1:6 D
 ..W "<td>&nbsp;</td>",!
 .W "<td>"_$$^%W1DICT("TOTAL")_"</td>",!
 . D WEX("TOTAL","DICT")
 .W "<td>"_$J(STOT,2,2)_"</td>",!
 . D WEX(STOT,"N")
 .W "<td>&nbsp;</td>",!
 .D WEX("")
 .W "</tr>",!
 .D WEXR
 Q
 ;
 ;
PRCOFRCLIST ;
 W "<span style=""color:black;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT($S($$^W4ISCDLK($G(LKH)):"CUSTPRCOFRLIST",1:"PRCOFRLIST"))_"</span>"
 N MAX S MAX=$$SHOWLAST
 D RADIOSHOW
 W "<table id=""prcofrcards"" border=""1""  width=""98%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "  <tr>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("HZMH")
  D WEX("HZHMH","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("DATE")
  D WEX("DATE","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNUMBER")
  D WEX("CUSTOMNUMBER","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNAME")
  D WEX("CUSTOMNAME","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TEL1")
  D WEX("TEL1","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TEL2")
  D WEX("TEL2","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("DESCRIPTION")
  D WEX("DESCRIPTION","DICT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUM")
  D WEX("SUM","DICT")
 W "   </th>",!
 W "  </tr>",!
 D WEXR
 ;
 N I,N,A,CUST,CUSTNAME
 N GLHM S GLHM=$$^W4GL("HZMHC")
 N ENDCYC S ENDCYC=0
 N SHM,STOT S (SHM,STOT)=0
 ;
 S N="",I=0 F  S N=$O(@GLHM@(N),-1) Q:N=""  D  Q:ENDCYC
 .N A,LK S A=$G(^(N))
 .S LK=$$LKH^W4HZMHCV(N)
 .I $$^W4ISCDLK($G(LKH)),$TR(LK,"-","")'=$TR(LKH,"-","") Q
 .N DT S DT=$$^%L1DC($$DAT^W4HZMHC(N),3)
 .I $$SHOWKIND=2,DT<$$^%L1DC($G(%ARG("MEDAT")),3)!(DT>$$^%L1DC($G(%ARG("ADDAT")),3)) Q
 .I $$SHOWKIND=3,+$G(%ARG("NOMDOC"))'=+N Q
 .I $G(MAX),SHM+1>MAX S ENDCYC=1 Q
 .S SHM=SHM+1
 .W "<tr style=""cursor:pointer"
 .W """"
 .W " onClick=""ShowPrcOfr('"_N_"','"_LK_"',self)"""
 .W " >",!
 .W " <td"
 .I +N=+$$GET^%W1PRM("LHBCUR") W " style=""border:solid 2px brown;"" "
 .W ">"
 .W " &nbsp;&nbsp;"_N
 . D WEX(N)
 .W " </td>"
 .W " <td>"
 . W $$DAT^W4HZMHC(N)
 . D WEX($$DAT^W4HZMHC(N),"D")
 .W " </td>"
 .W " <td>"
 . W LK
 . D WEX(LK)
 .W " </td>"
 .W " <td>"
 . W $$LKHNAME^W4HZMHC(N)
 . D WEX($$LKHNM^W4HZMHC(N),"D")
 .W " </td>"
 .W " <td>"
 . W $$TEL1^W4HZMHC(N)
 . D WEX($$TEL1^W4HZMHC(N))
 .W " </td>"
 .W " <td>"
 . W $$TEL2^W4HZMHC(N)
 . D WEX($$TEL2^W4HZMHC(N))
 .W " </td>"
 .W " <td>"
 . W $$DESCR^W4HZMHC(N)
 . D WEX($$DSCR^W4HZMHC(N))
 .W " </td>"
 .W " <td>"
 . W $J($$SUMTD^W4HZMHC(N),2,2)
 . D WEX($$SUMTD^W4HZMHC(N),"N")
 . S STOT=STOT+$$SUMTD^W4HZMHC(N)
 .W " </td>"
 .W "</tr>",!
 .D WEXR
 ;
 I $$SHOWKIND=2 D
 .W "<tr style=""background-color:yellow;color:black;font-weight:bold"">",!
 .W "<td>&nbsp;</td>",!
 . D WEX("")
 .W "<td>&nbsp;</td>",!
 . D WEX("")
 .W "<td>&nbsp;</td>",!
 . D WEX("")
 .W "<td>&nbsp;</td>",!
 . D WEX("")
 .W "<td>&nbsp;</td>",!
 . D WEX("")
 .W "<td>"_$$^%W1DICT("TOTAL")_"</td>",!
 . D WEX("TOTAL","DICT")
 .W "<td "_$$NUM^%W1ALIGN_" ><b>"_SHM_"</b></td>",!
 . D WEX(SHM)
 .W "<td "_$$NUM^%W1ALIGN_" >"_$$RKVN(STOT)_"</td>",!
 . D WEX(STOT,"N")
 .W "</tr>",!
 .D WEXR
 W " </table>",!
 Q
 ;
 ;
W4LKH(STAM) ;
 Q +$$^W4LKH
 ;
 ;
IFNEWLKH(LKH) ;
 N W4LKH,W4LKH1,W4KTV,W4CITY,W4STREET,W4HOME,W4FLAT,W4FAX,W4EMAIL,W4ZIP,W4TZ
 S W4LKH=0,W4LKH1="",W4KTV=""
 ;
 I LKH["~" D GETDETLKH(LKH)
 ;
 S LKH=$P(LKH,"~")
 S:'$$DEFISLK^W4PRM LKH=$TR(LKH,"-","") Q:LKH=""
 ;
 I W4LKH,$L(W4LKH1) D
 .S @$$^W4GL("LKH")@(LKH)=W4LKH1
 .D
 ..I W4TEL'?.P D PUT^W4L(LKH,W4TEL,"TELB")
 ..I W4PELE'?.P D PUT^W4L(LKH,W4PELE,"PELE")
 ..I W4STREET'?.P D PUT^W4L(LKH,W4STREET,"KTV")
 ..I W4CITY'?.P D PUT^W4L(LKH,W4CITY,"IR")
 ..I W4HOME'?.P D PUT^W4L(LKH,W4HOME,"BAIT")
 ..I $L(W4FLAT) D PUT^W4L(LKH,W4FLAT,"DIRA")
 .I W4FAX D PUT^W4L(LKH,W4FAX,"FAX")
 .I $L(W4EMAIL) D PUT^W4L(LKH,W4EMAIL,"EMAIL")
 .I W4ZIP D PUT^W4L(LKH,W4ZIP,"MIKUD")
 .I W4TZ D PUT^W4L(LKH,W4TZ,"TZ")
 .I '$$D2^W4L(LKH) S @$$^W4GL("LKH")@(LKH,2)="*1*90000"
 .I '$$D3^W4L(LKH) S @$$^W4GL("LKH")@(LKH,3)=""
 ;
 Q
 ;
GETDETLKH(LKH) ;
 S W4LKH=$P(LKH,"~",2),W4LKH1=$P(LKH,"~",3)
 S W4LKH1=$$INVH^%L1FRM($$CNWEB^%L1FRM(W4LKH1))
 S W4TEL=$$CNWEB^%L1FRM($P(LKH,"~",4))
 I W4TEL?.P,$L($P(LKH,"~"))>6 S W4TEL=$$TEL($P(LKH,"~"))
 S W4PELE=$$CNWEB^%L1FRM($P(LKH,"~",5))
 S W4FAX=$$CNWEB^%L1FRM($P(LKH,"~",6))
 S W4EMAIL=$$CNWEB^%L1FRM($P(LKH,"~",7))
 S W4CITY=$P(LKH,"~",8)
 S W4CITY=$$INVH^%L1FRM($$CNWEB^%L1FRM(W4CITY))
 S W4STREET=$P(LKH,"~",9)
 S W4STREET=$$INVH^%L1FRM($$CNWEB^%L1FRM(W4STREET))
 S W4HOME=$$CNWEB^%L1FRM($P(LKH,"~",10))
 S W4FLAT=$$CNWEB^%L1FRM($P(LKH,"~",11))
 S W4ZIP=$$CNWEB^%L1FRM($P(LKH,"~",12))
 S W4TZ=$$CNWEB^%L1FRM($P(LKH,"~",13))
 ;S W4KTV=W4STREET
 ;I $L(W4HOME) S W4KTV=W4KTV_" "_W4HOME
 ;I $L(W4FLAT) S W4KTV=W4KTV_"/"_W4FLAT
 ;I $L(W4CITY) S W4KTV=W4KTV_" , "_W4CITY
 ;I $L(W4ZIP) S W4KTV=W4KTV_" "_W4ZIP
 Q
 ;
 ;
TEL(LKH) ;
 S LKH=$TR(LKH,"-","")
 I $E(LKH)="1" Q $E(LKH)_"-"_$E(LKH,2,4)_"-"_$E(LKH,5,20)
 I $E(LKH)'="0" Q LKH
 I $E(LKH,1,2)="02"!($E(LKH,1,2)="03")!($E(LKH,1,2)="04")!($E(LKH,1,2)="08") Q $E(LKH,1,2)_"-"_$E(LKH,3,20)
 Q $E(LKH,1,3)_"-"_$E(LKH,4,20)
 ;
NOIDKKTV(LKH) ;
 I '$$^W4ISCDLK($G(LKH)) Q 0
 I $L($$BAIT^W4L(LKH)) Q 1
 I $L($$DIRA^W4L(LKH)) Q 1
 I $L($$CITY^W4L(LKH)) Q 1
 Q 0
 ;
ONCLICKHB(CODDOC,N) ;
 I CODDOC="HI" D
 .S N=$TR(N,"[] ","")
 ;
 N LK0 I '$G(N) Q
 S LK=$$LKN(CODDOC,N)
 I LK=""!(LK=0) Q
 ;
 I CODDOC="HMK" W " onClick=""ShowArmInvoice('"_+N_"HMK','"_LK_"','ifr','','0',this)"" " Q
 ;
 I $$HIDOC(CODDOC) D SHOWHI(N,LK) Q
 ;
 I CODDOC="HZMHC" W " onClick=""ShowPrcOfr('"_+N_"','"_LK_"','ifr')"" " Q
 ;
 I $$HBZ(CODDOC) D  Q
 .I $$ARM(LK0)=1 W " onClick=""ShowArmInvoice('"_+N_"','"_LK_"','ifr','1','0',this)"" " Q
 .I $$ARM(LK0)=2 W " onClick=""ShowItemsInvoice('"_+N_"Z','"_LK_"','ifr','','',this)""" Q
 .W " onClick=""ShowInvoice('"_-N_"','"_LK_"',self)"""
 ;
 I '$$ARM(LK0) W " onClick=""ShowInvoice('"_N_"','"_LK_"','ifr',this)"""
 ;
 N DOP S DOP=""
 ;
 I $$TM S DOP="T"
 I $$TMZ S DOP="TMZ"
 ;
 I $$ARM(LK0) D
 .I $$ARM(LK0)=1 W " onClick=""ShowArmInvoice('"_N_"','"_LK_"','ifr','','0',this)""" Q
 .I $$ARM(LK0)=2 W " onClick=""ShowItemsInvoice('"_N_DOP_"','"_LK_"','ifr','','"_$S($G(TMHB):1,$G(TMHBZ):1,1:0)_"',this)""" Q
 Q
 ;
 ;
ONCLICKCB(N) ;
 W " style=""cursor:pointer"" onClick=""ShowReceipt(GetVl('hbcb"_N_"'),'"_LK_"','ifr')"""
 Q
 ;
ONCLICKHBHI(N) ;
 W " style=""cursor:pointer"" onClick=""ShowReceipt(GetVl('hbcb"_N_"'),'"_LK_"','ifr')"""
 Q
 ;
CODDOC(STAM) ;
 I $G(%ARG("VD"))="HBZ" Q "TZ"
 I $G(%ARG("VD"))="HMK" Q "HMK"
 I $G(%ARG("VD"))="HMKI" Q "HMK"
 I $G(%ARG("VD"))="HZMH" Q "HZMH"
 I $G(%ARG("VD"))="HZMHC" Q "HZMHC"
 I $G(%ARG("VD"))="HI" Q "HI"
 I $G(%ARG("VD"))="TM" Q "TM"
 I $G(%ARG("VD"))="TMZ" Q "TMZ"
 I $$INP($G(%ARG("VD"))) Q %ARG("VD")
 ;
 I $$GET^%W1PRM("VD")="HBZ" Q "TZ"
 I $$GET^%W1PRM("VD")="HMK" Q "HMK"
 I $$GET^%W1PRM("VD")="HMKI" Q "HMK"
 I $$GET^%W1PRM("VD")="HZMH" Q "HZMH"
 I $$GET^%W1PRM("VD")="HZMHC" Q "HZMHC"
 I $$GET^%W1PRM("VD")="HI" Q "HI"
 I $$GET^%W1PRM("VD")="TM" Q "TM"
 I $$GET^%W1PRM("VD")="TMZ" Q "TMZ"
 I $$INP($$GETP^%W1PRM("VD")) Q $$GETP^%W1PRM("VD")
 Q "H"
 ;
HBZ(CODDOC)
 I CODDOC="TZ" Q 1
 I CODDOC="HBZ" Q 1
 Q 0
 ;
KLIN ;
 S KLIN=$$^W4GL("KLIN")
 Q
 ;
SHOWALL(LKH,MAX) ;
 N N,VRM,DT,CODDOC,PRALL,II
 I '$G(MAX) S MAX=9999999999 ;
 S PRALL=1
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 ;
 D CRVRM("H",LKH,MAX)
 D CRVRM("TZ",LKH,MAX)
 D CRVRM("HI",LKH,MAX)
 ;;W "SHOWALL: MAX="_MAX,! ; ***
 ;
 S II=0,ENDCYC=0
 ;
 S DT="" F  S DT=$O(@VRM@(DT),-1) Q:DT=""  D  Q:ENDCYC
 .S N="" F  S N=$O(@VRM@(DT,N),-1) Q:N=""  D  Q:ENDCYC
 ..S CODDOC="H"
 ..I N["[-]" S CODDOC="TZ"
 ..I $E($TR(N," ",""))="[" S CODDOC="HI"
 ..D LINEINVC(N,LKH,CODDOC,$G(PRINT))
 Q
 ;
 ;
CRVRM(CODDOC,LKH,MAX) ;
 ;;W "CODDOC="_CODDOC,!
 N N,A,LK0,LK,SH S SH=0
 S N=999999999 F  S N=$O(@KLIN@(CODDOC,N),-1) Q:N=""  D CRVRM1(CODDOC,LKH,N)
 Q
 ;
CRVRM1(CODDOC,LKH,N)
 I $G(%ARG("NOMDOC")),+%ARG("NOMDOC")'=+N Q
 N LK
 S LK=$$LKN(CODDOC,N)
 I $$^W4ISCDLK($G(LKH)),$TR(LK,"-","")'=$TR(LKH,"-","") Q
 D ^W4HSBGET(N,CODDOC)
 S DT=$G(W4HSB("DT")) Q:'DT
 S SH=SH+1
 N HB S HB=N
 I CODDOC="TZ" S HB=N_" [-]"
 I CODDOC="HI",($G(W4HSB("TOT"))-$G(W4HSB("HBHITOT")))'>0 Q
 I CODDOC="HI" S HB="[ "_N_" ]"
 N OKNPDT S OKNPDT=0
 I $G(%ARG("NPDT")) D  Q:'OKNPDT
 .I CODDOC'="H",CODDOC'="HBW" Q
 .N DT S DT=$G(W4HSB("DT"))
 .N SHOTEF S SHOTEF=$$SHOTEF^W4L(LK) Q:'SHOTEF
 .I '$G(W4HSB("PAID")),DT+SHOTEF<$H S OKNPDT=1
 S @VRM@(DT,HB)=LK0
 Q
 ;
RKVN(RKV) ;
 N ST S ST=""
 I RKV<0 S ST="<span style=""color:darkred"">"
 S ST=ST_$S(RKV?."-"1N.E!(RKV=""):$J(RKV,2,2),1:RKV)
 I RKV<0 S ST=ST_"</span>"
 Q ST
 ;
ZV(STAM) ;
 Q "<span style=""color:red"">*</span>"
 ;
SELDAT(TODATE,MIN,PLUS,ID,ONCHNG) ;
  W $$^W4SELDAT(TODATE,$G(MIN),$G(PLUS),$G(ID),$G(ONCHNG)) ;
 Q
 ;
LASTDT(STAM) ;
 N W4HSB
 N CODDOC S CODDOC=$$CODDOC
 D KLIN
 N H S H=$O(@KLIN@(CODDOC,999999),-1) I 'H Q 0
 D ^W4HSBGET(H,CODDOC) I '$D(W4HSB("DT")) Q 0
 Q W4HSB("DT")
 ;
INVCAU(INVC) ;
 I +$G(INVC)#2=1 Q 1
 ;;I '$G(INVC),$G(%ARG("VD"))'="HBZ",$G(%ARG("DOC"))'="HBW" Q 1
 I '$G(INVC),$G(%ARG("VD"))'="HBZ" Q 1
 Q 0
 ;
INVCARM(INVC) ;
 I (+$G(INVC)\2)#2 Q 1
 I '$G(INVC),$G(%ARG("VD"))'="HBZ" Q 1
 Q 0
 ;
INVCIT(INVC) ;
 I (+$G(INVC)\4)#2 Q 1
 I '$G(INVC),$G(%ARG("VD"))'="HBZ" Q 1
 Q 0
 ;
INVCDEB(INVC) ;
 I (+$G(INVC)\8)#2 Q 1
 I '$G(INVC) Q 1
 Q 0
 ;
INVCHI(INVC) ;
 I (+$G(INVC)\16)#2 Q 1
 I '$G(INVC) Q 1
 Q 0
 ;
INIT ;
 I $G(%ARG("FIRST")) D
 .D KILL^%W1PRM("DAT")
 .D KILL^%W1PRM("LHBCUR")
 ;
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 D KILL^%W1PRM("VD")
 I $L($G(%ARG("VD"))) D PUT^%W1PRM("VD",%ARG("VD"))
 D KILL^%W1PRM("DOC")
 I $L($G(%ARG("DOC"))) D PUT^%W1PRM("DOC",%ARG("DOC"))
 D KILL^%W1PRM("NOMHB")
 D KILL^%W1PRM("SUMHB")
 D KILL^%W1PRM("HZM")
 K @$$^W4MAIN("TMP")
 K @$$^W4MAIN("TMPHM")
 K @$$^W4MAIN("TMPCB")
 K @$$^W4MAIN("TMPHB")
 Q
 ;
 ;
KOT ;
 N VD S VD=$$GET^%W1PRM("VD")
 ;
 I VD="HBZ" D  Q
 .I $G(%ARG("DOC"))="HBW" W $$^%W1DICT("DEBETITEMSINVOICE") D DOPZAG Q
 .W $$^%W1DICT("DEBETINVOICE") Q
 ;
 I $$HI W $$^%W1DICT("DEALARMINVOICE") Q
 ;
 I VD="HBY"!(VD["UNDEF")!(VD="") D  Q
 .I $G(%ARG("DOC"))="HBW" W $$^%W1DICT("ITEMSINVOICE") D DOPZAG Q
 .W $$^%W1DICT("SINGLECUSTOMARMINVOICE")
 ;
 I $$HMK^W4LHB=1 D  Q
 .W $$^%W1DICT("ARMINVOICERECEIPT")
 ;
 I $$HMKI^W4LHB D  Q
 .W $$^%W1DICT("ITEMSINVOICERECEIPT")
 ;
 I VD="TM" D  Q
 .W $$^%W1DICT("SHIPPINGRECORDSISSUE") D DOPZAG
 ;
 I VD="TMZ" D  Q
 .W $$^%W1DICT("SHIPPINGBACKRECORDSISSUE") D DOPZAG
 ;
 I $$HZ D  Q
 .W $$^%W1DICT("CUSTOMERORDER") D DOPZAG
 ;
 I $$HZMH D  Q
 .W $$^%W1DICT("PRICEOFFER") D DOPZAG
 Q
 ;
 ;
HEAD ;
 I $$CB D  Q
 .W $$^%W1DICT("RECEIPTES")
 ;
 I $$SRV D  Q
 .W $$^%W1DICT("SERVICECARD")
 ;
 I $$HZMH D  Q
 .W $$^%W1DICT("HZMH")
 ;
 I $$HI D  Q
 .W $$^%W1DICT("DEALARMINVOICE")
 ;
 D
 .W $$^%W1DICT("SINGLECUSTOMINVOICE")
 Q
 ;
DOPZAG ;
 I $$PRKUP W " - "_$$^%W1DICT("CSRITEMS")
 I $$PRKUP=0 W " - "_$$^%W1DICT("MLYITEMS")
 Q
 ;
CUSTCLOSED(LKH) ;
 I $$MAZAV^W4L(LKH)=0 Q 1
 Q 0
 ;
CONT(STAM) ;
 Q $$INVH^%L1FRM($G(%ARG("CONTENT")))
 ;
FINDNMB(ST,CONT) ;
 N J F J=1:1:$L(ST,"\") I +$P(ST,"\",J)=+CONT S OK=1 Q
 Q
 ;
FINDCONT(CODDOC,NDOC,CONT) ;
 N LK0,LK,OK,SH S OK=0
 S LK=$$LKN(CODDOC,NDOC)
 Q:LK0="IN"
 ;
 I CODDOC="H"!(CODDOC="TZ")!(CODDOC="HI")!(CODDOC="HMK") D
 .I LK0["+" D  Q
 ..N ST S ST=$G(@$$^W4GL("P1LHB")@(LK,+NDOC,"PR"))
 ..I 'CONT,ST[CONT S OK=1 Q
 ..I CONT D
 ...N J F J=1:1:$L(ST,"\") I +$P(ST,"\",J)=+CONT S OK=1 Q
 .I LK0["^" D  Q
 .I LK0["W" D  Q
 ..N NOM S NOM=$P(LK0,"W",2)
 ..S SH="" F  S SH=$O(@$$^W4GL("W4DOC")@(NOM,SH)) Q:SH=""  D:SH  Q:OK
 ...N ST S ST=$G(^(SH))
 ...I 'CONT,ST[CONT S OK=1 Q
 ...I CONT D FINDNMB(ST,CONT)
 .
 .D  Q  ;-- YAD
 ..N SH
 ..I 'CONT,$G(@$$^W4GL("KLF")@(LK,CODDOC,+NDOC))[CONT S OK=1
 ..S SH="" F  S SH=$O(@$$^W4GL("KLF")@(LK,CODDOC,+NDOC,SH)) Q:SH=""  D:SH  Q:OK
 ...N ST S ST=$G(^(SH))
 ...I 'CONT,ST[CONT S OK=1 Q
 ...I CONT D FINDNMB(ST,CONT)
 ..I 'OK," "_$G(@$$^W4GL("KLF")@(LK,CODDOC_"P",+NDOC))_" "[(" "_CONT_" ") S OK=1
 ..Q:OK
 ..I CODDOC="HMK" D
 ...S SH="" F  S SH=$O(@$$^W4GL("KLF")@(LK,CODDOC,+NDOC,"HB",SH)) Q:SH=""  D:SH  Q:OK
 ....N ST S ST=$G(^(SH))
 ....I 'CONT,ST[CONT S OK=1 Q
 ....I CONT D FINDNMB(ST,CONT)
 ;
 I CODDOC="CB" D
 .I 'CONT,$G(@$$^W4GL("KLF")@(LK,CODDOC,+NDOC))[CONT S OK=1
 .S SH="" F  S SH=$O(@$$^W4GL("KLF")@(LK,CODDOC,+NDOC,SH)) Q:SH=""  D:SH  Q:OK
 ..N ST S ST=$G(^(SH))
 ..I 'CONT,ST[CONT S OK=1 Q
 ..I CONT D FINDNMB(ST,CONT)
 .I $G(@$$^W4GL("KLF")@(LK,CODDOC_"P",+NDOC))[CONT S OK=1
 .
 I $$INP(CODDOC),$G(SPK) D
 .I 'CONT,$G(@$$^W4GL("W4INP")@(SPK,CODDOC,+NDOC))[CONT S OK=1
 .S SH="" F  S SH=$O(@$$^W4GL("W4INP")@(SPK,CODDOC,+NDOC,SH)) Q:SH=""  D  Q:OK
 ..N ST S ST=$G(^(SH))
 ..I 'CONT,ST[CONT S OK=1 Q
 ..I CONT D FINDNMB(ST,CONT)
 ;
 Q OK
 ;
 ;
LKHMKDFLT(STAM) ;
 I $$HMK,$$^W4LKHCSR,LKH=$$LKHDFLT^W4LKHCSR Q 1
 Q 0
 ;
RKV(TXT,PRM) ;
 I $G(TXT)="" Q "&nbsp;"
 I $G(PRM)="H" Q $$H2U^%L1FRM(TXT)
 Q TXT
 ;
GROUPS ;
 W "<select id=""group"" "
 N LKH S LKH=$$LKH
 I '$$^W4ISCDLK(LKH) W " onChange=""ShowInvoices()"" "
 W ">",!
 I LKH S %ARG("GROUP")=+$$SUGL^W4L(LKH)
 W "<option value=""0"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 N N S N="" F  S N=$O(@$$^W4GL("SUGL")@(N)) Q:N=""  D
 .I LKH,N'=%ARG("GROUP") Q
 .W "<option value="""_N_""" "
 .I $G(%ARG("GROUP")),N=%ARG("GROUP") W " selected=""selected"" "
 .W "> "_N_" "_$$H2U^%L1FRM($G(^(N)))_"</option>",!
 W "</select>",!
 Q
 ;
LKH(STAM) ;
 I $G(%ARG("CODE")) Q %ARG("CODE")
 I $G(%ARG("LKH")) Q %ARG("LKH")
 Q ""
 ;
PRINTSIZE ;
 W "style=""font-size:10pt"" "
 Q
 ;
DOCEXIST(PRM) ;
 N LKH,VD,NUMBER
 S LKH=$$^W4CDLK($P(PRM,";"))
 S VD=$P(PRM,";",2)
 S NUMBER=$P(PRM,";",3)
 I '$G(NUMBER) Q 0
 I $G(LKH)=""!($G(LKH)=0) Q ""
 I $$D^W4ORDD(LKH,NUMBER) Q 1
 Q 0
 ;
PRKUP(STAM) ;
 Q $$GETP^%W1PRM("PRKUP")
 ;
INP(VDOC) ;
 I $E(VDOC)="I" Q 1
 Q 0
 ;
ALLDOCS(STAM) ;
 Q $G(%ARG("ALLDOCS"))
 ;
SHOWHI(N,LK)
 N N1 S N1=N
 I N["<" S N1=$P(N,"<")_"HI"_"<"_$P(N,"<",2)
 E  S N1=N_"HI"
 W " onClick=""ShowArmInvoice('"_N1_"','"_LK_"','ifr','','0',this)"" "
 Q
 ;
TDMAIL ;
 W " <td id=""mail"">"
 W " </td>"
 Q
 ;
DENIED(STAM) ;
 I $$^W4LKH,$$GETP^%W1PRM("MSD")=7001,'$$VIEW,'$G(@$$^W4GL("ISHUR")@(%REM,+$H)) Q 1
 Q 0
 ;
WDTBL(STAM) ; 
 Q 95
 ;
SUGTS(SUGTS) ;
 N ST S ST="" 
 S ST=$$RPL^%L1FRM(SUGTS,1,$$TV^%W1DICT($$^%W1LNG,"CASH"))
 S ST=$$RPL^%L1FRM(ST,2,$$TV^%W1DICT($$^%W1LNG,"CHECK"))
 S ST=$$RPL^%L1FRM(ST,3,$$TV^%W1DICT($$^%W1LNG,"CA"))
 S ST=$$RPL^%L1FRM(ST,4,$$TV^%W1DICT($$^%W1LNG,"AVBANK"))
 Q ST 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
