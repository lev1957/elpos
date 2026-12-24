W3MSDRG(PRM,CODE) ; [ 07.08.25 12:22 ] [ 06.08.25 13:56 ] [ 04.02.20 10:20 ] 
 ;
 ;;W "<form onsubmit=""return ValidateRG()"" action=""w3ordlk.jsp"" >",!
 N (JB,%ARG,CODE,%W1LNG,COUNTRY,PRM)
 D COUNTRY
 N TDWIDTH,TDALIGN,TDDIR
 D KILL^%W3DEB("W3MSDRG")
 D PUT^%W3DEB("W3MSDRG","CODE=CODE & PRM=PRM & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 ;
 N GL S GL="^[$$^W3MAIN]W3MSD"
 I '$D(CODE) S CODE=""
 N PRNEW S PRNEW=0 I $G(CODE)["NEW" S CODE="",PRNEW=1
 ;
 ;;I $G(%ARG("MSDR")),$G(CODE)="ALL" D
 .S CODE=$O(@$$^W4GL("W3MSDR")@(%ARG("MSDR"),""),-1)+1
 I $G(%ARG("MSDR")),$G(CODE)="ALL" S CODE=""
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<table id=""TblHeadVw"" class=""hdvw"" width=""90%"" style=""font-size:"_$$^W3FSZ($S(PR800:16,1:18))_""" border=""1"">",!
 W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"_$$^%W1DICT("RESTREGISTRY")_"</td></tr>",!
 W "</table>",!
 W "<span style='color:red'>"_$$^%W1DICT("FLDMUSTASTR")_"</span>",!
 W "<br>",!
 W "<table width=90% border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
 D CODE
 ;;I '$$^W4MM D PSW
 W "</tr>",!
 W "</table>",!
 ;
 D OPTABLE
 W "<tr>" D NAME,ENGLISHNAME W "</tr>",!
 ;
 W "<tr>",!
 D NMB
 D PELE
 W "</tr>",!
 ;
 W "<tr>",!
 D EMAIL
 D FAX
 W "</tr>",!
 ;
 W "<tr>",!
 D SITE
 D FAXALW
 W "</tr>"
 ;
 I $$MM^W4PRM D
 .W "<tr>",!
 . D ZIC
 . D FAXCOPY
 .W "</tr>",!
 .;
 .W "<tr>",!
 . D AMALA
 . D AMALACA
 .W "</tr>",!
 ;
 W "<tr>",!
  D CITY
  I $$POLYGON D MAP
  I '$$POLYGON W "<td>&nbsp;</td>"
 W "</tr>",!
 ;
 W "<tr>",!
 D STREET
 D HOME
 W "</tr>",!
 ;
 W "<tr>",!
 D DESCRIPTION
 I $$POLYGON D
 .D COORD
 W "</tr>",!
 ;
 W "<tr>"
 I '$$MM^W4PRM D MESSAGE
 ;;I $$MM^W4PRM D MAKOR
 D FAXKIND
 W "</tr>",!
 ;
 W "<tr>",!
 D MAHIR
 D KASHER
 W "</tr>",!
 ;
 W "<tr>",!
  D MINIMUM
  D HACHANA
 W "</tr>",!
 ;
 W "</table>",!
 ;
 D DIVBTN
 ;
 W "<br><span style=""font-size:"_$$^W3FSZ(14)_";color:blue"" >"_$$^%W1DICT("WORKTIME")_"</span>",!
 D SELDAY
 ;
 I $$CALLCENTER^W4PRM!$$MM^W4PRM G EDIV
 ;
 W "<br><br><br><span style=""font-size:"_$$^W3FSZ(14)_";color:blue"" >"_$$^%W1DICT("KKIND&COND")_"</span>",!
 D OPTABLE
 W "<tr><th>"_$$^%W1DICT("KITCHENKIND")_"</th><th>"_$$^%W1DICT("CONDITIONS")_"</th></tr>",!
 W "<tr>",!
 D KKIND
 D COND
 W "</tr>",!
 W "</table>",!
EDIV;
 W "</div>",!
 W "<br>",!
 ;
 D DIVBTN
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 Q
 ;
 ;
OPTABLE ;
 W "<table border=""0"" "_$S($D(OPID):"id="""_OPID_"""",1:"")_" style=""border:solid;border-style:groove;border-color:#eaeaea;cellpadding:10"" width=90% border=0 dir="""_$$^%W1DIR_""" onClick=""ifrHide('MUST')"" >",!
 K OPID
 Q
OPINTBL ;
 W "<table "_$S($D(OPID):"id="""_OPID_"""",1:"")_" border=""0"" "
 W "style=""border:solid;border-width:1px;border-color:blue"" "
 W "cellpadding=""0"" cellspacing=""0"" align=""center"" "
 W "width=90% border=0 dir="""_$$^%W1DIR_""" >",!
 K OPID Q
 ;
CODE D TD W "&nbsp;"_$$ZW_$$^%W1DICT("RESTCODE")
 W "</td>",!
 W "<td>"
 W "<div style=""display:inline-flex;align-items:center"">"
 D INPC("CODE",100,12,"LTR")
 W "</div>",! 
 W "</td>",!
 ;
 W "<td>&nbsp;</td>"
 ;
 W "<td>" 
 W "&nbsp;"_$$^%W1DICT("CODEUSA")
 W $$NBSP^%L1FRM(5)
 D INP("CODUSA",150,18,"LTR")
 W "</td>",!
 Q
 ;
 ;
PSW W ! S TDWIDTH="15%" S TDALIGN=$S($$^%W1DIR="RTL":"right",1:"left") D TD
 W "&nbsp;"_$$ZW_$$^%W1DICT("PASSWORD")_"<br>"
 W "<span>"_$$^%W1DICT("NUMBERONLY")_"</span><br>"_$$^%W1DICT("RETYPEPSW")_"</td><td>"
 D INP("PSW",60,12,"LTR")
 Q
 ;
NMB D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL")_"</td><td>&nbsp;&nbsp;"
 D INP("NMB","95%",36,"LTR")
 Q
 ;
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td><td>&nbsp;"
 D INP("PELE",150,18,"LTR")
 Q
 ;
NAME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("RESTNAME")_"</td>"
 N WD S WD=200 I $$SMALL S WD=600
 W "<td>&nbsp;&nbsp;" D INP("NAME",WD,30,$$^%W1DIR)
 Q
 ;
ENGLISHNAME D TD W "&nbsp;"_$$^%W1DICT("ENGLISHNAME")_"</td>"
 N WD S WD=180 I $$SMALL S WD=600
 W "<td>&nbsp;" D INP("ENGLISHNAME",WD,30,$$^%W1DIR)
 Q
 ;
MAP ;
 D TD W "&nbsp;&nbsp;"_$$^%W1DICT("MAP")_"</td>"
 W "<td>&nbsp;&nbsp;"
 W "<select id=""MAP"" "_$$FONTSIZE_" >",!
 W "<option selected=""selected"" value=""0"">"_$$^%W1DICT("CHOICEMAP")_"</option>",!
 N N S N="" F  S N=$O(@$$^W4GL("W4MAPPRM")@(N)) Q:N=""  D
 .N A S A=$$H2U^%L1FRM($$SPA^%L1FRM($G(^(N))))
 .W "<option value="""_N_""""
 .I $G(CODE),$$MAP^W3R(CODE)=N W " selected=""selected"""
 .W ">"_N_" "_A_"</option>",!
 W "</select>",!
 W "</td>",!
 Q
 ;
COORD ;
 D TD W "&nbsp;&nbsp;"_$$^%W1DICT("COORD")_"</td>"
 W "<td>&nbsp;&nbsp;"
  W "<input type=""text"" id=""COORD"" size=""40"" readonly=""readonly"" "
   W " value="""_$$COORD^W3R($G(CODE))_""""
  W " />"
 W "</td>",!
 Q
 ;
AZOR D TD W "&nbsp;&nbsp;"_$$^%W1DICT("REGION")_"</td>"
 W "<td>&nbsp;&nbsp;"
 W "<select id=""AZOR"" "_$$FONTSIZE_" >",!
 I $G(PRZ)="SRC" W "<option selected=""selected"" value=""ALL"">"_$$^%W1DICT("ALLREGIONS")_"</option>",!
 N N S N="" F  S N=$O(^[$$^W3MAIN]W3AZOR($$DEFAZOR,N)) Q:N=""  D
 .N A S A=$$H2U^%L1FRM($$SPA^%L1FRM($G(^(N))))
 .W "<option value="""_A_""""
 .I $G(CODE),$$H2U^%L1FRM($$AZOR^W3R(CODE))=A W " selected=""selected"""
 .W ">"_A_"</option>",!
 W "</select>",!
 W "</td>",!
 Q
 ;
STREET D TD W "&nbsp;"_$$ZW_$$^%W1DICT("STREET")_"</td>"
 N WD S WD=200 I $$SMALL S WD=600
 W "<td>&nbsp;&nbsp;" D INP("STREET",WD,30,$$^%W1DIR)
 Q
 ;
HOME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("NUMBER")_"</td>",!
 N WD S WD=50 I $$SMALL S WD=150
 W "<td>&nbsp;&nbsp;" D INP("HOME",50,5,"LTR")
 Q
 ;
CITY D TD W "&nbsp;"_$$ZW_$$^%W1DICT("CITY")_"</td>"
 N NOTAKEAWAY,W3MSDRG
 S NOTAKEAWAY="",W3MSDRG=""
 ;;W "<td>&nbsp;&nbsp;"
 ;; D INPCT^W3ORDDET("CITY",120,20,$$^%W1DIR,"T")
 ;;W "</td>",!
 ;;Q
 ;
 S TDALIGN="right"
 D TD
 I +$G(%ARG("PR800"))'=1 W "&nbsp;"
 N NOTAKEAWAY,W3MSDRG
 S NOTAKEAWAY="",W3MSDRG=""
 ;
 N WD S WD=180 I $$SMALL S WD=600
 D INPCT("CITY",WD,30,$$^%W1DIR)
 Q
 ;
DESCRIPTION D TD W "&nbsp;"_$$^%W1DICT("DESCRIPTION")_"</td>"
 W "<td>&nbsp;&nbsp;"
 W "<textarea id=""descrid"" rows=""5"" cols=""50"" style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_""">"
 N TXT S TXT=$$H2U^%L1FRM($$DESCR^W3R(CODE))
 W TXT
 W "</textarea>",!
 Q
 ;
MESSAGE D TD W "&nbsp;"_$$^%W1DICT("MSG&SALES")_"</td>"
 W "<td >&nbsp;&nbsp;" ;;D INP("DESCR","95%",200,$$^%W1DIR)
 W "<textarea id=""msgid"" rows=""5"" cols=""50"" style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_""">"
 N TXT S TXT=$$H2U^%L1FRM($$MSG^W3R(CODE))
 W TXT
 W "</textarea>",!
 Q
 ;
EMAIL D TD W "&nbsp;"_$$ZW_$$^%W1DICT("EMAIL")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("EMAIL","95%",60,"LTR")
 Q
 ;
SITE D TD W "&nbsp;"_$$^%W1DICT("SITE")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("SITE","95%",60,"LTR")
 Q
 ;
FAX D TD W "&nbsp;"_$$^%W1DICT("FAX")_"</td>"
 N WD S WD=150 I $$SMALL S WD=450
 W "<td>&nbsp;" D INP("FAX",150,16,"LTR")
 Q
 ;
FAXALW ;
 I $$MM^W4PRM D  Q
 .D TD W "&nbsp;"_$$^%W1DICT("SND2MAIL")_"</td>"
 .W "<td>&nbsp;"
 . W "<select id=""FAXALW"" >",!
 .  W "<option value=""0"" " 
 .   I '$$SND2MAIL^W3R(CODE) W " selected=""selected"" "
 .  W ">"
 .   W $$^%W1DICT("FAX")
 .  W "</option>",!
 .  W "<option value=""1"" " 
 .   I $$SND2MAIL^W3R(CODE)=1 W " selected=""selected"" "
 .  W ">"
 .   W $$^%W1DICT("EMAIL")
 .  W "</option>",!
 .  W "<option value=""2"" " 
 .   I $$SND2MAIL^W3R(CODE)=2 W " selected=""selected"" "
 .  W ">"
 .   W $$^%W1DICT("FAXANDMAIL")
 .  W "</option>",!
 . W "</select>",!
 .W "</td>"
 ;
 D TD W "&nbsp;"_$$^%W1DICT("WHENSENDFAX")_"</td>"
 N WD S WD=150 I $$SMALL S WD=450
 W "<td>&nbsp;"
  W "<select id=""FAXALW"" >",!
    W "<option value=""0"" "_$S($$FAXALW^W3R(CODE):"",1:" selected=""selected"" ")_" >"_$$^%W1DICT("IFERRORONLY")_"</option>"
    W "<option value=""1"" "_$S($$FAXALW^W3R(CODE):" selected=""selected"" ",1:"")_">"_$$^%W1DICT("ALWAYS")_"</option>"
  W "</select>",!
 W "</td>"
 Q
 ;
KKIND ;
 I $G(PRZ)'="SRC" D
 .W "<td valign=""top"" align=""center"">",!
 .S OPID="TblKitch" D OPINTBL
 ;
 I $G(PRZ)="SRC" D
 .W "<td align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">"
 . W $$^%W1DICT("KITCHENKIND")
 .W "</td>"
 .W "<td>&nbsp;"
 .W " <select id=""TXKITCH"" "_$$FONTSIZE_" >",!
 ;
 D SELKIND
 ;
 I $G(PRZ)'="SRC" W "</td></tr></table></td>",!
 ;
 I $G(PRZ)="SRC" W "</select></td>",!
 Q
 ;
SELKIND ;
 I $G(PRZ)="SRC" W "<option selected=""selected"" value=""ALL"" >"_$$^%W1DICT("ALLKITCHENKINDS")_"</option>",!
 N N,I S N="",I=0 F  S N=$O(^[$$^W3MAIN]W3KKIND($$LNG,N)) Q:N=""  D
 .N A S A=$$SPA^%L1FRM($G(^(N))) S I=I+1
 .I $G(PRZ)'="SRC" D
 ..W "<tr><td><label for=""CHKITCH"_I_""" id=""TXKITCH"_I_""">"_$$H2U^%L1FRM(A)_"</label></td>",!
 ..W "<td><input type=""checkbox"" id=""CHKITCH"_I_""""
 ..I $G(CODE),A'="",$$KKIND^W3R(CODE)[A W " checked=""checked"""
 ..W " ></td></tr>",!
 .I $G(PRZ)="SRC" D
 ..S A=$$H2U^%L1FRM(A)
 ..W "<option value="""_A_""">"_A_"</option>",!
 Q
 ;
COND W "<td valign=""top"" align=""center"">",!
 S OPID="TblCond" D OPINTBL
 D SELCOND
 W "</table>",!
 W "</td>",!
 Q
 ;
SELCOND ;
 N N S N="",I=-1 F  S N=$O(^[$$^W3MAIN]W3COND(N)) Q:N=""  D
 .Q:'$D(^[$$^W3MAIN]W3COND(N,$$LNG))
 .N A S A=$$SPA^%L1FRM($G(^[$$^W3MAIN]W3COND(N,$$LNG))),I=I+1
 .W "<tr height=""20px""><td><label for=""CHCOND"_I_""" id=""TXCOND"_I_""">"_$$H2U^%L1FRM(A)_"</label></td>",!
 .W "<td><input type=""checkbox"" id=""CHCOND"_I_""""
 .I $G(CODE),$$COND^W3R(CODE)[A W " checked=""checked"""
 .W " ><td></tr>",!
 Q
 ;
KASHER Q:$$LNG'="H"
 D TD W "&nbsp;"_$$^%W1DICT("KINDOFKASHER")_"</td><td>"
 W "&nbsp;&nbsp;"
 W "<select id=""KASHER"" "_$$FONTSIZE_" >",!
 I $G(PRZ)="SRC" W "<option selected=""selected"" value=""ALL"">"_$$^%W1DICT("ALLKINDSOFKASHRUT")_"</option>",!
 N N S N="" F  S N=$O(^[$$^W3MAIN]W3KASHER($$LNG,N)) Q:N=""  D
 .N A S A=$$H2U^%L1FRM($G(^(N)))
 .W "<option value="""_A_""""
 .I $G(CODE),$$H2U^%L1FRM($$KASHER^W3R(CODE))=A W " selected=""selected"""
 .W " >"_A_"</option>",!
 W "</select>",!
 W "</td>",!
 Q
 ;
MAHIR ;
 D TD W "&nbsp;"_$$^%W1DICT("AVERAGEPRICE")_"</td>"
 W "<td>" I $G(%ARG("PR800"))'=1 W "&nbsp;&nbsp;"
 W "<select id=""PRICE"" "_$$FONTSIZE_" >",!
 D COUNTRY
 I $G(PRZ)="SRC" W "<option value=""ALL"">"_$$^%W1DICT("ALLPRICES")_"</option>",!
 N N S N="" F  S N=$O(^[$$^W3MAIN]W3PRICE(COUNTRY,N)) Q:N=""  D
 .N A S A=$$SPA^%L1FRM($G(^(N)))
 .W "<option value="""_A_""""
 .I $G(CODE),$$PRICE^W3R(CODE)=A W " selected=""selected"""
 .W " >"_A_"</option>",!
 W "</select>",!
 W "</td>",!
 Q
 ;
MINIMUM ;
 D TD W "&nbsp;"_$$^%W1DICT("MHMIN")_"</td>"
 W "<td>&nbsp;&nbsp;"
 D INP("MHMIN",70,5,"LTR")
 Q
 ;
GOOGLE ;
 D TD W "&nbsp;"_$$^%W1DICT("GOOGLECODE")_"</td>"
 W "<td>&nbsp;&nbsp;"
 D INP("GOOGLE",160,15,"LTR")
 Q
 ;
HACHANA D TD W "&nbsp;"_$S($$MM^W4PRM:$$ZW,1:"")_$$^%W1DICT("HACHANA")_"</td>",!
 N WD S WD=50 I $$SMALL S WD=150
 W "<td>&nbsp;&nbsp;" D INP("HACHANA",50,5,"LTR")
 Q
 ;
ND(NOM) ;
 W "<td style=""color:"_$S(NOM=7!(NOM=1&($$LNG'="H")):"red",1:"blue")_";font-size:"_$$^W3FSZ(12)_""" >" W $$^%W1DICT("DAY"_NOM) W "</td>"
 W "<td>"
 K %W1DAT
 S %W1DAT("TDTM")="",%W1DAT("ALIGN")=$S($$^%W1DIR="RTL":"right",1:"left")
 D
 I NOM=7 S %W1DAT("SHBT")=""
 D TIMENEW^%W1DAT("DAY"_NOM_"F",$$RKV("DAY"_NOM_"F"),$$^%W1DICT("FROM"))
 K %W1DAT("SHBT")
 W "</td>"
 W "<td>"
 S %W1DAT("TDTM")="",%W1DAT("ALIGN")=$S($$^%W1DIR="RTL":"right",1:"left")
 ;;S %W1DAT("UNTIL")=""
 D TIMENEW^%W1DAT("DAY"_NOM_"U",$$RKV("DAY"_NOM_"U"),$$^%W1DICT("UNTIL"))
 W "</td>"
 Q
 ;
 ;
ZW(STAM) I '$D(NOZW) Q "<span style=""color:red"">*</span>"
 Q " "
 ;
TD ;
 W "<td "_$S($D(TDWIDTH):" width="""_TDWIDTH_"""",1:"")
 I $D(TDDIR) W " dir="""_TDDIR_""""
 I $D(TDSPAN) W " colspan="""_TDSPAN_""""
 I $D(TDALIGN) W " align="""_TDALIGN_""""
 I '$D(TDALIGN) W " align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""""
  I $$^W4SMALL W "font-size:"_$$FSZ_";"
  I $D(TDCOLOR) W "color:"_TDCOLOR
 W " >",!
 K TDSPAN,TDWIDTH,TDALIGN,TDDIR,TDCOLOR
 Q
 ;
INP(RKV,WD,SIZE,DIR) ;
 I $G(PRM)="IN",DIR'="D" D
 .D COUNTRY
 .W "<input type="""_$S(RKV="PSW":"password",1:"text")_""" size="""_$J(0.9*SIZE,0,0)_""" maxlength="""_SIZE_""""
 .I '$$^W4SMALL W " onFocus=""TestCode()"" "
 .I RKV'="PSW" W " style=""width:"_WD_"px"
 .I RKV="PSW" W " style=""width:120px"
 .I $$^%W1DIR="RTL",RKV'="EMAIL",RKV'="SITE" W ";text-align:right"
 .I $$^W4SMALL W ";font-size:"_$$FSZ
 .W """"
 .W " dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""""
 .
 .N RKVL S RKVL=$$RKV(RKV,DIR)
 .
 .I RKV'="PSW" D
 ..I DIR="LTR"&(RKV'="EMAIL")&(RKV'="SITE") W " onClick=""this.select()"" "
 ..
 ..I RKV="STREET" D
 ...W " onFocus=""noIfrHide=1"""
 ...I $D(^[$$^W3MAIN]P1STREET(COUNTRY))>9 W " onKeyUp=""FindStreet(this)"""
 ..
 ..I RKV="NAME" D
 ...I '$$^W4SMALL W "onChange=""TestName(this)"""
 ..
 ..W " value="""_RKVL_""""
 .
 .I RKV="PSW" D
 ..W " value="""_RKVL_""""
 ..W " onKeyUp=""NumberOnly(event,'PSW')"""
 ..W " onClick=""this.select()"""
 ..W " /><br /><br />",!
 ..
 ..W "<input type=""password"" maxlength="""_SIZE_""""
 ..W " style=""width:120"
 ..I $$^%W1DIR="RTL" W ";text-align:right"
 ..W """"
 ..W " value="""_RKVL_""""
 ..W " dir="""_DIR_""" name=""PSW"" id=""PSW1"""
 ..W " onKeyUp=""NumberOnly(event,'PSW1')"""
 ..W " onClick=""this.select()"""
 .
 .I RKV="EMAIL"!(RKV="ENGLISHNAME") D
 ..W " onKeyUp=""EnglishOnly(event,'"_RKV_"')"""
 .
 .W " />",!
 ;
 I $G(PRM)="IN",DIR="D" D
 .I '$G(CODE) D ^%W1DAT("YOMH","-","") Q
 .D ^%W1DAT("YOMH",$$RKV(RKV),"") Q
 ;
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0)_"<a/>"
 W "</td>",!
 Q
 ;
 ;
INPC(RKV,WD,SIZE,DIR) ;
 I $G(PRM)="IN" D
 .N CD S CD=$$GET^%W1PRM("CODE")
 .I CD["!" S CODE=$P(CD,"!")
 .I $G(CODE)="",PRNEW=1 S CODE=$$RKV("NMB","LTR")
 .I PRNEW S CODE=$TR(CODE,"-","")
 .I 'CODE,$G(%ARG("MSD")) S CODE=%ARG("MSD")
 .W "<input type=""text"" maxlength="""_SIZE_""" "
 .
 .W "style=""width:"_WD_"px;text-align:right"" "
 .W " dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""" value="""_CODE_""""
 .W " onKeyPress=""KeyPress(this,event,'"_$G(%ARG("MSDR"))_"')"" ",!
 .W " onFocus=""this.select();noIfrHide=0;ifrHide('MUST')"" "
 .I RKV="CODE" W " onChange=""FindRest('CODE','"_$G(%ARG("MSDR"))_"')"" ",!
 .W " />"
 .I $G(%ARG("MSDR"))!$$CALLCENTER^W4PRM D
 ..W "&nbsp;&nbsp;<img id=""filter"" src=""w3filter.jpg"" height="""_$$^W4KF(22)_"px"" width="""_$$^W4KF(22)_"px"" "
 ..W " "_$$^W4TOUCH_"=""FindRest('CODE','"_$G(%ARG("MSDR"))_"')"" >",!
 ..Q
 ..
 ..W "<br /><br />"
 ..W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_WD_"px"""
 ..W " dir="""_$$^%W1DIR_""" name=""SEARCH"" id=""SEARCH"""
 ..W " onKeyUp=""FindRest(this,'"_$G(%ARG("MSDR"))_"')"""
 ..;;W " onFocus=""noIfrHide=1;FindRest(this,'"_$G(%ARG("MSDR"))_"')"""
 ..W " />"
 ..W "<br />",!
 ;
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0) ; NOM
 W "</td>",!
 Q
 ;
 ;
SELDAY ;
 S OPID="TblDay" D OPTABLE
 W "<tr>",!
 ;
 I $$LNG="H" D
 .D ND(1),ND(4)
 .W "</tr>",!,"<tr>"
 .D ND(2),ND(5)
 .W "</tr>",!,"<tr>"
 .D ND(3),ND(6)
 ;
 I $$LNG'="H" D
 .D ND(2),ND(5)
 .W "</tr>",!,"<tr>"
 .D ND(3),ND(6)
 .W "</tr>",!,"<tr>"
 .D ND(4),ND(7)
 ;
 W "</tr>",!,"<tr>"
 W "<td>&nbsp;</td>"
 W "<td>&nbsp;</td>"
 W "<td>&nbsp;</td>"
 D ND($S($$LNG="H":7,1:1))
 W "</tr>",!
 ;
 W "<tr>",!
  W "<td colspan=""7"">"
   W "<table dir="""_$$^%W1DIR_""" align=""center"">"
    W "<tr>"
    I $$LNG="H" D
    .W "<td>"_$$^%W1DICT("COPYFROM")_"</td>"
    .N J F J=1:1:7 W "<td style=""color:blue"">" W $$^%W1DICT("DAY"_J) W "</td>",!
    .W "<td>"_$$^%W1DICT("COPYTO")_"</td>"
    .N J F J=1:1:7 W "<td style=""color:blue"">" W $$^%W1DICT("DAY"_J) W "</td>",!
    I $$LNG'="H" D
    .W "<td>"_$$^%W1DICT("COPYFROM")_"</td>"
    .N J F J=2:1:7,1 W "<td>" W $$^%W1DICT("DAY"_J) W "</td>",!
    .W "<td>"_$$^%W1DICT("COPYTO")_"</td>"
    .N J F J=2:1:7,1 W "<td>" W $$^%W1DICT("DAY"_J) W "</td>",!
    W "</tr>",!
    W "<tr>"
    I $$LNG="H" D
    .W "<td>&nbsp;</td>"
    .N J F J=1:1:7 W "<td><input type=""radio"" name=""fromhd"" id=""fromnd"_J_"""></td>",!
    .W "<td>&nbsp;</td>"
    .N J F J=1:1:7 W "<td><input type=""checkbox"" name=""tond"" id=""tond"_J_"""></td>",!
    I $$LNG'="H" D
    .W "<td>&nbsp;</td>"
    .N J F J=2:1:7,1 W "<td><input type=""radio"" name=""fromhd"" id=""fromnd"_J_"""></td>",!
    .W "<td>&nbsp;</td>"
    .N J F J=2:1:7,1 W "<td><input type=""checkbox"" name=""tond"" id=""tond"_J_"""></td>",!
    W "<td><input type=""button"" value="""_$$^%W1DICT("COPY")_""" onClick=""CopyND()""> </td>",!
    W "</tr>",!
   W "</table>",!
  W "</td>",!
 W "</tr>",!
 W "</table>",!
 Q
 ;
RKV(FLD,DIR)
 N A
 I $$P(FLD)'="",$$D^W3R(CODE) Q $$P(FLD)
 ;
 Q "&nbsp;"
 ;
P(FLD)
 N OK S OK=0
 I $G(CODE)="" Q ""
 I $G(PRNEW)=1 Q ""
 I '$$D^W3R(CODE),$G(PRNEW)'=2 Q ""
P1 I FLD="CODE" Q $G(CODE)
 I FLD="CODUSA" Q $$CODUSA^W3R(CODE)
 I FLD="NMB" Q $$TEL^W3R(CODE)
 I FLD="NAME" Q $$H2U^%L1FRM($$MSD^W3R(CODE))
 I FLD="ENGLISHNAME" Q $$H2U^%L1FRM($$ENGLISHNAME^W3R(CODE))
 I FLD="PSW" Q $$PSW^W3R(CODE)
 I FLD="PELE" Q $$PELE^W3R(CODE)
 I FLD="STREET" Q $$H2U^%L1FRM($$KTV^W3R(CODE))
 I FLD="AZOR" Q $$H2U^%L1FRM($$AZOR^W3R(CODE))
 I FLD="HOME" Q $$BAIT^W3R(CODE)
 I FLD="CITY" Q $$H2U^%L1FRM($$IR^W3R(CODE))
 I FLD="DESCR" Q $$H2U^%L1FRM($$DESCR^W3R(CODE))
 I FLD="EMAIL" Q $$EMAIL^W3R(CODE)
 I FLD="SITE" Q $$SITE^W3R(CODE)
 I FLD="FAX" Q $$FAX^W3R(CODE)
 I FLD="ZIC" Q $$ZIC^W3R(CODE)
 I FLD="FAXCOPY" Q $$FAXCOPY^W3R(CODE)
 I FLD="HACHANA" Q $$HACHANA^W3R(CODE)
 I FLD="AMALA" Q $$AMALA^W3R(CODE)
 I FLD="AMALACA" Q $$AMALACA^W3R(CODE)
 I FLD="VIDUHZ" Q $$VIDUHZ^W3R(CODE)
 I FLD="FAXKIND" Q $$FAXKIND^W3R(CODE)
 I FLD="MAKOR" Q $$MAKOR^W3R(CODE)
 ;
 I FLD="KASHER" Q $$KASHER^W3R(CODE)
 ;
 I FLD="PRICE" Q $$PRICE^W3R(CODE)
 ;
 I FLD="MHMIN" Q $$MHMIN1^W3SP
 ;
 I FLD="GOOGLE" Q $$GOOGLE^W3R(CODE)
 ;
 I FLD="KKIND" Q $$KKIND^W3R(CODE)
 ;
 I FLD="COND" Q $$COND^W3R(CODE)
 ;
 I FLD="DAY1F" Q $$DAY1F^W3R(CODE)
 I FLD="DAY2F" Q $$DAY2F^W3R(CODE)
 I FLD="DAY3F" Q $$DAY3F^W3R(CODE)
 I FLD="DAY4F" Q $$DAY4F^W3R(CODE)
 I FLD="DAY5F" Q $$DAY5F^W3R(CODE)
 I FLD="DAY6F" Q $$DAY6F^W3R(CODE)
 I FLD="DAY7F" Q $$DAY7F^W3R(CODE)
 I FLD="DAY1U" Q $$DAY1U^W3R(CODE)
 I FLD="DAY2U" Q $$DAY2U^W3R(CODE)
 I FLD="DAY3U" Q $$DAY3U^W3R(CODE)
 I FLD="DAY4U" Q $$DAY4U^W3R(CODE)
 I FLD="DAY5U" Q $$DAY5U^W3R(CODE)
 I FLD="DAY6U" Q $$DAY6U^W3R(CODE)
 I FLD="DAY7U" Q $$DAY7U^W3R(CODE)
 Q ""
 ;
 ;
INPCT(RKV,WD,SIZE,DIR) ;
 N SEL S SEL=""
 D COUNTRY
 ;
 D PUT^%W3DEB("W3MSDRG","INPCT-RKV=RKV& INPCT-WD=WD& INPCT-SIZE=SIZE& INPCT-DIR=DIR")
 ;
 D
 .S GLIR="^[$$^W3MAIN]P1IR" ;; WAS P1IRC(COUNTRY)"
 .I $D(@GLIR)>9 D
 ..W "<select"
 ..W " name="""_RKV_""" id="""_RKV_""""
 ..W " tabindex=""4"""
 ..W $$FONTSIZE
 ..W " onChange=""ChangeCity()"" >",!
 ..I $G(PRZ)="SRC" W "<option selected=""selected"" value=""ALL"">"_$$^%W1DICT("ALLCITIES")_"</option>",!
 ..;;W "<option>&nbsp;</option>",!
 ..N N S N="" F  S N=$O(@GLIR@(N)) Q:N=""  D
 ...N IR S IR=$G(^(N))
 ...N IRI S IRI=IR I $$^%W1DIR="RTL" S IRI=$$H2U^%L1FRM(IR)
 ...W "<option value='"_IRI_"'"
 ...I $G(CODE),$TR($$IR^W3R(CODE),"-"," ")=$TR(IR,"-"," ") W " selected=""selected"""
 ...W " >"_IRI_"</option>",!
 ..W "</select>",!
 .
 .I '$D(@GLIR) D
 ..W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_WD_"px;"
 ..W "text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 ..W " dir="""_$$^%W1DIR_""""
 ..W " name="""_RKV_""" id="""_RKV_""" value="""_$$RKV(RKV)_""""
 ..W " tabindex=""4"""
 ..W " onChange=""ChangeCity()""",!
 .;;W "&nbsp;"
 ;
 W "&nbsp;</td>",!
 Q
 ;
LNG(STAM) ;
 S:'$D(%W1LNG) %W1LNG="H"
 N COUNTRY D COUNTRY
 Q %W1LNG
 ;
COUNTRY ;
 I $L($G(%ARG("MSDR"))) D  Q
 .S MSDR=$G(%ARG("MSDR")) Q:MSDR=""
 .S COUNTRY=$$COUNTRY^W3MSDR(MSDR)
 .I COUNTRY="" S COUNTRY="IS"
 .S %W1LNG=$$LNG^W3MSDR(MSDR)
 .I %W1LNG="" S %W1LNG=$S($D(%ARG("LNG")):%ARG("LNG"),1:"H")
 ;
 I $L($G(%ARG("COUNTRY"))) D  Q
 .S COUNTRY=%ARG("COUNTRY")
 .I COUNTRY="" S COUNTRY="IS"
 .S %W1LNG=$$LNG^W3CNTRY(COUNTRY)
 .I %W1LNG="" S %W1LNG=$S($D(%ARG("LNG")):%ARG("LNG"),1:"H")
 ;
 S:'$D(COUNTRY) COUNTRY="IS",%W1LNG="H" Q:'$G(CODE)
 S COUNTRY=$$COUNTRY^W3R(CODE)
 S %W1LNG=$$LNG^W3R(CODE)
 Q
 ;
DEFAZOR(STAM) ;
 N LNG S LNG=$$LNG I LNG="H" Q LNG
 I $G(%ARG("MSDR")) Q %ARG("MSDR")
 I '$G(CODE) Q 0
 N N,OK S OK=0 S N="" F  S N=$O(^[$$^W3MAIN]W3MSDR(N)) Q:N=""  D  Q:OK
 .I $D(^(N,CODE)) S OK=N
 Q OK
 ;
TESTNAME(PRM) ;
 N MSDR,CODE,NAME
 S MSDR=$P(PRM,";")
 S CODE=$P(PRM,";",2)
 S NAME=$P(PRM,";",3,24)
 S NAME=$$INVH^%L1FRM(NAME)
 D PUT^%W3DEB("W3MSDRG-TESTNAME","MSDR=MSDR & NAME= NAME")
 N ER S ER=0 I '$G(MSDR) Q 0
 N N S N="" F  S N=$O(@$$^W4GL("W3MSDR")@(MSDR,N)) Q:N=""  D
 .I N'=CODE,$$MSD^W3R(N)=$$SPA^%L1FRM(NAME) S ER=N
 Q ER
 ;
UCI(CODE) ;
 N MSD S MSD=CODE
 I '$G(CODE),$G(%ARG("MSD")) S MSD=%ARG("MSD")
 I 'MSD S MSD=$$GET^%W1PRM("MSD")
 I '$D(^[$$^W3MAIN]UCI(MSD)) Q 0
 Q 1
 ;
FONTSIZE(STAM) ;
 I '$$^W4SMALL Q ""
 Q " style=""font-size:"_$$^W3FSZ(16)_""" "
 ;
FSZ(STAM) ;
 I $$^W4SMALL Q $$^W3FSZ(24)
 Q $$^W3FSZ(12)
 ;
SMALL(STAM) ;
 I $$^W4SMALL,'$$^W4SIMUL Q 1
 Q 0
 ;
POLYGON(STAM) ; 
 I $$MM^W4PRM Q +$G(^[$$^W3MAIN]P1PRM("POLYGON"))
 Q $$POLYGON^W4PRM 
 ;
ZIC ; 
 D TD W "&nbsp;"_$$^%W1DICT("SENDZIC")_"</td>"
 W "<td>&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""ZIC"" "
  W $S($$RKV("ZIC"):"checked=""checked"" ",1:"")
  W " >"
 W "</td>"
 Q 
 ; 
FAXCOPY ; 
 D TD W "&nbsp;"_$$^%W1DICT("FAXCOPY")_"</td>"
 W "<td>&nbsp;&nbsp;"
  W "<select id=""FAXCOPY"" >",!
  D
  .N I F I=0:1:2 D
  ..W "<option value="""_I_""" "_$$SELOPT(I,"FAXCOPY")_" >"_I_"</option>",!
  W "</select>",!
 W "</td>"
 Q 
 ; 
SELOPT(I,RKV) ;
 N VL S VL=$$RKV(RKV)
 I VL=I Q " selected=""selected"" "
 Q ""
 ;
AMALA ; 
 D TD W "&nbsp;"_$$^%W1DICT("AMALA")_"</td>"
 W "<td>&nbsp;&nbsp;"
  W "<input id=""AMALA"" size=""6"" maxlength=""7"" value="""_$$RKV("AMALA")_""" onFocus=""this.select()"" />",!
  ;;D
  .W "<select id=""AMALA"" >",!
  .D
  ..N I F I=0:1:40 D
  ...W "<option value="""_I_""" "_$$SELOPT(I,"AMALA")_" >"_I_"</option>",!
  .W "</select>",!
 W "</td>"
 Q 
 ; 
AMALACA ; 
 D TD W "&nbsp;"_$$^%W1DICT("AMALACA")_"</td>"
 W "<td>&nbsp;&nbsp;"
  W "<select id=""AMALACA"" >",!
  D
  .N I F I=0:.25:5 D
  ..W "<option value="""_I_""" "_$$SELOPT(I,"AMALACA")_" >"_$J(I,2,2)_"</option>",!
  W "</select>",!
 W "</td>"
 Q 
 ; 
FAXKIND ; 
 D TD W "&nbsp;"_$$^%W1DICT("FAXKIND")_"</td>"
 W "<td>&nbsp;&nbsp;"
  W "<select id=""FAXKIND"" >",!
  D
  .;;W "<option value=""0"" "_$$SELOPT(0,"VIDUHZ")_" >"_$$^%W1DICT("NOVIDU")_"</option>",!
  .W "<option value=""1"" "_$$SELOPT(1,"FAXKIND")_" >"_$$^%W1DICT("FAXAUTO")_"</option>",!
  .W "<option value=""2"" "_$$SELOPT(2,"FAXKIND")_" >"_$$^%W1DICT("FAXYAD")_"</option>",!
  W "</select>",!
 W "</td>"
 Q
 ;
MAKOR ; 
 D TD W "&nbsp;"_$$^%W1DICT("ORDERSMAKOR")_"</td>"
 W "<td>&nbsp;&nbsp;"
  W "<select id=""MAKOR"" >",!
  D
  .W "<option value=""0"" "_$$SELOPT(0,"MAKOR")_" >INTERNET</option>",!
  .W "<option value=""1"" "_$$SELOPT(1,"MAKOR")_" >CALL-CENTER</option>",!
  W "</select>",!
 W "</td>"
 Q
 ;
DIVBTN ; 
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<table><tr><td>",!
 D ROUNDBUT^%W1JS("rbtsubm",$$^%W1DICT("SUBMIT"),"Submit('0')","color:green","wh,22")
 W "</td><td>",!
 D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back('"_PRNEW_"')","color:red","wh,22")
 W "</td></tr></table>",!
 W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
