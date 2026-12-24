W4DOC ; [ 14.11.24 09:17 ] [ 24.12.23 10:06 ] [ 22.06.23 11:31 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^%W1ARG S W4DOC=""
 S NUMBER=$G(%ARG("NUMBER"))
 I $G(SPK) D PUT^%W1PRM("SPK",SPK) D PUT^%W1PRM("LHBCUR",NUMBER_";"_SPK)
 ;
 I $TR($G(%ARG("NUMBER")),"0123456789","")="HZ",$G(LKH)="",$G(%ARG("SPK")),NUMBER D
 .S LKH=%ARG("SPK"),%ARG("LKH")=%ARG("SPK")
 .D PUT^%W1PRM("LKH",LKH)
 .D PUT^%W1PRM("NUMBER",+NUMBER)
 .D KILL^%W1PRM("SPK")
 .K %ARG("SPK")
 ;
 S NOM=$$NOM(NUMBER) ; --> NOM IN ^W4DOC
 S NUMBER=+NUMBER
 ;
 S DAT=$$DAT(NOM)
 S LKH=$$LKH(NOM)
 ;
 S DOC=$$GETDOC(NOM)
 D PUT^%W1PRM("DOC",DOC)
 ;
 D GLTMP S GL=$$GL($G(%ARG("NUMBER")))
 I $G(NUMBER) D PUT^%W1PRM("NUMBER",+NUMBER)
 ;
 I NOM,$D(@GL@(NOM))=11 D  ; --- DOC NUMBER --> GLTMP
 .K @GLTMP
 .M @GLTMP=@GL@(NOM)
 ;
 D KOTHSB(NUMBER,LKH,DAT,DOC)
 ;
 W "<br />",!
 ;
 I $$MTB^W4LKH D SELMTB
 ;
 D DAF1
 ;
 I $G(%ARG("NEWDOC")) K %ARG("NUMBER") S NOM=0,NUMBER=0
 ;
 W "<br/>"
 W "<div id=""divbut"">",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   I '$$HMKI^W4LHB D
   .W "<td>"
   .  N SBM S SBM=$S($$INP($G(%ARG("NUMBER")))!$$HZ!$$HZMH:"SUBMIT",1:"SUBMITANDPRINT")
   .  D ROUNDBUT^%W1JS("Submit",$$^%W1DICT(SBM),"Submit('"_NOM_"')","color:green",",,,100")
   .W "</td>"
   ;
   I $$HMKI^W4LHB D
   .W "<td>"
   .  D ROUNDBUT^%W1JS("Pay",$$^%W1DICT("PAY"),"Pay('"_LKH_"')","color:green",",,,100")
   .W "</td>"
   ;
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 ;
 I $$PRCCSR D DIVPRCCSR
 Q
 ;
 ;
KOTHSB(NMB,LKH,DAT,DOC) ;
 D PUT^%W3DEB("W4DOC-KOTHSB","NMB=NMB&LKH=LKH&DAT=DAT&DOC=DOC")
 D ^W4KOTHSB(NMB,LKH,DAT,DOC)
 ;
 I $$INP,$$IHBTM(NMB) D LISTTM("GLTMP") ; --- RESHIMAT TM LE SIMUN
 ;
 I DOC="IHB"!(DOC="ITM")!(DOC="HBW")!(DOC="TM"),$G(%ARG("VD"))'="TMZ" D
 .W "<table dir="""_$$^%W1DIR_""">",!
 .D TBORD(DOC,NOM,"HZ")
 .I DOC="HBW"!(DOC="TM") D TBORD(DOC,NOM,"HZMH")
 .W "</table>",!
 Q
 ;
 ;
TBORD(DOC,NOM,DOCFROM) ;
 N ORG,SUG
 I $E(DOC)="I",'$G(SPK) Q
 I $E(DOC)="I" S ORG=SPK_"_I",SUG="I"
 E  S ORG=LKH,SUG="O"
 ;
 W "<tr>",!
   W "<td>",!
    N DOCNAME S DOCNAME="ORDER"
    I DOCFROM="HZMH" S DOCNAME="PRICEOFFER"
    W $$^%W1DICT(DOCNAME)
   W "</td>",!
   ;
   W "<td>"
    N IDORD S IDORD="order"
    I DOCFROM="HZMH" S IDORD="hzmh"
    W "<input id="""_IDORD_""" type=""text"" size=""5"" maxlength=""8"" "
      N VLORD S VLORD=+$$ORD(DOCFROM,ORG,NOM) S:VLORD=0 VLORD=""
      W " value="""_VLORD_""">",!
   W "</td>",!
   ;
   W "<td>"
     D ROUNDBUT^%W1JS("FindOrd",$$^%W1DICT("FIND"),"FindOrd('"_DOCFROM_"','"_ORG_"','"_DAT_"')","color:black",",,,70")
   W "</td>",!
   ;
   W "<td>"
     D
     .N PROC S PROC="ShowOrd('"
     .D ROUNDBUT^%W1JS("ShowOrd",$$^%W1DICT("SHOW"),PROC_ORG_"','"_DOCFROM_"')")
   W "</td>",!
   ;
   N DOC S DOC=$$DOC($G(%ARG("NUMBER")))
   ;
   I $L(DOC) D
   .I SUG="I",$$IHBTM(NMB) Q
   .I SUG="I",$D(@$$^W4GL("W4INP")@(ORG,DOC,+$G(%ARG("NUMBER")),1)) Q
   .I SUG="O",$D(@$$^W4GL("W4ORD")@(+$G(%ARG("NUMBER")),1)) Q  ;-- ?????
   .W "<td>"
   .  N COPYTO S COPYTO="COPY2INVOICE"
   .  I $G(DOC)="ITM" S COPYTO="COPY2DLVDOC"
   .  D ROUNDBUT^%W1JS("Copy2Invoice",$$^%W1DICT(COPYTO),"CopyOrd2Invoice('"_DOCFROM_"','"_ORG_"')","color:darkblue",",,,140")
   .W "</td>",!
 W "</tr>",!
 Q
 ;
 ;
ORD(DOCFROM,ORG,NOM) ;
 N SUG S SUG="O"
 I ORG["_I" S ORG=$P(ORG,"_I"),SUG="I"
 D GLTMP
 ;
 N TORD S TORD=$G(@GLTMP@("ORD"))
 I TORD,TORD["HZMH",DOCFROM="HZMH" Q TORD
 I TORD,TORD["HZMH",DOCFROM'="HZMH" Q ""
 I TORD,TORD'["HZMH",DOCFROM="HZMH" Q ""
 I TORD Q TORD
 ;
 I '$G(NOM) Q ""
 I SUG="I" Q $G(@$$^W4GL("W4INP")@(ORG,"IHB",+NOM,"ORD"))
 ;
 N ORD S ORD=$G(@$$^W4GL("W4DOC")@(+NOM,"ORD"))
 I DOCFROM="HZ",ORD'["HZMH" Q ORD
 Q $S(ORD:+ORD,1:"")
 ;
 ;
LISTTM(GL) ;
 N MZ,MT,N,ND
 W "<table width=""90%"" style=""font-weight:bold"">",!
 W " <tr><td "_$$^%W1ALIGN_" >"
 N VDTM F VDTM="ITM","ITZ" D
 .S N="" F  S N=$O(@GL@(VDTM,N)) Q:N=""  D
 ..S ND=N S:N<0 ND=-N
 ..I N<0!$$IHBZ S MZ(ND)="" Q
 ..S MT(ND)=""
 ;
 I $D(MT) D
 .W $$^%W1DICT("DLVDOCLIST")_" : "
 .S N="" F  S N=$O(MT(N)) Q:N=""  D
 ..W "<span "
 ..I $G(%ARG("SPK")) D
 ...W "style=""cursor:pointer"" "
 ...W "onClick=""ShowSupplInvoice('"_%ARG("SPK")_"','"_N_"ITM','ifr','ITM','')"" >"
 ..W N_"</span>" I $O(MT(N))'="" W ","
 .W " </td></tr>",!
 .W " <tr><td "_$$^%W1ALIGN_" >",!
 ;
 I $D(MZ) D
 .W $$^%W1DICT("DLVBACKDOCLIST")_" : "
 .S N="" F  S N=$O(MZ(N)) Q:N=""  D
 ..W N I $O(MZ(N))'="" W ","
 .W " </td></tr>",!
 W "</table>",!
 Q
 ;
TD W "<td width=""30%"">"
 Q
TDLTR W "<td "_$$LTR
 I $$IHBZ($G(NOM))!($$ITZ($G(NOM))) W " style=""color:red"" "
 Q
LTR(STAM) ;
 Q " dir=""LTR"" align=""right"" "
 ;
TDN W "<td>&nbsp;</td>",!
 Q
 ;
COLST(NOM)
 S NOM=$G(NOM)
 N GL,GLTMP
 S GL=$$GL
 D GLTMP
 N VL,COL,N S COL=0
 ;
 I $$GETTMP(NOM) D  Q COL
 .S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  S COL=COL+1
 ;
 Q $O(@GL@(NOM,99999),-1)
 ;
 ;
SHOWPRMAM ;
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
 W " <tr>"
 W "  <td>"
 W "  "_$$^%W1DICT("PRICENOTINCLUDEDTAX")_"&nbsp;"
 W "   <input type=""radio"" name=""prmam"" value=""0"" "_$S('$$PRMAM(NOM):" checked=""checked""",1:"")_" "_$S($G(NOM):" disabled=""disabled""",1:"")_" onClick=""OnChangePrMam()"""_" >"
 W "  </td>",!
 I $$GETP^%W1PRM("PRKUP") D
 .W "  <td>"
 .W "  "_$$^%W1DICT("PRICEINCLUDEDTAX")_"&nbsp;"
 .W "   <input type=""radio"" name=""prmam"" value=""1"" "_$S($$PRMAM(NOM):" checked=""checked""",1:"")_" "_$S($G(NOM):" disabled=""disabled""",1:"")_" onClick=""OnChangePrMam()"""_" >"
 .W "  </td>"
 .W "  <td style=""font-weight:bold"">"
 .W "  "_$$^%W1DICT("CSRITEMS")
 .W "  </td>"
 I $$GETP^%W1PRM("PRKUP")=0 D
 .W "  <td style=""font-weight:bold"">"
 .W "  "_$$^%W1DICT("MLYITEMS")
 .W "  </td>"
 ;
 W " </tr>",!
 W "</table>",!
 Q
 ;
DAF1 ;
  D DAFBODY(NOM)
  ;
  D TOT(NOM)
  ;
  D SHOWTOT(NOM)
ET ;
  W "</table>",!
  ;
  I '$$HMKI^W4LHB D
  .W "<br /><br />"
  .W "<div id=""divcmnt"" align=""center"" dir="""_$$^%W1DIR_""">",!
  . N EDITCMNT S EDITCMNT=""
  . D DIVCMNT^W4LCBCR(NOM,0,$$CMNT(NOM),$$PRV(NOM),0)
  .W "</div>",!
 Q
 ;
 ;
DAFBODY(NOM) ;
 N (JB,%ARG,LKH,DAT,NOM,NUMBER)
 ;
 I '$D(NOM) S NOM=0
 ;
 I $$MLYPRT D
 .W "<table dir="""_$$^%W1DIR_""">",!
 . W "<tr>"
 .  W "<td style=""color:red;font-weight:bold"">"
 .   W $$^%W1DICT("FORITEMSHOWPRESSKEY")
 .  W "</td>",!
 . W "</tr>",!
 .W "</table>",!
 ;
 I '$$INP D
 .D SHOWPRMAM
 .D PUT^%W1PRM("PRMAM",$$PRMAM(NOM))
 ;
 I $$ERUA^W3PRM,$$DOC(NOM)="HZMH" D ERUADET
 ;
 W "<br /><br />",!
 ;
 W "<table id=""TblInvcBd"" dir="""_$$^%W1DIR_""" width=""99%"" border=""1"" "
  W "cellspacing=""0"" cellpadding=""3px"" "
  W "style=""position:relative"" "
 W ">",!
  ;
  W "<tr>"
  S WD=18 ;;I $$NOTEDIT(NOM) S WD=14
  W " <th width="""_WD_"%"">"_$$^%W1DICT("CODE")_"</th>",!
  W " <th width=""23%"">"_$$^%W1DICT("ITEMNAME")_"</th>",!
  ;
  I $$PRMSER D
  .W " <th>"_$$^%W1DICT("SERIAL")_"</th>",!
  I $$MLYPRT D
  .W " <th>"_$$^%W1DICT("EM")_"</th>",!
  ;
  I $$COLOR D
  .W " <th>"_$$^%W1DICT("COLOR")_"</th>",!
  I $$SIZE D
  .W " <th>"_$$^%W1DICT("SIZE")_"</th>",!
  ;
  I '$$^W4MLQNMH D
  .W " <th>"_$$^%W1DICT("PRICE")_"</th>",!
  .W " <th>"_$$^%W1DICT("QUANTITY")_"</th>",!
  ;
  I $$^W4MLQNMH D
  .W " <th>"_$$^%W1DICT("QUANTITY")_"</th>",!
  .W " <th>"_$$^%W1DICT("PRICE")_"</th>",!
  ;
  I '$$NODISCST D
  .W " <th>"_$$^%W1DICT("DISCPERCENT")_"</th>",!
  ;
  W " <th>"_$$^%W1DICT("BEFORETAX")_"</th>",!
  W " <th width=""8%"">"_$$^%W1DICT("AFTERTAX")_"</th>",!
  ;
  I $$CMNST^W4LKH D
  .W " <th>"_$$^%W1DICT("COMMENT")_"</th>",!
  ;
  W "</tr>",!
  ;
  S COLST=$$COLST(NOM)
  I COLST<5 S COLST=5
  ;
  S (SUMBF,SUMAF)=0
  ;
  I $G(NOM) F I=1:1:COLST+1 D LINE(NOM,I)
  ;
  I '$G(NOM) D
  .N I,I1,N1 S I=0,N1=""
  .N GLTMP D GLTMP
  .N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  I N S I=I+1,N1=N D LINE(0,N)
  .I I<5 F I1=I+1:1:5 S N1=N1+1 D LINE(0,N1)
  Q
 ;
 ;
ONKEYPRESS ;
 S ONKEYPRESS=" onKeyPress=""OnKeyPress(event,'"_I_"','"_NOM_"')"" "
 Q
 ;
READONLY(NOM)
 S NOM=$G(NOM)
 N TX S TX=""
 I $$NOTEDIT(NOM) S TX=" readonly=""readonly"" "
 ;
 S TX=TX_" style=""color:"_$S($$HBZ(NOM)!$$ITZ(NOM)!$$IHBZ(NOM):"red",1:"black")
 I $$NOTEDIT(NOM) S TX=TX_";background-color:#eaeaea"
 S TX=TX_""""
 Q TX
 ;
NOTEDIT(NOM) ;
 N NOTEDIT S NOTEDIT=$$IHBTM(NOM)
 N GLTMP,MAXLINE
 D GLTMP S MAXLINE=$O(@GLTMP@(99999),-1)
 I NOTEDIT,$G(I),I>MAXLINE Q 0
 Q NOTEDIT
 ;
 ;
LINE(NOM,I) ;
 N ONKEYPRESS D ONKEYPRESS
 ;
 W "<tr id=""trid"_I_""" >"
 N PRM S PRM=NOM_";"_I
 ;
 W "<td align=""center"">" W $$INPCODE(PRM) W "</td>",!
 ;
 W "<td align=""center"">"_$$INPNAME(PRM)_"</td>",!
 ;
 I $$PRMSER D
 .W " <td align=""center"">"_$$INPSERNUM(PRM)_"</td>",!
 ;
 I $$MLYPRT D
 .W " <td align=""center"" >"
 . W $$INPEM(PRM)
 .W "</td>",!
 ;
 I $$COLOR D
 .W " <td>"_$$INPCOLOR(PRM)_"</td>",!
 I $$SIZE D
 .W " <td>"_$$INPSIZE(PRM)_"</td>",!
 ;
 I '$$^W4MLQNMH D
 .W " <td align=""center"" >"_$$INPPRC(PRM)_"</td>",!
 .W " <td align=""center"" position:relative"">"_$$INPQN(PRM)_"</td>",!
 ;
 I $$^W4MLQNMH D
 .W " <td align=""center"" style=""position:relative"">"_$$INPQN(PRM)_"</td>",!
 .W " <td align=""center"" >"_$$INPPRC(PRM)_"</td>",!
 ;
 I '$$NODISCST D
 .W " <td align=""center"">"_$$INPDISC(PRM)_"</td>",!
 ;
 N BFTAX S BFTAX=$$INPBFTAX(PRM)
 D TDLTR W " id=""bft"_I_""">"_BFTAX_" "_$$SMBMTB_"</td>",!
 S SUMBF=SUMBF+BFTAX
 N AFTAX S AFTAX=$$INPAFTAX(PRM)
 D TDLTR W " id=""aft"_I_""">"_AFTAX_" "_$$SMBMTB_"</td>",!
 S SUMAF=SUMAF+AFTAX
 ;;W "PRM="_PRM_"  BFTAX="_BFTAX_"  AFTAX="_AFTAX_" SUMAF="_SUMAF_" <BR>",!
 ;
 I $$CMNST^W4LKH D
 .W " <td align=""center"" >"_$$INPCMNST(PRM)_"</td>",!
 W "</tr>",!
 Q
 ;
 ;
INPCODE(PRM)
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST S ST=""
 ;
 I '$$NOTEDIT(NOM) D
 .S ST=ST_"<img id=""delete"" src=""w4delete.jpg"" "
 .S ST=ST_"onClick=""Delete('trid"_I_"')"" >"
 ;
 N PREF,CD S PREF="",CD=$$CODE(NOM,I)
 S ST=ST_"&nbsp;<input type=""text"" id=""code"_I_""" "
 I $$NOTEDIT(NOM) D
 .S PREF="&nbsp;"
 .I $L(CD),'$$MLMAM^W4MLPRT(CD) S PREF="*"
 S ST=ST_"size=""8"" maxlength=""14"" value="""_PREF_CD_""" "
 S ST=ST_" onKeyUp=""OnKeyCode(event,'"_I_"','"_NOM_"',this)"" "
 S ST=ST_$$READONLY(NOM)
 ;
 I '$$NOTEDIT(NOM) D
 .N GLP S GLP=$$GLP
 .S ST=ST_" onChange=""Find('code"_I_"','code"_I_"','name"_I_"','"_GLP_"')"" >"
 .S ST=ST_"&nbsp;<img src=""w3filter.jpg"" onClick=""Find('code"_I_"','code"_I_"','name"_I_"','"_GLP_"')"" >"
 .S ST=ST_"&nbsp;<img src=""w4plus.jpg"" onClick=""Plus('"_NOM_"','"_I_"')"" "
 ;
 S ST=ST_" >"
 Q ST
 ;
 ;
PRKUP(STAM) ;
 ;;I $$ONEGLPAR^W3PRM!$$GETP^%W1PRM("PRKUP") Q 1
 I $G(%ARG("PRKUP")) Q 1
 I $$GETP^%W1PRM("PRKUP") Q 1
 Q 0
 ;
GLP(STAM) ;
 N GLP
 S GLP="PAR"
 I $$MLYPRT S GLP="MLPAR"
 Q GLP
 ;
INPNAME(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N NAME,DIRNAME
 S DIRNAME=$$DIRNAME
 S NAME=$$SHOWNAME($$NAME(NOM,I))
 N ST
 S ST="<input type=""text"" dir="""_DIRNAME_""" size=""36"" "
 S ST=ST_"id=""name"_I_""" maxlength=""40"" value="""_NAME_""" "
 S ST=ST_$G(ONKEYPRESS)_" "_$$READONLY(NOM)
 S ST=ST_"onChange=""OnChangeName('"_I_"')"" >"
 Q ST
 ;
INPSERNUM(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST
 S ST="<input type=""text"" dir=""LTR"" size=""10"" "
 S ST=ST_"id=""sernum"_I_""" maxlength=""14"" value="""_$$SERIAL(NOM,I)_""" "
 S ST=ST_$G(ONKEYPRESS)_" "_$$READONLY(NOM)
 S ST=ST_" onChange=""ChangeSum('"_I_"')"" >"
 Q ST
 ;
GLMLEM(STAM)
 Q $$^W4GL("MLMIDA")
 ;
INPEM(PRM)
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST S ST=""
 N VL S VL=+$$GET(NOM,I,7) S:'VL VL=1
 ;
 ;;I $$NOTEDIT(NOM) D  Q ST
 .N ZN S ZN=$G(@$$GLMLEM@(VL))
 .I ZN="" S ST="&nbsp;" Q
 .S ST=$$H2U^%L1FRM(ZN)
 ;
 S ST="<select id=""em"_I_""" "
 S ST=ST_" onChange=""OnChangeEm('"_I_"')"" "
 I $$NOTEDIT(NOM) S ST=ST_" disabled=""disabled"" "
 S ST=ST_">"
 ;
 I '$D(@$$^W4GL("MLMIDA")@(1)) S @$$GLMLEM@(1)="dcigi"
 ;
 N N S N="" F  S N=$O(@$$GLMLEM@(N)) Q:N=""  D
 .S ST=ST_"<option value="""_N_""" "_$S(N=VL:" selected=""selected"" ",1:"")_">"
 .;;S ST=ST_N_" "_$$H2U^%L1FRM($G(^(N)))_"</option>"
 .S ST=ST_$$H2U^%L1FRM($G(^(N)))_"</option>"
 ;
 S ST=ST_"</select>"
 Q ST
 ;
 ;
INPCOLOR(PRM)
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST S ST=""
 N VL S VL=+$$GET(NOM,I,9)
 ;
 I $$NOTEDIT(NOM) D  Q ST
 .N ZN S ZN=$G(@$$^W4GL("W4COLOR")@(VL))
 .I ZN="" S ST="&nbsp;" Q
 .S ST=$$H2U^%L1FRM(ZN)
 ;
 S ST="<select id=""color"_I_""" "
 ;;S ST=ST_" onChange=""ChangeSum('"_I_"')"" "
 S ST=ST_">"
 ;
 I '$D(@$$^W4GL("W4COLOR")@(1)) S @$$^W4GL("W4COLOR")@(1)="xegyi"
 ;
 S ST=ST_"<option value=""0"">"_$$^%W1DICT("CHOICECOLOR")_"</option>"
 N N S N="" F  S N=$O(@$$^W4GL("W4COLOR")@(N)) Q:N=""  D
 .S ST=ST_"<option "_$S(N=VL:" selected=""selected"" ",1:"")_" >"
 .S ST=ST_N_" "_$$H2U^%L1FRM($G(^(N)))_"</option>"
 ;
 S ST=ST_"</select>"
 Q ST
 ;
 ;
INPSIZE(PRM)
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST S ST=""
 N VL S VL=+$$GET(NOM,I,10)
 I $$NOTEDIT(NOM) D  Q ST
 .N ZN S ZN=$G(@$$^W4GL("W4SIZE")@(VL))
 .I ZN="" S ST="&nbsp;" Q
 .S ST=$$H2U^%L1FRM(ZN)
 ;
 S ST="<select id=""size"_I_""" "
 ;;S ST=ST_" onChange=""ChangeSum('"_I_"')"" "
 S ST=ST_">"
 ;
 S ST=ST_"<option value=""0"">"_$$^%W1DICT("CHOICESIZE")_"</option>"
 N N S N="" F  S N=$O(@$$^W4GL("W4SIZE")@(N)) Q:N=""  D
 .S ST=ST_"<option "_$S(N=VL:" selected=""selected"" ",1:"")_" >"
 .S ST=ST_N_" "_$$H2U^%L1FRM($G(^(N)))_"</option>"
 ;
 S ST=ST_"</select>"
 Q ST
 ;
 ;
INPPRC(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST
 S ST="<input type=""text"" "_$$LTR_" size=""4"" "
 S ST=ST_"id=""prc"_I_""" maxlength=""8"" onClick=""FocSel(this)"" "
 S ST=ST_"onKeyUp=""KeyUpRkv(event,'"_I_"')"" onChange=""OnChangePrice('"_I_"')"" "
 S ST=ST_$G(ONKEYPRESS) ;;_" "_$$READONLY(NOM)
 S ST=ST_"onBlur=""OnChangeSum(this)"" value="""_$$NUM($$PRC(NOM,I))_""">"
 Q ST
 ;
PRCCSR()
 I '$$ONEGLPAR^W3PRM Q 0
 Q +$G(@$$^W4GL("W3PRM")@("PRCCSR"))
 ;
INPQN(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST
 S ST="<input type=""text"" "_$$LTR_" size=""4"" id=""qn"_I_""" "
 S ST=ST_"maxlength=""7"" onClick=""FocSel(this)"" "
 I $$PRCCSR S ST=ST_"onFocus=""ShowPrcCSR(this)"" "
 S ST=ST_"onKeyUp=""KeyUpRkv(event,'"_I_"')"" onBlur=""OnChangeSum(this)"" "
 S ST=ST_$G(ONKEYPRESS)_" "_$$READONLY(NOM)
 S ST=ST_"value="""_$$NUM($$QN(NOM,I))_""">"
 Q ST
 ;
INPDISC(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST
 S ST="<input type=""text"" "_$$LTR_" align=""right"" size=""4"" "
 S ST=ST_"id=""disc"_I_""" maxlength=""6"" onClick=""FocSel(this)"" "
 S ST=ST_"onKeyUp=""KeyUpRkv(event,'"_I_"')"" onBlur=""DiscItem(this)"" "
 S ST=ST_$G(ONKEYPRESS)_" "_$$READONLY(NOM)
 S ST=ST_"value="""_$$NUM($$DISC(NOM,I))_""">"
 Q ST
 ;
INPBFTAX(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 Q $$NUM($$BFTAX(NOM,I))
 ;
INPAFTAX(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 Q $$NUM($$AFTAX(NOM,I))
 ;
INPCMNST(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N CMNT,DIRNAME
 S DIRNAME=$$DIRNAME
 S CMNT=$$SHOWCMNST($$CMNST(NOM,I))
 N ST
 S ST="<textarea dir="""_DIRNAME_""" cols=""30"" rows=""1"" "
 S ST=ST_"id=""cmnt"_I_""" maxlength=""60"" "
 S ST=ST_$G(ONKEYPRESS)_" "_$$READONLY(NOM)
 S ST=ST_" onChange=""OnChangeComment('"_I_"')"" >"_CMNT_"</textarea>"
 Q ST
 ;
 ;
SHOWTOT(NOM)
  W "<tr>"
  D SPACE
  S AHMAM=$$AHMAM(NOM)
  W "<td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
  ;
  I '$$INP D
  .D TDLTR W " id=""bftot""><b>"_$J(SHUMLD*100/(100+AHMAM),2,2)_" "_$$SMBMTB_"</b></td>"
  I $$INP D
  .D TDLTR W " id=""bftot""><b>"_$J(LMAM,2,2)_" "_$$SMBMTB_"</b></td>"
  ;
  D TDLTR W " id=""aftot""><b>"_$J(SHUMLD,2,2)_" "_$$SMBMTB_"</b></td>"
  ;
  W "</tr>",!
  ;
  W "<tr>"
   D SPACE
   W " <td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("AFTERTAX")_"&nbsp;</td>"
   D TDLTR W " id=""tot""><b>"_$J($G(SHUMLD),2,2)_" "_$$SMBMTB_"</b></td>"
   D LASTTD
  W "</tr>",!
  ;
  W "<tr>"
  D SPACE
  W "<td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("DISCPERCENT")_"&nbsp;"
   W "<input type=""text"" dir=""LTR"" onFocus=""FocSel(this)"" style="""_$$RED_""" id=""discprc"" size=""3"" maxlength=""6"" value="""_$$DISCPRC(NOM)_""" onKeyUp=""SumDoc(0)"" >"
   W "</td>"
   W "<td dir=""LTR"" align=""right"" id=""disca"" style="""_$$RED_""">"_DISCA_" "_$$SMBMTB_"</td>"
   D LASTTD
  W "</tr>",!
  ;
  W "<tr>"
  D SPACE
  W "<td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("DISCNIS")_"&nbsp;</td>",!
  W "<td dir=""LTR"" align=""right"">"
   W "<input type=""text"" dir=""LTR"" style="""_$$RED_""" onFocus=""FocSel(this)"" id=""discnis"" size=""6"" maxlength=""6"" value="""_$$DISCNIS(NOM)_""" onKeyUp=""SumDoc(0)"" >"
   W " "_$$SMBMTB
   W "</td>"
   D LASTTD
  W "</tr>",!
  ;
  W "<tr>"
  D SPACE
  W "<td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("DLVPAY")_"&nbsp;</td>"
  W "<td dir=""LTR"" align=""right"">"
   W "<input type=""text"" onFocus=""FocSel(this)"" "_$$LTR_" id=""dlvpay"" size=""6"" maxlength=""6"" style="""_$$NORED_""" value="""_$$DMSH(NOM)_""" onKeyUp=""SumDoc(0)"" >"
   W " "_$$SMBMTB
   W "</td>"
   D LASTTD
  W "</tr>",!
  ;
  I $$^W4NOIGUL D SHOWMAM
  I '$$^W4NOIGUL S IGUL=0
  ;
  W "<tr>"
   D SPACE
   W " <td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
   D TDLTR W " id=""total""><b>"_$J(SHUM-IGUL,2,2)_" "_$$SMBMTB_"</b></td>"
   D LASTTD
  W "</tr>",!
  ;
  I '$$^W4NOIGUL D
  .W "<tr>"
  . D SPACE
  . W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("IGUL")_"&nbsp;</td>"
  . D TDLTR W " id=""igul""><b>"_$J(IGUL,2,2)_" "_$$SMBMTB_"</b></td>"
  . D LASTTD
  .W "</tr>",!
  .;
  .D SHOWMAM
  .
  .W "<tr>" D SPACE
  . W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTALROUNDED")_"&nbsp;</td>"
  . D TDLTR W " id=""itot""><b>"_$J($J(SHUM,0,0),2,2)_" "_$$SMBMTB_"</b></td>"
  . D LASTTD
  .W "</tr>",!
  ;
 Q
 ;
 ;
LASTTD ;
 I '$$NOTEDIT(NOM) W "<td>&nbsp;</td>",!
 Q
 ;
SHOWMAM ;
 I $$INP Q
 S AHMAM=$$AHMAM(NOM)_"%"
 W "<tr>"
 D SPACE
 W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TAX",AHMAM)_"&nbsp;</td>"
  D TDLTR W " id=""tax""><b>"_$J($G(MAM),2,2)_" "_$$SMBMTB_"</b></td>"
  D LASTTD
 W "</tr>",!
 Q
 ;
GETLKH(NUMBER)
 I $$INP($G(NUMBER)) Q $$SPK
 Q $$GETP^%W1PRM("LKH")
 ;
SPK(STAM)
 N SPK S SPK=0
 I $G(%ARG("SPK")) S SPK=%ARG("SPK")
 I 'SPK S SPK=$$GETP^%W1PRM("SPK")
 I SPK["_" S SPK=$P(SPK,"_")
 Q SPK
 ;
GETDAT(STAM)
 Q $$SPA^%L1FRM($$GETP^%W1PRM("DAT"))
 ;
GETDOC(NOMDOC) ;
 S NOMDOC=$G(NOMDOC)
 N VD S VD=""
 ;
 I NOMDOC,$$GLOBNAME(NOMDOC)="W4DOC" D  I $L(VD) Q VD
 .I $D(@$$GL@(NOMDOC,"H")) S VD="HBW" Q
 .I $D(@$$GL@(NOMDOC,"TM")) S VD="TM" Q
 .I $D(@$$GL@(NOMDOC,"TMZ")) S VD="TMZ" Q
 .I $D(@$$GL@(NOMDOC,"TZ")) S VD="TZ" Q
 .I $D(@$$GL@(NOMDOC,"HMK")) S VD="HMK" Q
 .I $D(@$$GL@(NOMDOC,"HZMH")) S VD="HZMH" Q
 ;
 I NOMDOC,$$GLOBNAME(NOMDOC)="W4INP" Q $$DOC(NOMDOC)
 I NOMDOC,$$DOCNOM(NOMDOC)'="" Q $$DOCNOM(NOMDOC)
 ;
 I $G(%ARG("VD"))="HBZ" Q "TZ"
 I $G(%ARG("VD"))="HMKI" Q "HMK"
 I $L($G(%ARG("VD"))) Q %ARG("VD")
 I $L($G(%ARG("DOC"))) Q %ARG("DOC")
 I $$GETP^%W1PRM("VD")="HBZ" Q "TZ"
 I $$HZ^W4LHB Q "HZ"
 I $$TM^W4LHB Q "TM"
 I $$TMZ^W4LHB Q "TMZ"
 I $$HMKI^W4LHB Q "HMK"
 I $$GET^%W1PRM("VD")="ITZ" Q "ITZ"
 I $$GET^%W1PRM("VD")="IHZ" Q "IHZ"
 Q $$DOC(NOMDOC)
 ;
 ;
HZ(STAM) ;
 Q $$HZ^W4LHB
 ;
HZMH(STAM) ;
 Q $$HZMH^W4LHB
 ;
GETPRMAM(STAM)
 Q $$GET^%W1PRM("PRMAM")
 ;
PUTHD(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D GLTMP
 S ST=PRM
 S TZ=$P(ST,";")
 S LKH=$$GETLKH
 D PUT^%W3DEB("W4DOC-PUTHD","ST=ST & LKH=LKH")
 ;
 I TZ,LKH D
 .I $$INP D PUT^W4SPK(LKH,TZ,"TZ") Q
 .D PUT^W4L(LKH,TZ,"TZ")
 ;
 S DISCPRC=$P(ST,";",2)
 S DISCNIS=$P(ST,";",3)
 S DMSH=$P(ST,";",4)
 S HRA=$$CNWEB^%L1FRM($P(ST,";",5))
 S HRA=$$INVH^%L1FRM(HRA)
 S MTB=$P(ST,";",6)
 ;
 S $P(@GLTMP,"\",9)=$TR(HRA,"\*","/X")
 S $P(@GLTMP,"\",12)=DISCPRC
 S $P(@GLTMP,"\",13)=DISCNIS
 S $P(@GLTMP,"\",14)=DMSH
 S $P(@GLTMP,"\",15)=TZ
 S $P(@GLTMP,"\",18)=MTB
 Q
 ;
PUT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D GLTMP
 S ST=PRM
 S SH=$P(ST,";") Q:'SH
 S CD=$TR($$CNWEB^%L1FRM($P(ST,";",2)),"\","/")
 S NAME=$$CNWEB^%L1FRM($P(ST,";",3))
 I $$DIRNAME="RTL" S NAME=$$INVH^%L1FRM(NAME)
 S PRC=+$P(ST,";",4)
 S QN=+$P(ST,";",5)
 S DISC=+$P(ST,";",6)
 S SERNUM=$TR($P(ST,";",7),"\","/")
 S EM=$TR($P(ST,";",8),"\","/")
 S COLOR=$TR($P(ST,";",9),"\","/")
 S SIZE=$TR($P(ST,";",10),"\","/")
 S CMNST=$$CNWEB^%L1FRM($TR($P(ST,";",11),"\","/"))
 I $$DIRNAME="RTL" S CMNST=$$INVH^%L1FRM(CMNST)
 S EM=$$RKVG(EM)
 ;
 S @GLTMP@(SH)=CD_"\"_$TR(NAME,"\","/")_"\"_PRC_"\"_QN_"\"_DISC_"\\"_$$SPA^%L1FRM(EM)
 S $P(@GLTMP@(SH),"\",8)=SERNUM
 S COLOR=$$RKVG(COLOR)
 S SIZE=$$RKVG(SIZE)
 ;
 S $P(@GLTMP@(SH),"\",9)=COLOR
 S $P(@GLTMP@(SH),"\",10)=SIZE
 S $P(@GLTMP@(SH),"\",11)=CMNST
 Q
 ;
 ;
RKVG(RKV)
 D
 .I RKV?1N.N.E S RKV=$P(RKV," ")_" "_$$INVH^%L1FRM($P(RKV," ",2,20)) Q
 .S RKV=$$INVH^%L1FRM(RKV)
 Q RKV
 ;
 ;
SUBMIT(PRM,PR) ; -- SAVE NEW
 N (JB,%ARG,%REM,PRM,PR)
 ;
 D GLTMP
 S TMP=($G(PR)="TMP")
 D PUT^%W3DEB("W4DOC-SUBMIT","PRM=PRM & PR=PR & TMP=TMP")
 ;
 S NOM=$P(PRM,";",1)
 I NOM="KUP" D
 .S NOM=$O(@$$^W4GL("W4TMKUP"))+1
 .S @$$^W4GL("W4TMKUP")=NOM
 ;
 S ORD=$P(PRM,";",2)
 S PRMAM=0
 I '$$INP S PRMAM=$P(PRM,";",3)
 S TZ=$P(PRM,";",4)
 ;
 S HRA=$P(PRM,";",5)
 S HRA=$$CNWEB^%L1FRM(HRA)
 S PRV=$P(HRA,"~",2)
 S HRA=$P(HRA,"~")
 S HRA=$$INVH^%L1FRM(HRA)
 ;
 S DISCPRC=$P(PRM,";",6)
 S DISCNIS=$P(PRM,";",7)
 S DMSH=$P(PRM,";",8)
 S MTB=$P(PRM,";",9)
 ;
 S ERUADATE=$P(PRM,";",10)
 S ERUATIME=$P(PRM,";",11)
 S GUESTS=$P(PRM,";",12)
 S MAZMIN=$$INVH^%L1FRM($P(PRM,";",13))
 S PELEMAZMIN=$P(PRM,";",14)
 ;
 S COLST=$$COLST(NOM)
 S SHUM=$P(PRM,";",15)
 S DATI=$P(PRM,";",16)
 S DATP=$P(PRM,";",17)
 ;
 S LKH=$$LKH(NOM)
 S DAT=$$DAT(NOM)
 S LKH1=$$LKHNAME(NOM)
 S KTV=$$KTV(NOM)
 ;
 I '$L(TZ),$$GETDOC(NOM)="HBW",$$PRMTZMAM,SHUM'<$$PRMTZMAM Q "NOTTZ"
 I TZ?1N.N,TZ,'$$^W4TZ(TZ) Q "ERRTZ"
 I '$$INP,'$$TZ^W4L(LKH),TZ D PUT^W4L(LKH,TZ,"TZ")
 ;
 I PRMAM="",'$$INP S PRMAM=$$GETPRMAM
 ;
SBMTV ;
 N GL S GL=$$GL
 S NMBDOC=0
 ;
 I 'TMP D
 .I 'NOM S NMBDOC=$$LASTNOM+1 ; --- IF NEW
 .
 .I $G(NOM) D
 ..N DATOLD,DT,VDOC
 ..S DATOLD=$$DAT(NOM) D PUT^%W3DEB("W4DOC-SUBMIT","DATOLD=DATOLD&NOM=NOM")
 ..D
 ...S DT=$$^%L1DC(DATOLD,3)
 ...S VDOC=$$DOC(NOM)
 ...
 ...I $$INP(NOM) D  ; ----- DELETE PREVIOUS VERSION OF DOCUMENT
 ....D KILL^W4INPDIR(DT,LKH,VDOC,+NOM)
 ....I VDOC="IHZ"!(NOM["IHZ") Q
 ....I VDOC="IHBZ"!(NOM["IHBZ"),$D(@$$^W4GL("W4INP")@($$SPK,"IHBZ",+NOM,"ITZ")) Q
 ....I VDOC="IHB"!(NOM["IHB"&(NOM'["IHBZ")),$D(@$$^W4GL("W4INP")@($$SPK,"IHB",+NOM,"ITM")) Q
 ....D ^W4SETMLY(DT,VDOC,LKH,+NOM,-1)
 ..
 ..;;I $$HZ(NOM) D  ; ----- DELETE PREVIOUS VERSION OF DOCUMENT
 ...N NUMBER S NUMBER=+$$GETP^%W1PRM("NUMBER")
 ...S @$$^W4GL("W4ORD")@(+NOM,"NUMBER")=NUMBER
 ...D KILL^W4ORDD(LKH,+NUMBER)
 ..
 ..S NMBDOC=NOM
 .
 .N GL0 S GL0=$E(GL,1,$L(GL)-1)
 .N I F I=1:1 Q:'$D(@GL@(NMBDOC,I))  K @GL@(NMBDOC,I) D
 ..D ^%S2GLSV(GL0_","""_NMBDOC_""","_I_")",$$^W4FGIB,"K")
 ;
 S (SSUMBF,SSUMAF)=0
 S AHMAM=$$AHMAM(0)
 ;
 ; --------------------- SAVING -----------------------------
 N AHMAM1,INP S INP=$$INP
 N N,I,SQN S N="",I=0,SQN=0 F  S N=$O(@GLTMP@(N)) Q:N=""  I N D
 .N ST S ST=$G(^(N))
 .N QN,PRC,DISC,NAME,CD
 .S CD=$$CODE(0,N)
 .S QN=$$QN(0,N),PRC=$$PRC(0,N),DISC=$$DISC(0,N),NAME=$$NAME(0,N)
 .S MAMCD=$$MAM^W4DMAM(CD)
 .I 'QN,'PRC,'DISC,$L(NAME)=0 Q
 .S SQN=SQN+QN
 .S AHMAM1=$S(MAMCD:AHMAM,1:0)
 .
 .I 'TMP S I=I+1,@GL@(NMBDOC,I)=$G(@GLTMP@(N)) ; --- !!!!!!-- SAVING --!!!!!!!!!
 .
 .I '$$INP,PRMAM D
 ..S SUMAF=$J(QN*PRC*(100-DISC)*.01,2,2)
 ..S SUMBF=$J(SUMAF*100/(100+AHMAM1),2,2)
 .
 .I 'PRMAM!$$INP D
 ..S SUMBF=$J(QN*PRC*(100-DISC)*.01,2,2)
 ..S SUMAF=$J(SUMBF*(100+AHMAM1)*.01,2,2)
 .
 .S SSUMBF=SSUMBF+SUMBF
 .S SSUMAF=SSUMAF+SUMAF
 ;
 N BELONG
 I $G(ORD),ORD'["HZMH" S BELONG=$$BELONG($$^W4ORDD(LKH,ORD),$$DOC(NOM),NMBDOC) I BELONG Q "ORDBELONG2DOC;"_BELONG
 I $G(ORD),ORD["HZMH" S BELONG=$$BELONG(ORD,$$DOC(NOM),NMBDOC) I BELONG Q "ORDBELONG2DOC;"_BELONG
 ;
 I $G(ORD) D SETORD
 ;
 S SUMTD=(SSUMAF*(100-DISCPRC)*.01)-DISCNIS+DMSH
 I 'SQN,'SSUMAF,'SUMTD Q "NODATA!"
 ;
 S IGUL=0
 I '$$^W4NOIGUL D
 .S IGUL=$J($J(SUMTD,0,0)-$J(SUMTD,2,2),2,2)
 .S SUMTD=$J($J(SUMTD,0,0),2,2)
 ;
 ;;S MAM=(SSUMAF-SSUMBF)+((SUMTD-SSUMAF)*AHMAM/(100+AHMAM))
 S MAM=(SSUMAF-SSUMBF)
 ;;W "SSUMAF="_SSUMAF_"  SSUMBF="_SSUMBF_"  SUMTD="_SUMTD,!
 I SSUMAF S MAM=$J(MAM*SUMTD/SSUMAF,2,2)
 ;
 S MAM=$J(MAM,2,2)
 ;
 D PUT^%W3DEB("W4DOC-SUBMIT","SSUMBF=SSUMBF & SSUMAF=SSUMAF & SUMTD=SUMTD & IGUL=IGUL & MAM=MAM")
 ;
 I 'TMP L +@GL@(NMBDOC):1
 ;
 N STHD
 I $$INP S DAT=DATI
 S STHD=LKH_"\"_$TR(LKH1,"\","/")_"\"_$TR(KTV,"\","/")_"\"_DAT_"\"_AHMAM_"\"_SUMTD_"\"_MAM_"\"_$ZD($H,"DD.MM.YY  24:60")_"\"_$TR(HRA,"\","/")_"\"_IGUL_"\"_PRMAM_"\"_DISCPRC_"\"_DISCNIS_"\"_DMSH_"\"_$TR(TZ,"\","/")_"\"_PRV
 ;
 N VDOC S VDOC=$$GETDOC(NOM)
 ;
 I $$INP D
 .I $G(DATP) S $P(STHD,"\",17)=DATP
 .N STHD0 I $G(NMBDOC) S STHD0=$G(@GL@(NMBDOC))
 .S $P(STHD,"\",19)=$P(STHD0,"\",19)
 .S $P(STHD,"\",20)=$P(STHD0,"\",20)
 .
 .I VDOC="IHB"!(VDOC="IHBZ") D SETITRA^W4SPK(LKH,SUMTD)
 ;
 S $P(STHD,"\",18)=MTB
 S $P(STHD,"\",21)=$$PRKUP
 ;
 S $P(STHD,"\",22)=ERUADATE
 S $P(STHD,"\",23)=ERUATIME
 S $P(STHD,"\",24)=GUESTS
 S $P(STHD,"\",25)=MAZMIN
 S $P(STHD,"\",26)=PELEMAZMIN
 ;
 D PUT^%W3DEB("W4DOC-SUBMIT","STHD=STHD&NMBDOC=NMBDOC")
 ;
 I 'TMP D  ; -------- SAVING
 .S @GL@(NMBDOC)=STHD
 .
 .I VDOC="IHB"!(VDOC="IHBZ"),$D(@GLTMP@("ITM"))>9!($D(@GLTMP@("ITZ"))>9) D
 ..N VDTM,VDTM1,TM1 F VDTM="ITM" D
 ..N TM S TM="" F  S TM=$O(@GLTMP@(VDTM,TM)) Q:TM=""  D
 ...S VDTM1=VDTM,TM1=TM I TM<0 S VDTM1="ITZ",TM1=-TM
 ...I VDOC="IHBZ" S VDTM1="ITZ"
 ...K @$$^W4GL("W4FREEDOC")@(LKH,VDTM1,TM1) ; LKH=SPK
 ...S @GL@(NMBDOC,"ITM",TM)=""
 ...I $L(VDOC) S @$$^W4GL("W4INP")@(LKH,VDTM1,TM1,VDOC)=NMBDOC
 .
 .K @GLTMP ; ---------- DELETE !
 ;
 I TMP S @GLTMP=STHD
 ;
 S NOMHSB=0
 N DT S DT=$$^%L1DC(DAT,3)
 ;
 I 'TMP D
 .I VDOC="HBW" D SVHBW Q
 .
 .I $$HBZ D SVHBZ Q
 .
 .I VDOC="TM"!(VDOC="TMZ") D SVTM Q
 .
 .I VDOC="HZMH",'NOM D SVHZMH Q
 .I VDOC="HZMH" S NOMHSB=+$$GETP^%W1PRM("NUMBER")
 .
 .I VDOC="HZ" D
 ..S @GL@(NMBDOC,"MKR")=$H
 ..N NUMBER S NUMBER=+$$GETP^%W1PRM("NUMBER")
 ..S NOMHSB=NUMBER
 ..D SET^W4ORDD(LKH,NUMBER,NMBDOC)
 ;
 I 'TMP,$$INP D
 .S NOMHSB=NMBDOC
 .D SET^W4INPDIR(DT,LKH,VDOC,NMBDOC)
 ;
 I 'TMP,VDOC'="HZMH",VDOC'="HZ" D
 .D PUT^%W3DEB("W4DOC-SUBMIT-SETMLY","DT=DT&VDOC=VDOC&LKH=LKH&NMBDOC=NMBDOC")
 .N VD S VD=$S($$INP:VDOC,1:"OUT")
 .D ^W4SETMLY(DT,VD,LKH,NMBDOC)
 ;
 L  ;
SUBMITE ;
 K @$$^W4MAIN("VRM")
 Q NOMHSB_$S($$HBZ:"Z",VDOC="TM":"T",VDOC="TMZ":"TMZ",VDOC="HZ":"HZ",VDOC="ITM":"ITM",VDOC="IHB":"IHB",VDOC="ITZ":"ITZ",VDOC="IHZ":"IHZ",VDOC="IHBZ":"IHBZ",VDOC="HZMH":"HZMH",1:"")
 ;
 ;
SETORD ;
 I $D(@GL@(NMBDOC))=11 S @GL@(NMBDOC,"ORD")=ORD
 ;
 I $$INP,$D(@$$^W4GL("W4INP")@($$SPK,"IHZ",ORD,1)) D  Q
 .N DOC S DOC=$$DOC(NMBDOC) Q:DOC=""
 .S @$$^W4GL("W4INP")@($$SPK,"IHZ",ORD,DOC)=NMBDOC
 ;
 I '$$INP D
 .N LKH S LKH=$$GETP^%W1PRM("LKH") Q:LKH=""
 .
 .I ORD'["HZMH" D
 ..N NOMORD S NOMORD=$$^W4ORDD(LKH,ORD) Q:'NOMORD
 ..I $D(@$$^W4GL("W4ORD")@(NOMORD,1)) D
 ...S $P(@$$^W4GL("W4ORD")@(NOMORD),"\",20)=NMBDOC
 .
 .I ORD["HZMH" D
 ..N ORDN S ORDN=+ORD
 ..N NOMORD S NOMORD=$G(@$$^W4GL("W4DIR")@("HZMH",ORDN)) Q:'NOMORD
 ..S $P(@$$^W4GL("W4DOC")@(NOMORD),"\",20)=NMBDOC
 Q
 ;
 ;
SVDOC(VD,NMBDOC) ;
 S NOMHSB=$$^W4NEWNMB(VD)
 ;
 L +@GL@(NMBDOC):1
 S @GL@(NMBDOC,VD)=NOMHSB
 S @GL@(NMBDOC,VD,"MKR")=$H
 D ^%S2GLSV(GL_"("""_NMBDOC_""","""_VD_""")",$$^W4FGIB)
 L -@GL@(NMBDOC)
 ;
 L +@$$^W4GL("W4DIR")@(VD,NOMHSB):1
 S @$$^W4GL("W4DIR")@(VD,NOMHSB)=NMBDOC
 L -@$$^W4GL("W4DIR")@(VD,NOMHSB)
 ;
 N VD1 S VD1=VD I $$HBZ S VD1=VD_"Z"
 D ^%S2GLSV($$^W4GL("W4DIR")_"("""_VD1_""","_NOMHSB_")",$$^W4FGIB)
 D W4DIRD(DT,NMBDOC)
 Q
 ;
 ;
SVHBW ;-- INPUT: NMBDOC,DT,LKH,DAT,SUMTD
 N VDOC S VDOC="H"
 D SVDOC(VDOC,NMBDOC)
 D ^W4HSBSV(NOMHSB,LKH,"W"_NMBDOC,$$^%L1DC(DAT,3),SUMTD,"H","0H")
 D PUT^%W1PRM("MKRYD",NOMHSB_$$GETDOC)
 Q
 ;
SVHBZ ;-- INPUT: NMBDOC,LKH,DAT,SUMTD
 N VD S VD=$$GETDOC
 D HBMIN(NMBDOC)
 D SVDOC(VD,NMBDOC)
 D ^W4HSBSV(NOMHSB,LKH,"W"_NMBDOC,$$^%L1DC(DAT,3),SUMTD,VD,"0D")
 D PUT^%W1PRM("MKRYD",NOMHSB_VD)
 Q
 ;
SVTM ;-- INPUT: NMBDOC,LKH,DAT,SUMTD
 N VD S VD=VDOC
 D SVDOC(VD,NMBDOC)
 D ^W4HSBSV(NOMHSB,LKH,"W"_NMBDOC,$$^%L1DC(DAT,3),SUMTD,VD,"0H")
 ;
 I VDOC="TM" D
 .N NOMDOC S NOMDOC=$$^W4NOMTD(NOMHSB,VDOC)
 .L +@$$^W4GL("P1HL3")@(LKH,NOMDOC):1
 .L +@$$^W4GL("P1HL1")@(LKH,NOMDOC):1
 .L +@$$^W4GL("P1HL1I")@(NOMDOC):1
 .S @$$^W4GL("P1HL3")@(LKH,NOMDOC)=$$^%L1DC(DAT,3)_"*"_SUMTD_"*"_DAT_"*"_$ZD($H,"24:60")_"**"_$TR(LKH1,"\*","/X")_"*"_AHMAM_"*"_MAM
 .S @$$^W4GL("P1HL1")@(LKH,NOMDOC)=@$$^W4GL("P1HL3")@(LKH,NOMDOC)
 .S @$$^W4GL("P1HL1I")@(NOMDOC,LKH)=""
 .D ^%S2GLSV($$^W4GL("W4DIR")_"("""_VD_""","_NOMHSB_")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL3")_"("""_LKH_""","""_NOMDOC_""")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL1")_"("""_LKH_""","""_NOMDOC_""")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL1I")_"("""_NOMDOC_""")",$$^W4FGIB)
 ;
 I VDOC="TMZ" D
 .N NOMDOC S NOMDOC=$$^W4NOMTD(NOMHSB,VDOC)
 .L +@$$^W4GL("P1HL4")@(LKH,NOMDOC):1
 .L +@$$^W4GL("P1HL1")@(LKH,NOMDOC):1
 .L +@$$^W4GL("P1HL1I")@(NOMDOC):1
 .S @$$^W4GL("P1HL4")@(LKH,NOMDOC)=$$^%L1DC(DAT,3)_"*"_-SUMTD_"*"_DAT_"*"_$ZD($H,"24:60")_"**"_$TR(LKH1,"\*","/X")_"*"_AHMAM_"*"_-MAM
 .S @$$^W4GL("P1HL1")@(LKH,NOMDOC)=@$$^W4GL("P1HL4")@(LKH,NOMDOC)
 .S @$$^W4GL("P1HL1I")@(NOMDOC,LKH)=""
 .D ^%S2GLSV($$^W4GL("W4DIR")_"("""_VD_""","_NOMHSB_")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL4")_"("""_LKH_""","""_NOMDOC_""")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL1")_"("""_LKH_""","""_NOMDOC_""")",$$^W4FGIB)
 .D ^%S2GLSV($$^W4GL("P1HL1I")_"("""_NOMDOC_""")",$$^W4FGIB)
 ;
 D PUT^%W1PRM("MKRYD",NOMHSB_$$GETDOC)
 Q
 ;
 ;
SVHZMH ;
 N VD S VD="HZMH"
 D SVDOC(VD,NMBDOC)
 D PUT^%W1PRM("MKRYD",NOMHSB_VD)
 Q
 ;
PUTHMK(STAM) ;
 N GL,GLTMP,NMBDOC,NOMHSB
 S GL=$$GL
 D GLTMP
 S NMBDOC=$$LASTNOM+1
 N VD S VD="HMK"
 ;
 N N,I S N="",I=0 F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .N ST S ST=$G(^(N))
 .S I=I+1,@GL@(NMBDOC,I)=@GLTMP@(N)
 ;
 S @GL@(NMBDOC)=$G(@GLTMP)
 ;
 S NOMHSB=$$^W4NEWNMB(VD)
 ;
 I $$GETP^%W1PRM("ELPOS") D
 .L +@$$^W4GL("P1HB")@(NOMHSB):1
 .N DT S DT=+$H
 .S @$$^W4GL("P1HB")@(NOMHSB)="W"_NMBDOC_"\"_DT_"\"_$H
 .S @$$^W4GL("P1HBI")@(DT,NOMHSB)=$H
 .L  ;
 ;
 S @GL@(NMBDOC,VD)=NOMHSB
 S @GL@(NMBDOC,VD,"MKR")=$H
 ;
 D ^%S2GLSV(GL_"("_+NMBDOC_")",$$^W4FGIB)
 ;
 L +@$$^W4GL("W4DIR")@(VD,NOMHSB):1
 S @$$^W4GL("W4DIR")@(VD,NOMHSB)=NMBDOC
 L -@$$^W4GL("W4DIR")@(VD,NOMHSB)
 D ^%S2GLSV($$^W4GL("W4DIR")_"("""_VD_""","""_NOMHSB_""")",$$^W4FGIB)
 ;
 D W4DIRD(+$H,NMBDOC)
 ;
 N LKH,DAT,SUMTD
 S LKH=$$LKH(NMBDOC)
 S DAT=$$DAT(NMBDOC)
 S SUMTD=$$SUMTD(NMBDOC)
 D ^W4HSBSV(NOMHSB,LKH,"W"_NMBDOC,$$^%L1DC(DAT,3),SUMTD,VD,"0")
 ;
 N DT S DT=$$^%L1DC(DAT,3)
 D PUT^%W3DEB("W4DOC-SUBMIT-PUTHMK","DT=DT&VDOC=VDOC&LKH=LKH&NMBDOC=NMBDOC")
 N VD S VD=$S($$INP:"VDOC",1:"OUT")
 D ^W4SETMLY(DT,VD,LKH,NMBDOC)
 ;
 D PUT^%W1PRM("MKRYD",NOMHSB_VD)
 Q NMBDOC_";"_NOMHSB
 ;
 ;
GL(NUMBER) ;
 I '$$INP($G(NUMBER)) Q $$^W4GL($$GLOBNAME($G(NUMBER)))
 Q $$^W4GL($$GLOBNAME($G(NUMBER)))_"("""_$$GETLKH($G(NUMBER))_""","""_$$DOC($G(NUMBER))_""")"
 ;
GLOBNAME(NUMBER)
 I $$INP($G(NUMBER)) Q "W4INP"
 I $$DOC(NUMBER)="HZ" Q "W4ORD"
 Q "W4DOC"
 ;
GLTMP ;
 S GLTMP=$$^W4MAIN("TMPHBK")
 Q
 ;
GLHR ;
 S GLHR=$$GL_"(NMBDOC,""CMNT"")"
 Q
 ;
 ;
GET(NOM,SH,NRZ)
 N GL,GLTMP
 S GL=$$GL
 D GLTMP
 N VL
 ;
 I $$GETTMP(NOM) D  Q VL
 .N GLTMP D GLTMP
 .S VL=$P($G(@GLTMP@(SH)),"\",NRZ)
 ;
 S VL=$P($G(@GL@(NOM,SH)),"\",NRZ)
 Q VL
 ;
 ;
CODE(NOM,SH) ;
 Q $TR($$GET(NOM,SH,1),"*?","")
 ;
NAME(NOM,SH) ;
 Q $$GET(NOM,SH,2)
 ;
PRC(NOM,SH) ;
 Q $J($$GET(NOM,SH,3),2,2)
 ;
QN1(NOM,SH) ;
 Q $$GET(NOM,SH,4)
 ;
DISC(NOM,SH) ;
 Q $$GET(NOM,SH,5)
 ;
EM(NOM,SH) ;
 Q $$GET(NOM,SH,7)
 ;
SERIAL(NOM,SH) ;
 Q $$GET(NOM,SH,8)
 ;
CLR(NOM,SH) ;
 Q $$GET(NOM,SH,9)
 ;
SZ(NOM,SH) ;
 Q $$GET(NOM,SH,10)
 ;
CMNST(NOM,SH) ;
 Q $$GET(NOM,SH,11)
 ;
QN(NOM,SH) ;
 N QN
 S QN=$$QN1(NOM,SH)
 I $$HBZ(NOM),$G(NOM) S QN=-QN
 Q QN
 ;
BFTAX(NOM,SH) ;
 I '$$QN(NOM,SH)!'$$PRC(NOM,SH) Q "&nbsp;"
 N CD S CD=$$CODE(NOM,SH)
 I $$PRMAM(NOM) Q $J($$SUMST(NOM,SH)*100/(100+$$AHMAMP(NOM,CD)),2,2)
 Q $J($$SUMST(NOM,SH),2,2)
 ;
 ;
AFTAX(NOM,SH) ;
 I '$$QN(NOM,SH)!'$$PRC(NOM,SH) Q "&nbsp;"
 ;
 N CD S CD=$$CODE(NOM,SH)
 I '$$PRMAM(NOM) Q $J($$SUMST(NOM,SH)*(100+$$AHMAMP(NOM,CD))*.01,2,2)
 Q $J($$SUMST(NOM,SH),2,2)
 ;
 ;
SUMST(NOM,SH)
 Q $J($$QN(NOM,SH)*$$PRC(NOM,SH)*(100-$$DISC(NOM,SH))*.01,2,2)
 ;
LASTNOM(STAM)
 Q $O(@GL@(999999),-1)
 ;
LKH(NOM) ;
 S NOM=$G(NOM)
 I 'NOM!$$INP Q $$GETLKH(NOM)
 N LKH S LKH=$P($G(@$$GL@(NOM)),"\",1)
 I LKH="" Q $$GETLKH(NOM)
 Q LKH
 ;
LKHNAME(NOM) ;
 N LKH S LKH=$$LKH(NOM)
 I '$G(NOM),$$INP Q $$NAME^W4SPK(LKH)
 I '$G(NOM),'$$INP Q $$LKH^W4L(LKH)
 N LKHNAME S LKHNAME=$P($G(@$$GL@(NOM)),"\",2)
 I $$INP,LKHNAME="" Q $$NAME^W4SPK(LKH)
 Q LKHNAME
 ;
KTV(NOM) ;
 N LKH S LKH=$$LKH(NOM)
 I '$G(NOM),$$INP Q $$KTVMM^W4SPK(LKH)
 I '$G(NOM),'$$INP Q $$KTVMM^W4L(LKH)
 N KTV S KTV=$P($G(@$$GL@(NOM)),"\",3)
 I $$INP,KTV=""  Q $$KTVMM^W4SPK(LKH)
 Q KTV
 ;
DAT(NOM) ;
 I $$IHBTM(NOM),$G(%ARG("DAT")) Q $$^%L1DC($G(%ARG("DAT")),".")
 I '$G(NOM) Q $$GETDAT
 N DAT
 N GLOB S GLOB=$$GL
 D PUT^%W3DEB("W4DOC-DAT","GLOB=GLOB & NOM=NOM")
 S DAT=$$SPA^%L1FRM($P($G(@GLOB@(NOM)),"\",4))
 I DAT="",$$INP Q $$GETDAT
 Q DAT
 ;
AHMAM(NOM) ;
 I '$G(NOM) Q $G(@$$^W4PRM@("MAM"))
 N AHMAM S AHMAM=$P($G(@$$GL@(NOM)),"\",5)
 I AHMAM="" Q $G(@$$^W4PRM@("MAM"))
 Q AHMAM
 ;
AHMAMP(NOM,CD) ;
 I $$INP,'$$MLMAM^W4MLPRT(CD) Q 0
 Q $$AHMAM($G(NOM))
 ;
SUMTD(NOM) ;
 N SUMTD D GLTMP
 ;;I '$G(NOM) Q ""
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",6)
 S SUMTD=$P($G(@$$GL@(NOM)),"\",6)
 ;
 I $$HBZ(NOM),$G(NOM) S SUMTD=-SUMTD
 Q SUMTD
 ;
MAM(NOM) ;
 N MAM D GLTMP
 ;;I '$G(NOM) Q ""
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",7)
 S MAM=$P($G(@$$GL@(NOM)),"\",7)
 I NOM,$$HBZ(NOM) S MAM=-MAM
 Q MAM
 ;
KMAM(NOM) ;
 N AHMAM S AHMAM=$$AHMAM(NOM)
 N SUM S SUM=$$SUMTD(NOM)
 N MAM S MAM=$$MAM(NOM)
 N AHR S AHR=""
 I SUM'>MAM Q AHR
 S AHR=MAM*100/(SUM-MAM)
 I 'AHMAM Q 0
 Q $J(AHR/AHMAM,4,4)
 ;
ISSUE(NOM) ;
 I '$G(NOM) Q $ZD($H,"DD.MM.YY")
 Q $P($G(@$$GL@(NOM)),"\",8)
 ;
CMNT(NOM) ;
 N GLTMP D GLTMP
 I $$GETTMP(NOM) Q $$H2U^%L1FRM($P($G(@GLTMP),"\",9))
 Q $$H2U^%L1FRM($P($G(@$$GL@(NOM)),"\",9))
 ;
PRV(NOM) ;
 N GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",16)
 Q $P($G(@$$GL@(NOM)),"\",16)
 ;
IGUL(NOM) ;
 I '$G(NOM) Q ""
 D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",10)
 S IGUL=$P($G(@$$GL@(NOM)),"\",10)
 I $G(NOM),$$HBZ(NOM) S IGUL=-IGUL
 Q IGUL
 ;
PRMAM(NOM) ;
 I $$INP Q 0
 I '$G(NOM) Q $S($G(%ARG("PRMAM"))="":$$PRMAM^W4LKH,1:$G(%ARG("PRMAM")))
 Q $P($G(@$$GL@(NOM)),"\",11)
 ;
DISCPRC(NOM) ;
 N AHTMP,GLTMP
 D GLTMP
 S AHTMP=$P($G(@GLTMP),"\",12)
 I '$$INP,AHTMP="",$$AH^W4L($$LKH(NOM)) S AHTMP=$$AH^W4L($$LKH(NOM))
 I $$GETTMP(NOM) Q AHTMP
 Q $P($G(@$$GL@(NOM)),"\",12)
 ;
DISCNIS(NOM) ;
 S NOM=$G(NOM)
 N GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",13)
 N DISCNIS
 S DISCNIS=$P($G(@$$GL@(NOM)),"\",13)
 I $G(NOM),$$HBZ(NOM) S DISCNIS=-DISCNIS
 Q DISCNIS
 ;
DMSH(NOM) ;
 S NOM=$G(NOM)
 N GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",14)
 N DMSH
 S DMSH=$P($G(@$$GL@(NOM)),"\",14)
 I $G(NOM),$$HBZ(NOM) S DMSH=-DMSH
 Q DMSH
 ;
TZ(NOM) ;
 N TZ N GLTMP D GLTMP
 I '$G(NOM),$G(%ARG("LKH")) D  Q TZ
 .S TZ=$$TZ^W4L(%ARG("LKH"))
 I '$G(NOM),$G(%ARG("SPK")) D  Q TZ
 .S TZ=$$TZ^W4SPK(%ARG("SPK"))
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",15)
 Q $P($G(@$$GL@(NOM)),"\",15)
 ;
MTB(NOM) ;
 S NOM=$G(NOM)
 N GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",18)
 N MTB
 S MTB=$P($G(@$$GL@(NOM)),"\",18)
 Q MTB
 ;
PRKUPDOC(NOM) ;
 S NOM=$G(NOM)
 N GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",21)
 N PRKUP
 S PRKUP=$P($G(@$$GL@(NOM)),"\",21)
 Q PRKUP
 ;
GUESTS(NOM) ;
 S NOM=$G(NOM)
 N GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",24)
 N GUESTS
 S GUESTS=$P($G(@$$GL@(NOM)),"\",24)
 Q GUESTS
 ;
MAZMIN(NOM) ;
 S NOM=$G(NOM)
 N GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",25)
 N MAZMIN
 S MAZMIN=$P($G(@$$GL@(NOM)),"\",25)
 Q MAZMIN
 ;
PELEMAZMIN(NOM) ;
 S NOM=$G(NOM)
 N GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",26)
 N PELEMAZMIN
 S PELEMAZMIN=$P($G(@$$GL@(NOM)),"\",26)
 Q PELEMAZMIN
 ;
HRA(NOM) ;
 N HRA,GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",9)
 Q $P($G(@$$GL@(NOM)),"\",9)
 ;
ERUADATE(NOM) ;
 N HRA,GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",22)
 Q $P($G(@$$GL@(NOM)),"\",22)
 ;
ERUATIME(NOM) ;
 N HRA,GLTMP D GLTMP
 I $$GETTMP(NOM) Q $P($G(@GLTMP),"\",23)
 Q $P($G(@$$GL@(NOM)),"\",23)
 ;
DIRNAME()
 Q $$DIRNAME^W3PRM
 ;
SHOWNAME(NAME) ;
 I $$DIRNAME="RTL" Q $$H2U^%L1FRM(NAME)
 Q NAME
 ;
SHOWCMNST(TXT) ;
 I $$DIRNAME="RTL" Q $$H2U^%L1FRM(TXT)
 Q TXT
 ;
NUM(RKV)
 I '$G(RKV) Q "&nbsp;"
 Q RKV
 ;
SPACE D TDN,TDN
 I $$PRMSER D TDN
 I $$MLYPRT D TDN
 I $$COLOR D TDN
 I $$SIZE D TDN
 D TDN,TDN
 Q
 ;
PRMTZMAM(STAM) ;
 Q $$PRMTZMAM^W4HSBYAD
 ;
NOM(NUMBER) ;
 N VD S VD="H"
 N NOM I '$G(NUMBER) Q 0
 I $TR(NUMBER,"1234567890","")="T" S NUMBER=+NUMBER,VD="TM"
 I $TR(NUMBER,"1234567890","")="TMZ" S NUMBER=+NUMBER,VD="TMZ"
 I $TR(NUMBER,"1234567890","")="Z" S NUMBER=+NUMBER,VD="TZ"
 I $TR(NUMBER,"1234567890","")="HZ" S NUMBER=+NUMBER,VD="HZ"
 I $TR(NUMBER,"1234567890","")="HMK" S NUMBER=+NUMBER,VD="HMK"
 I $TR(NUMBER,"1234567890","")="ITM"!($$DOC="ITM") S NUMBER=+NUMBER,VD="ITM"
 I $TR(NUMBER,"1234567890","")="ITZ"!($$DOC="ITZ") S NUMBER=+NUMBER,VD="ITZ"
 I $TR(NUMBER,"1234567890","")="IHZ"!($$DOC="IHZ") S NUMBER=+NUMBER,VD="IHZ"
 I $TR(NUMBER,"1234567890","")="IHB"!($$DOC="IHB") S NUMBER=+NUMBER,VD="IHB"
 I $TR(NUMBER,"1234567890","")="IHBZ"!($$DOC="IHBZ") S NUMBER=+NUMBER,VD="IHBZ"
 I $TR(NUMBER,"1234567890","")="HZMH" S NUMBER=+NUMBER,VD="HZMH"
 ;
 I VD="ITM"!(VD="IHB")!(VD="ITZ")!(VD="IHBZ")!(VD="IHZ") D PUT^%W1PRM("DOC",VD) Q NUMBER
 ;
 I VD="HZ" D  Q NOM
 .S NOM=0 N LKH S LKH=$$GETP^%W1PRM("LKH") Q:LKH=""
 .S NOM=$$^W4ORDD(LKH,NUMBER)
 .D PUT^%W1PRM("DOC",VD)
 ;
 S NOM=$G(@$$^W4GL("W4DIR")@(VD,NUMBER))
 I NOM="" S NOM=$P($G(@$$^W4GL("KLIN")@(VD,NUMBER)),"W",2)
 Q NOM
 ;
 ;
TOT(NOM) ;
 N GLTMP
 S MAM=$$MAM(NOM)
 S AHMAM=$$AHMAM(NOM)
 ;
 S SHUM=$$SUMTD(NOM)
 ;
 S DISCPRC=$$DISCPRC(NOM)
 S DISCNIS=$$DISCNIS(NOM)
 S DMSH=$$DMSH(NOM)
 S IGUL=$$IGUL(NOM)
 ;
 S SHUMLD=SHUM-IGUL-DMSH+DISCNIS
 N SHUMLD0 S SHUMLD0=SHUMLD
 I DISCPRC<100 S SHUMLD=$J(SHUMLD*100/(100-DISCPRC),2,2)
 S DISCA=$J(SHUMLD-SHUMLD0,2,2)
 ;
 S LMAM=SHUM-MAM
 S BFMAM=0
 I SHUM S BFMAM=$J(LMAM*(SHUMLD/SHUM),2,2)
 Q
 ;
 ;
INIT ;
 D ^%W1ARG,^W3CSS,GLTMP
 I $G(FIRST) K @GLTMP
 I $G(NUMBER),$$IHBTM(NUMBER) Q
 ;
 D PUT^%W1PRM("LKH",$G(LKH))
 D PUT^%W1PRM("SPK",$G(SPK))
 D PUT^%W1PRM("DAT",$$SPA^%L1FRM($G(DAT)))
 D PUT^%W1PRM("DOC",$G(DOC))
 S $P(@GLTMP,"\")=$G(LKH)
 S $P(@GLTMP,"\",2)=$G(LKH1)
 S $P(@GLTMP,"\",3)=$G(KTV)
 S $P(@GLTMP,"\",4)=$G(DAT)
 S $P(@GLTMP,"\",5)=$G(AHMAM)
 Q
 ;
DEL(SH) ;
 D PUT^%W3DEB("W4DOC-DEL","SH=SH")
 N GLTMP D GLTMP
 D DEL^%L1GSEQ(GLTMP,SH)
 Q
 ;
HBMIN(NOMDOC) ;
 N I,J
 F I=1:1 Q:'$D(@GL@(NOMDOC,I))  D
 .S $P(^(I),"\",4)=-$P(^(I),"\",4)
 F J=6,7,10,13,14 D
 .S $P(@GL@(NOMDOC),"\",J)=-$P($G(@GL@(NOMDOC)),"\",J)
 Q
 ;
HBZ(NOM) ;
 S NOM=$G(NOM)
 I $$GETDOC(NOM)="TZ" Q 1
 Q 0
 ;
IHBZ(NOM) ;
 S NOM=$G(NOM)
 I $$GETDOC(NOM)="IHBZ" Q 1
 I $$GETDOC(NOM)="[-]" Q 1
 Q 0
 ;
IHZ(NOM) ;
 S NOM=$G(NOM)
 I $$GETDOC(NOM)="IHZ" Q 1
 Q 0
 ;
ITM(NOM) ;
 S NOM=$G(NOM)
 I $$GETDOC(NOM)="ITM" Q 1
 Q 0
 ;
ITZ(NOM) ;
 S NOM=$G(NOM)
 I $$GETDOC(NOM)="ITZ" Q 1
 Q 0
 ;
TMZ(NOM) ;
 S NOM=$G(NOM)
 I $$GETDOC(NOM)="TMZ" Q 1
 Q 0
 ;
RED(STAM) ;
 Q "color:"_$S($$HBZ($G(NOM))!$$ITZ($G(NOM)):"black",1:"red")
 ;
NORED(STAM) ;
 Q "color:"_$S($$HBZ($G(NOM))!$$ITZ($G(NOM)):"red",1:"black")
 ;
W4DIRD(DT,NOMDOC) ;
 S NOMDOC=+NOMDOC
 L +@$$^W4GL("W4DIRD")@(DT):1
 S @$$^W4GL("W4DIRD")@(DT,NOMDOC)=$H
 L -@$$^W4GL("W4DIRD")@(DT)
 D ^%S2GLSV($$^W4GL("W4DIRD")_"("_DT_","""_NOMDOC_""")",$$^W4FGIB)
 Q
 ;
PRMSER(STAM) ;
 Q $$SERNUM^W3PRM
 ;
INP(NUMBER) ;
 Q ($E($$DOC($G(NUMBER)))="I")
 ;
MLYPRT(STAM) ;
 I $$INP Q 1
 I $$GETP^%W1PRM("ELPOS")&'$$GETP^%W1PRM("PRKUP") Q 1
 Q 0
 ;
DOCNOM(NUMBER) ;
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="ITM" Q "ITM"
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="ITZ" Q "ITZ"
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="IHZ" Q "IHZ"
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="IHB" Q "IHB"
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="IHBZ" Q "IHBZ"
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="[-]" Q "IHBZ"
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="Z" Q "HBZ"
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="T" Q "TM"
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="TMZ" Q "TMZ"
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="HZ" Q "HZ"
 I $G(NUMBER),$TR(NUMBER,"1234567890","")="HZMH" Q "HZMH"
 Q ""
 ;
DOC(NUMBER) ;
 N D S D=""
 I $G(NUMBER),$L($TR(NUMBER,"1234567890","")) S D=$$DOCNOM(NUMBER) I D'="" Q D
 ;
 I $L($G(%ARG("DOC"))) S D=%ARG("DOC")
 I $G(D)="" S D=$$GETP^%W1PRM("DOC")
 Q D
 ;
IHBTM(NOM) ;
 I $G(%ARG("IHBTM")) Q 1
 I '$G(NOM) Q 0
 D GLTMP
 I $D(@GLTMP@("ITM"))>9 Q 1
 I $D(@$$GL@(NOM,"ITM"))>9 Q 1
 I $D(@$$GL@(NOM,"ITZ"))>9 Q 1
 Q 0
 ;
GETTMP(NOM) ;
 D GLTMP
 I '$G(NOM) Q 1
 I $$INP,$D(@GLTMP)=11 Q 1
 Q 0
 ;
 ;
COPYORD2INVOICE(PRM) ;
 D PUT^%W3DEB("W4DOC-COPYORD","PRM=PRM")
 N ORG,NOMORD,NOM,SUG,I,PRMAM,NUMBER,NOM,NUMBERORD,DOC
 ;
 S ORG=$P(PRM,";",1),SUG="O"
 I ORG["_I" S ORG=$P(ORG,"_I"),SUG="I"
 ;
 S NUMBERORD=$P(PRM,";",2)
 S NUMBER=$P(PRM,";",3)
 S NOMORD=NUMBERORD
 S PRMAM=$P(PRM,";",4)
 S DOC=$P(PRM,";",5)
 ;
 I SUG="O" D
 .I DOC="HZ" S NOMORD=$$^W4ORDD(ORG,NUMBERORD)
 .I DOC="HZMH" S NOMORD=$G(@$$^W4GL("W4DIR")@(DOC,+NUMBERORD))
 ;
 I $$INP S PRMAM=0
 ;
 I 'NOMORD Q "NOORD"
 I SUG="I",'NUMBER Q "NOHB"
 ;
 S NOM=$$NOM(NUMBER)
 ;
 N W4INP,W4ORD
 S W4INP=$$^W4GL("W4INP")
 S W4ORD=$$^W4GL("W4ORD")
 I DOC="HZMH" S W4ORD=$$^W4GL("W4DOC")
 N VD S VD=DOC ;; S VD=$$GETP^%W1PRM("DOC")
 ;
 I SUG="I",$L(VD),$D(@W4INP@(ORG,VD,NOM,1)) Q "DOCEXIST"
 I SUG="O",NOM,$D(@$$^W4GL("W4DOC")@(NOM,1)) Q "DOCEXIST"
 ;
 N BELONG S BELONG=$$BELONG(NOMORD,VD,NOM)
 I BELONG,DOC'="HZMH" Q "ORDBELONG2DOC;"_BELONG
 I BELONG,DOC="HZMH" Q "PRICEOFFERBELONG2DOC;"_BELONG
 ;
 D GLTMP K @GLTMP
 ;
 I SUG="I" S @GLTMP=$G(@W4INP@(ORG,"IHZ",NOMORD))
 ;
 S @GLTMP@("ORD")=NUMBERORD
 ;
 I SUG="I" D
 .F I=1:1 Q:'$D(@W4INP@(ORG,"IHZ",NOMORD,I))  D
 ..S @GLTMP@(I)=$G(@W4INP@(ORG,"IHZ",NOMORD,I))
 ;
 I SUG="O" D
 .F I=1:1 Q:'$D(@W4ORD@(NOMORD,I))  D
 ..S @GLTMP@(I)=$G(@W4ORD@(NOMORD,I))
 ..I PRMAM,'$$INP D
 ...N A S A=$G(@GLTMP@(I))
 ...I '$P(A,"\",11) D
 ....S $P(@GLTMP@(I),"\",3)=$J($P(@GLTMP@(I),"\",3)*(100+$$MAM^W4PRM)*.01,2,2)
 ..I 'PRMAM D
 ...N A S A=$G(@GLTMP@(I))
 ...I $P(A,"\",11) D
 ....N AHMAM S AHMAM=$P(A,"\",5)
 ....S $P(@GLTMP@(I),"\",3)=$J($P(@GLTMP@(I),"\",3)*100/(100+AHMAM)*.01,2,2)
 ;
 Q "OK"
 ;
 ;
EXISTORD(ORD)
 N ORG,VD,NOM
 S ORG=$P(ORD,";",2),VD=$P(ORD,";",3),ORD=$P(ORD,";")
 I ORG="" Q 0
 I 'ORD Q 0
 ;
 I ORG["_I",$E(VD)'="I" S VD="I"_VD
 ;
 I $E(VD)'="I",ORG'["_I" D  Q +NOM
 .I ORD["HZMH" S NOM=$G(@$$^W4GL("W4DIR")@("HZMH",+ORD)) Q
 .S NOM=$$^W4ORDD(ORG,+ORD)
 ;
 S ORG=$P(ORG,"_")
 Q $D(@$$^W4GL("W4INP")@(ORG,"IHZ",ORD,1))
 ;
 ;
BELONG(ORD,VDOC,NOM)
 Q $$^W4BLNORD(ORD,$G(VDOC),$G(NOM))
 ;
COLOR(STAM) ;
 Q $$COLOR^W4LKH
 ;
SIZE(STAM) ;
 Q $$SIZE^W4LKH
 ;
NODISCST(STAM) ;
 Q $$NODISCST^W4LKH
 ;
SMBMTB(STAM) ;
 Q $$^W4SMBMTB
 ;
SELMTB ;
 N A,N
 W "<table dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<tr><td>"
 W "&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("CURRENCY")_" "
 W "<select id=""selmtb"" onChange=""ChangeCurrency()"" >",!
  S N="" F  S N=$O(^[$$^W3MAIN]W4MTB(N)) Q:N=""  D
  .S A=$G(^(N))
  .W "<option value="""_N_""" "
  .I +N=+$G(%ARG("MTB")) W " selected=""selected"" "
  .W ">"_A_"</option>",!
 W "</select>",!
 W "  </td>"
 W " </tr>",!
 W "</table>",!
 Q
 ;
CHNPRC(PRM) ;
 N SH,EM,PRCO,EMO
 S SH=$P(PRM,";") I 'SH Q "-"
 S EM=$P(PRM,";",2)
 ;
 S PRCO=$$PRC(0,SH)
 S EMO=$$EM(0,SH)
 Q $J(PRCO*$$NEWKF^W4PRT(EM,EMO),2,2)
 ;
ERUADET ;
 N (JB,%ARG,%REM,NOM,VW)
 W "<table id=""Erua"" dir="""_$$^%W1DIR_""" width=""99%"" cellspacing=""3px"" cellpadding=""5px"" >",!
  W "<tr>"
   W "<td width=""10%"" align=""left"">"
     W $$^%W1DICT("ERUADATE")_" "
   W "</td>",!
   ;
   W "<td dir=""LTR"" align=""right"">",!
     I '$D(VW) D ^%W1DAT("ERUADATE",$$ERUADATE(NOM))
     I $D(VW) W $$RKV($$ERUADATE(NOM))
   W "</td>",!
   ;
   W "<td width=""14%"" align=""left"" >"
     W $$^%W1DICT("ERUATIME")
   W "</td>",!
   ;
   W "<td dir=""LTR"" align=""right"">"
     I '$D(VW) D TIME^%W1DAT("ERUATIME",$$ERUATIME(NOM))
     I $D(VW) W $$RKV($$ERUATIME(NOM))
   W "</td>",!
   ;
   W "<td>"
     W "&nbsp;&nbsp;&nbsp;"
     W $$^%W1DICT("GUESTSNUMBER")_$$NBSP^%L1FRM(3)
     I '$D(VW) D
     .W "<input id=""guests"" type=""text"" maxlength=""4"" size=""2"" "
     .W " value="""_$$GUESTS(NOM)_""" />"
     I $D(VW) W $$RKV($$GUESTS(NOM))
   W "</td>",!
   ;
   W "<td>"
     W "&nbsp;&nbsp;&nbsp;"
     W $$^%W1DICT("MAZMIN")_$$NBSP^%L1FRM(3)
     I '$D(VW) D
     .W "<input id=""mazmin"" type=""text"" maxlength=""14"" size=""12"" "
     .W " value="""_$$H2U^%L1FRM($$MAZMIN(NOM))_""" />"
     I $D(VW) W $$RKV($$H2U^%L1FRM($$MAZMIN(NOM)))
   W "</td>",!
   ;
   W "<td>"
     W "&nbsp;&nbsp;&nbsp;"
     W $$^%W1DICT("PELE")_$$NBSP^%L1FRM(3)
     I '$D(VW) D
     .W "<input id=""pelemazmin"" type=""text"" maxlength=""11"" size=""11"" "
     .W " value="""_$$PELEMAZMIN(NOM)_""" />"
     I $D(VW) W $$RKV($$PELEMAZMIN(NOM))
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 Q
 ;
RKV(VL)
 N ST
 S ST="<span style=""font-weight:bold;"_$$FONTFM^W3CSS_""">"
 S ST=ST_VL
 S ST=ST_"</span>"
 Q ST
 ;
DIVPRCCSR ;
 W "<div id=""divprccsr"" dir="""_$$^%W1DIR_""" align=""center"" "
  W " style=""position:absolute;height:"_$$^W4KF(150)_"px;width:"_$$^W4KF(240)_"px;border:2px brown solid;display:none"" "
 W ">",!
 W "<p id=""cdnm""></p>",!
 W "<p>"_$$^%W1DICT("PRCCSR")_" <input type=""text"" id=""prccsr"" ",!
  W "onClick=""this.select()"" "
  W "size=""7"" />"
 W "</p>",!
 W "<p></p>",!
 W "<p>"
  W "<button onClick=""SbmPrcCSR('1')"" style=""color:darkgreen"">"_$$^%W1DICT("SUBMIT")_"</button>",!
  W $$NBSP^%L1FRM(3)
  W "<button onClick=""SbmPrcCSR('0')"" style=""color:red"">"_$$^%W1DICT("BACK")_"</button>",!
 W "</p>",! 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
