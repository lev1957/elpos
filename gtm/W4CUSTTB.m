W4CUSTTB(PRM,CODE) ; [ 07.09.26 08:17 ] [ 16.08.26 17:23 ] [ 02.08.26 13:52 ] 
 I $$OUTCOMP^W3VHOD D ^W4CUSTOU(PRM,CODE) Q
 ;
 N (JB,%ARG,CODE,PRM)
 ;
 S W4CUSTTB=""
 I $G(%ARG("FIRST")),$G(CODE)="",$$^W4MSL($$GETP^%W1PRM("NMB")) D
 .S CODE=$$GETP^%W1PRM("NMB")
 .S %ARG("CODE")=CODE
 ;
 N TDWIDTH,TDALIGN,TDDIR
 D KILL^%W3DEB("W4CUSTTB")
 D PUT^%W3DEB("W4CUSTTB","CODE=CODE & PRM=PRM & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 ;
 N MSD S MSD=$$GETP^%W1PRM("MSD")
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 D PUT^%W3DEB("W4CUSTTB","MSD=MSD")
 ;
 N GL D GL^W3L
 I '$D(CODE) S CODE=""
 N PRNEW S PRNEW=0 I $G(CODE)["NEW" S CODE="",PRNEW=1
 D PUT^%W1PRM("CODE",CODE)
 ;
 W "<div align=""center"">",!
 W "<table id=""TblHeadVw"" class=""hdvw"" width=""100%"" style=""font-size:"_$$^W3FSZ($S(PR800:16,1:18))_""" border=""1"">",!
 W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"
   W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "
   W $$^%W1DICT("FULLCUSTCARD")
 W "</td></tr>",!
 W "</table>",!
 W "<span style='color:red'>"_$$^%W1DICT("FLDMUSTASTR")_"</span>",!
 W "<br>",!
 ;
 W "<table width=""98%"" dir="""_$$^%W1DIR_""" border=""0"">",!
 W "<tr>"
 D CODE
 W "<td>"
  W $$^%W1DICT("PRIVATE") W $$NBSP^%L1FRM(2)
  W "<input type=""checkbox"" id=""PRIVATE"" "
  I $G(CODE),$$PRIVATE^W4L(CODE) W "checked=""checked"" "
 W "</td>"
 ;
 W "<td id=""msglk"" width=""38%"" style=""font-weight:bold;color:red"" >"
 W "</td>"
 ;
 W "</tr>",!
 W "</table>",!
 ;
 I $$^W4TABLET=2 G TBLPHONE ; 
 ; 
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea"" "
  W " cellpadding=""10"" width=""98%"" border=""0"" dir="""_$$^%W1DIR_""" "
 W ">",!
 ;
 W "<tr>" D NAME,GROUP W "</tr>",!
 ;
 W "<tr>",!
 D MAZAV
 D HESHBON
 W "</tr>",!
 ;
 W "<tr>"
 D CONTACTMAN
 D ROLE
 W "</tr>",!
 ;
 W "<tr>",!
 D NMB
 D PELE
 W "</tr>",!
 ;
 W "<tr>"
 D EMAIL("EMAIL")
 D FAX
 W "</tr>",!
 ;
 W "<tr>"
 D CONTACTMAN1
 D TEL1
 W "</tr>",!
 ;
 W "<tr>"
 D 
 .S ZW="" I $$US1 S ZW=$$ZW
 .D EMAIL("EMAIL1",ZW)
 W "</tr>",!
 ;
 W "<tr>"
 D CITY
 D STREET
 W "</tr>",!
 ;
 W "<tr>",!
  D TD W "&nbsp;"_$$ZW_$$^%W1DICT("HOME")_"</td>"
   W "<td "_$$^%W1ALIGN_">"
   W "<table border=""0"">"
    W "<tr "_$$^%W1ALIGN_" >"
     D HOME
     D FLAT
     D ENTRANCE
     D FLOOR
    W "</tr>",!
   W "</table>",!
  W "</td>"
  D COMMENT
 W "</tr>",!
 ;
 W "<tr>",!
  D MIKUD
  D CMNTIN
 W "</tr>",!
 ;
 W "<tr>",!
 D TZ,YOMH
 W "</tr>",!
 ;
 I '$$^W4LKH D
 .W "<tr>",!
 .D ISCR,ISCH
 .W "</tr>",!
 .W "<tr>",!
 .D ASM,HBNOW
 .W "</tr>",!
 .I $$MSL^W4PRM D
 ..W "<tr>",!
 ..D BIGTM
 ..D TMBLIMH
 ..W "</tr>",!
 .W "<tr>",!
 .D ORDLIST,ORDCONT
 .W "</tr>",!
 .;
 W "<tr>",!
 D GDCR
 D GDAY
 W "</tr>",!
 ;
 W "<tr>",!
 D SHOTEF
 D IFHBMAIL
 W "</tr>",!
 ;
 W "<tr>",!
 D ITRA,ITRAH
 W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;;W "<br>",!
 ;
 D DIVBUT 
 ;
 I $$KBVRT^W4PRM D ^W4KBABC
 Q
 ;
CODE D TD W "&nbsp;"_$$ZW_$$^%W1DICT("USERCODE")_"<br>"
  W "<span style=""font-size:"_$$^W3FSZ(8)_";color:darkblue"">"_$$^%W1DICT("TELRECOMMEND")_"</span>"
 W "</td>",!
 ;
 W "<td width=""20%"" >"
  W "<div style=""display:inline-flex;align-items:center"">"
   D INPC("CODE",$$^W4KF(120),14)
  W $$NBSP^%L1FRM(3)_"<img id=""filter"" style=""width:25px;width:24px"" src=""w3filter.jpg"""
  W " "_$$^W4TOUCH_"=""Find('CODE','CODE!','LKH')"" >",!
  W "</div>" 
 W "</td>"
 ;
 W "<td "_$$^%W1ALIGN_" >"
  D ROUNDBUT^%W1JS("rbtfree",$$^%W1DICT("FREE"),"Free()","color:green","wh,22")
 W "</td>",!
 ;
 I '$G(%ARG("NOSEARCH")) D
 .W "<td "_$$^%W1ALIGN_" >"
 . D ROUNDBUT^%W1JS("rbtfind",$$^%W1DICT("SEARCH"),"Search()","color:blue","wh,22")
 .W "</td>",!
 ;
 D BACK
 Q
 ;
HESHBON D TD W "&nbsp;"_$$^%W1DICT("ACCOUNTMG")_"</td><td>&nbsp;"
 I $$^W4TABLET=2 W "&nbsp;"
 D INP("HESB",$$^W4KF(100),12,"LTR")
 Q
 ;
NMB D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL")_"</td><td>"
 W "<table><tr><td>"
 I $$^W4TABLET=2 W "&nbsp;"
 D INP("NMB",$$^W4KF(120),14,"LTR")
 D SHLUHA
 W "</tr></table></td>"
 Q
 ;
SHLUHA ;
 D TD W "&nbsp;"_$$^%W1DICT("SHLUHA")_"</td><td>&nbsp;"
 I $$^W4TABLET=2 W "&nbsp;"
 D INP("SHLUHA",$$^W4KF(50),4,"LTR")
 Q
 ;
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td>"
 W "<td>&nbsp;"
 I $$^W4TABLET=2 W "&nbsp;"
 D INP("PELE",$$^W4KF(100),12,"LTR")
 Q
 ;
 Q
 ;
NAME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("NAME")_"</td><td>&nbsp;&nbsp;"
 D INP("NAME","95%",45,$$^%W1DIR)
 Q
 ;
CONTACTMAN D TD W "&nbsp;"_$$^%W1DICT("CONTACTMAN")_"</td><td>&nbsp;&nbsp;"
 D INP("CONTACTMAN",$$^W4KF(160),30,$$^%W1DIR)
 Q
 ;
CONTACTMAN1 ;
 N ZW S ZW=" "
 I $$US1 S ZW=$$ZW
 D TD W ZW_$$^%W1DICT("CONTACTMAN1")_"</td>"
 W "<td>&nbsp;&nbsp;"
 D INP("CONTACTMAN1",$$^W4KF(160),30,$$^%W1DIR)
 Q
 ;
TEL1 ;
 N ZW S ZW=$$ZW I '$$US1 S ZW=""
  D TD W "&nbsp;"_ZW_$$^%W1DICT("TEL")_"</td><td> &nbsp;"
  I $$^W4TABLET=2 W "&nbsp;"
  D INP("PELE1",$$^W4KF(120),14,"LTR")
 W " </td>"
 Q
 ;
SHLUHA1 ;
 D TD W "&nbsp;"_$$^%W1DICT("SHLUHA")_"</td><td>&nbsp;"
 D INP("SHLUHA1",$$^W4KF(50),4,"LTR")
 Q
 ;
ROLE D TD W "&nbsp;"_$$^%W1DICT("ROLE")_"</td><td>&nbsp;"
 I $$^W4TABLET=2 W "&nbsp;"
 D INP("ROLE",$$^W4KF(160),30,$$^%W1DIR)
 Q
 ;
ROLE1 D TD W "&nbsp;"_$$^%W1DICT("ROLE")_"</td><td>&nbsp;&nbsp;"
 D INP("ROLE1",$$^W4KF(160),30,$$^%W1DIR)
 Q
 ;
GROUP D TD W "&nbsp;"_$$^%W1DICT("CUSTGROUP")_"</td>"
 W "<td id=""TDGROUP"">&nbsp;"
  I $$^W4TABLET=2 W "&nbsp;"
  W "<select id=""GROUP"" onChange=""ChangeGroup()"">",!
   W $$GROUPSEL($G(CODE)),!
  W "</select>",!
  W "<input type=""button"" value="""_$$^%W1DICT("EDIT")_""" "
  W " style=""color:blue"" "
  W " onClick=""GroupEdit()"" "
  W ">&nbsp;&nbsp;"
  W "<span style=""color:black"" id=""AH"">"_$$^%W1DICT("DISCONT")_" "_$S($G(CODE):$$AH^W4L(CODE)_" %",1:"")_"</span>"
 W "</td>",!
 Q
 ;
GROUPSEL(CODE) ;
 N SELECTED,SEL
 S SEL=""
 N N S N="" F  S N=$O(@$$^W4GL("SUGL")@(N)) Q:N=""  D
 .S SELECTED=""
 .I $G(CODE),$$SUGL^W4L(CODE)=N S SELECTED=" selected=""selected"""
 .S SEL=SEL_"<option value="""_N_""" "_SELECTED_" >"_N_" "_$$H2U^%L1FRM($G(@$$^W4GL("SUGL")@(N)))_"</option>"
 Q SEL
 ;
STREET D TD W "&nbsp;"_$$ZW_$$^%W1DICT("STREET")_"</td>"
 W "<td colspan=""1"">&nbsp;"
 I $$^W4TABLET=2 W "&nbsp;"
 D INP("STREET","95%",50,$$^%W1DIR)
 Q
 ;
HOME ;;D TD W "&nbsp;"_$$ZW_$$^%W1DICT("HOME")_"</td>"
 W "<td "_$$^%W1ALIGN_">"
 I $$^W4TABLET=2 W "&nbsp;&nbsp;"
 D INP("HOME",$$^W4KF(50),5,"LTR")
 Q
 ;
FLAT D TD W "&nbsp;"_$$^%W1DICT("FLAT")_"</td><td>&nbsp;"
 I $$^W4TABLET=2 W "&nbsp;"
 D INP("FLAT",$$^W4KF(60),5,"LTR")
 Q
 ;
ENTRANCE D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("ENTRANCE",$$^W4KF(60),5,$$^%W1DIR)
 Q
 ;
FLOOR D TD W "&nbsp;"_$$^%W1DICT("FLOOR")_"</td><td>&nbsp;"
 I $$^W4TABLET=2 W "&nbsp;"
 D INP("FLOOR",$$^W4KF(60),5,$$^%W1DIR)
 Q
 ;
CITY D TD W "&nbsp;"_$$ZW_$$^%W1DICT("CITY")_"</td>"
 W "<td>&nbsp;&nbsp;"
 N RKV S RKV="CITY"
 ;
 I $D(@$$^W4GL("P1IR"))>9,'$$CITYINPUT^W4PRM D  Q
 .W "<select"
 .W " name="""_RKV_""" id="""_RKV_""""
 .W " tabindex=""4"""
 .W " onChange=""ChangeCity()"" >",!
 .W "<option>&nbsp;</option>",!
 .N N S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D
 ..N IR S IR=$G(^(N))
 ..W "<option value='"_N_"'"
 ..I IR=$$CITY^W4L(CODE) W " selected=""selected"""
 ..W " >"_$$H2U^%L1FRM(IR)_"</option>",!
 .W "</select>",!
 ;
 ;;D INP("CITY",120,20,$$^%W1DIR)
 D INPCT
 W "</td>",!
 Q
 ;
INPCT ;
 W "<input type=""text"" size=""20"" "  ;;style=""width:180px"
 W ";text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 W " dir="""_$$^%W1DIR_""""
 N VL S VL="" I $G(CODE) S VL=$$H2U^%L1FRM($TR($$CITY^W4L(CODE),"-"," "))
 W " name=""CITY"" id=""CITY"" value="""_VL_""""
 W " tabindex=""4"""
 W " onChange=""ChangeCity()"" "
 ;
 I $$CITYINPUT^W4PRM,$$CITIESTABLE D
 .W " OnKeyPress=""KeyPressCity(event,this,'45%','300px')"" "
 Q
 ;
GLCITY(STAM) ;
 Q $$^W4GL("P1IR")
 ;
CITIESTABLE(STAM) ; 
 I $D(@$$GLCITY)>9 Q 1
 Q 0
 ;
MIKUD D TD W "&nbsp;"_$$^%W1DICT("ZIP")_"</td><td>&nbsp;&nbsp;"
 D INP("MIKUD",$$^W4KF(80),8,"LTR")
 Q
 ;
TZ N ZW S ZW=" "
 I $$MUSTTZ^W4PRM S ZW=$$ZW
 D TD W "&nbsp;"_ZW_$$^%W1DICT("BUSINESSID")_"</td><td>&nbsp;&nbsp;"
 D INP("TZ",$$^W4KF(120),10,"LTR")
 Q
 ;
COMMENT D TD W "&nbsp;"_$$^%W1DICT("COMMENT2ADR")_"</td>"
 W "<td dir="""_$$^%W1DIR_""">&nbsp;&nbsp;"
  W "<textarea cols=""36"" rows=""2"" id=""COMMENT"" >"
   N RKV S RKV=$$RKV("COMMENT")
   I $TR(RKV," ","")="&nbsp;" S RKV=""
   W $$H2U^%L1FRM(RKV)
  W "</textarea>",!
 W "</td>"
 Q
 ;
CMNTIN D TD W "&nbsp;"_$$^%W1DICT("COMMENTIN")_"</td>"
 W "<td dir="""_$$^%W1DIR_""">&nbsp;&nbsp;"
  W "<textarea cols=""36"" rows=""2"" id=""CMNTIN"" >"
   N RKV S RKV=$$RKV("CMNTIN")
   I $TR(RKV," ","")="&nbsp;" S RKV=""
   W $$H2U^%L1FRM(RKV)
  W "</textarea>",!
 W "</td>"
 Q
 ;
EMAIL(ID,ZW) D TD
 S:$G(ZW)="" ZW=" "
 W ZW_$$^%W1DICT(ID)_"</td><td>&nbsp;&nbsp;"
 N EMAIL X "S EMAIL=$$"_ID_"^W4L(CODE)"
 D INP(ID,"95%",60,"LTR")
 Q
 ;
FAX D TD W "&nbsp;"_$$^%W1DICT("FAX")_"</td><td>&nbsp;"
 I $$^W4TABLET=2 W "&nbsp;"
 D INP("FAX",$$^W4KF(120),14,"LTR")
 Q
 ;
YOMH D TD
 W "&nbsp;"_$$^%W1DICT("BIRTHDAY")_"</td>"
 ;
 W "<td " ;;dir=""LTR"""
 ;;I $$^%W1DIR="RTL" W " align=""right"""
 W " >"
 S %W1DAT("ALIGN")=$S($$^%W1DIR="RTL":"right",1:"left")
 I $$^W4TABLET=2 W "&nbsp;&nbsp;"
 D INP("YOMH",$$^W4KF(8),8,"D")
 Q
 ;
MAZAV ;
 D TD
  W "&nbsp;"_$$^%W1DICT("CUSTCLOSED")_"</td><td>&nbsp;&nbsp;"
  W "<input type=""checkbox"" id=""MAZAV"" "_$S('$$RKV("MAZAV")&$$D^W4L(CODE):" checked=""checked""",1:"")_" />"
  ;
  W $$NBSP^%L1FRM(10)
  ;
  W $$^%W1DICT("LKHR")_"&nbsp;&nbsp;"
  ;
  N MAIN,MAIN1 S MAIN=$$LKHR^W4L(CODE),MAIN1=$$LKHR1^W4L(CODE)
  W "<input type=""text"" id=""LKHR"" value="""_MAIN_""" onChange=""ShowFind1('LKHR','LKHR1')"" />"
  ; 
  W "&nbsp;&nbsp;<img id=""filter1"" src=""w3filter.jpg"""
  W " "_$$^W4TOUCH_"=""Find('LKHR','LKHR','LKH','0','LKHR1')"" >",!
  ;
  W "&nbsp;&nbsp;<span id=""LKHR1"">"_$$H2U^%L1FRM(MAIN1)_"</span>"
  W "</td>",!
 Q
 ;
 ;
ISCR ;
 D TD
 W "&nbsp;"_$$^%W1DICT("ISCR")_"</td><td>&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""ISCR"" "_$S($$RKV("ISCR"):" checked=""checked""",1:"")
  I $$CHNISCR^W4PRM D
  .W " onClick=""ShowPsw('CHNISCR')"" " 
 W " />"
 W "</td>",!
 Q
 ;
ISCH ;
 D TD
 W "&nbsp;"_$$^%W1DICT("ISCH")_"</td><td>&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""ISCH"" "_$S($$RKV("ISCH"):" checked=""checked""",1:"")_" />"
 W "</td>",!
 Q
 ;
HBNOW ;
 D TD
 W "&nbsp;"_$$^%W1DICT("HBNOW")_"</td>"
 W "<td width=""15%"">&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""HBNOW"" "
 N VL S VL=""
 D
 .I $$RKV("HBNOW") S VL=" checked=""checked"" " Q
 .I $G(CODE),$$HBNOW^W4L(CODE)="",$$HBNOWDFL^W4PRM D  Q
 ..S VL=" checked=""checked"" "
 W VL_" />"
 W "</td>",!
 Q
 ;
ASM ;
 D TD
 W "&nbsp;"_$$^%W1DICT("ASM")_"</td><td>&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""ASM"" "
  W $S($$RKV("ASM"):" checked=""checked""",1:"")_" />"
 
  W $$NBSP^%L1FRM(5)
  W $$^%W1DICT("INPUTCRCARDREMOTE")
  W "<input type=""checkbox"" id=""CAREMOTE"" "
   W $S($$RKV("CAREMOTE"):" checked=""checked""",1:"")
  W " />",!
 W "</td>",!
 Q
 ;
BIGTM ;
 D TD
  W "&nbsp;"_$$^%W1DICT("BIGTM")_"</td><td>&nbsp;&nbsp;"
  W "<input type=""checkbox"" id=""BIGTM"" "
   W $S($$RKV("BIGTM"):" checked=""checked""",1:"")_" />"
 W "</td>",!
 Q
 ;
TMBLIMH ;
 D TD
  W "&nbsp;"_$$^%W1DICT("PRINTDLVDOCWITHOUTPRICE")_"</td><td>&nbsp;&nbsp;"
  ;W "<input type=""checkbox"" id=""TMBLIMH"" "
  ; W $S($$RKV("TMBLIMH"):" checked=""checked""",1:"")_" />"
  W "<select id=""TMBLIMH"">"
   W "<option value=""0"" "_$$CHKTMBLIMH(0)_" >"_$$^%W1DICT("DEFAULTPRM")_"</option>",!
   W "<option value=""1"" "_$$CHKTMBLIMH(1)_" >"_$$^%W1DICT("ALWAYSNOTPRC")_"</option>",!
   W "<option value=""2"" "_$$CHKTMBLIMH(2)_" >"_$$^%W1DICT("ALWAYSPRC")_"</option>",!
  W "</select>",!
 W "</td>"
 Q
 ;
 ;
ORDLIST ;
 D TD
  W "&nbsp;"_$$^%W1DICT("INVCORDLIST")_"</td><td>&nbsp;&nbsp;"
  W "<select id=""ORDLIST"">"
   W "<option value=""1"" "_$$CHECKORDLIST(1)_" >"_$$^%W1DICT("PRINTINORGONLY")_"</option>",!
   W "<option value=""2"" "_$$CHECKORDLIST(2)_" >"_$$^%W1DICT("PRINTINORGANDCOPY")_"</option>",!
   W "<option value=""0"" "_$$CHECKORDLIST(0)_" >"_$$^%W1DICT("NOPRINT")_"</option>",!
  W "</select>",!
 W "</td>",!
 Q
 ;
ORDCONT ;
 D TD
  W "&nbsp;"_$$^%W1DICT("INVCORDCONT")_"</td><td>&nbsp;&nbsp;"
  W "<select id=""ORDCONT"">"
   W "<option value=""1"" "_$$CHECKORDCONT(1)_" >"_$$^%W1DICT("PRINTINORGONLY")_"</option>",!
   W "<option value=""2"" "_$$CHECKORDCONT(2)_" >"_$$^%W1DICT("PRINTINORGANDCOPY")_"</option>",!
   W "<option value=""0"" "_$$CHECKORDCONT(0)_" >"_$$^%W1DICT("NOPRINT")_"</option>",!
  W "</select>",!
 W "</td>",!
 Q
 ;
 ;
ITRA ;
 D TD N ITRA S ITRA="&nbsp;"
 I $G(CODE) S ITRA=$J($$ITRA^W4L(CODE),2,2)
 W "&nbsp;"_$$^%W1DICT("ITRA")_"</td><td dir=""LTR"" "_$$^%W1ALIGN_" >&nbsp;&nbsp;"
 I $G(CODE) W "<span style=""color:"_$S(ITRA<0:"red",1:"black")_";font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"_$J($$ITRA^W4L(CODE),2,2)_"</span>"
 W "</td>",!
 Q
 ;
ITRAH ;
 D TD N ITRAH S ITRAH="&nbsp;"
 I $G(CODE) S ITRAH=$J($$CBH^W4KLOST(CODE,+$H),2,2)
 W "&nbsp;"_$$^%W1DICT("ITRAH")_"</td><td dir=""LTR"" "_$$^%W1ALIGN_" >&nbsp;&nbsp;"
 I $G(CODE) W "<span style=""color:"_$S(ITRAH<0:"red",1:"black")_";font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"_ITRAH_"</span>"
 W "</td>",!
 Q
 ;
GDCR ;
 D TD
 I '$$^W4LKH D
 .W "&nbsp;"_$$^%W1DICT("GDCR")_"</td><td>&nbsp;&nbsp;"
 . W "<input id=""GDCR"" type=""text"" maxlength=""10"" "
 . W "style=""text-align:right"" dir=""LTR"" size=""10"" "
 . N GDCR S GDCR=$$GDCR^W4L(CODE)
 . I '$$D^W4L(CODE) W " onFocus=""this.value='"_$G(@$$^W4PRM@("DFLTCR"),2000)_"'"" "
 . W "onClick=""this.select()"" value="""_$J(GDCR,2,2)_"""/>"
 I $$^W4LKH W "&nbsp;"
 W "</td>",!
 Q
 ;
GDAY ;
 D TD
 I '$$^W4LKH D
 .W "&nbsp;"_$$^%W1DICT("GDAY")_"</td><td>&nbsp;&nbsp;"
 . W "<input id=""GDAY"" type=""text"" maxlength=""10"" style=""text-align:right"" dir=""LTR"" size=""10"" onClick=""this.select()"" value="""_$$GDAY^W4L(CODE)_"""/>"
 I $$^W4LKH W "&nbsp;"
 W "</td>",!
 Q
 ;
SHOTEF ;
 D TD
 W "&nbsp;"_$$^%W1DICT("SHOTEF")_"</td><td>&nbsp;&nbsp;"
  W "<input id=""SHOTEF"" type=""text"" maxlength=""2"" "
  W " style=""text-align:right"" dir=""LTR"" size=""2"" "
  W " onClick=""this.select()"" value="""_$$SHOTEF^W4L(CODE)_""" />"
 W "</td>",!
 Q
 ;
IFHBMAIL ;
 D TD
 W "&nbsp;"_$$^%W1DICT("IFHBMAIL")_"</td><td>&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""IFHBMAIL"" "_$S($$RKV("IFHBMAIL"):" checked=""checked""",1:"")_" />"
 W "</td>",!
 Q
 ;
ZW(STAM) Q "<span style=""color:red"">*</span>"
 ;
TD ;
 W "<td "_$S($D(TDWIDTH):" width="""_TDWIDTH_"""",1:"")
 I $D(TDDIR) W " dir="""_TDDIR_""""
 I $D(TDSPAN) W " colspan="""_TDSPAN_""""
 I $D(TDALIGN) W " align="""_TDALIGN_""""
 I '$D(TDALIGN) W " align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""""
 W " >",!
 K TDSPAN,TDWIDTH,TDALIGN,TDDIR
 Q
 ;
INP(RKV,WD,SIZE,DIR) ;
 ;;I $$^W4TABLET=2 S WD=WD+5
 I $G(PRM)="IN",DIR'="D" D
 .W "<input type=""text"" maxlength="""_SIZE_""""
 .W " style=""width:"_WD
 .I $$^%W1DIR="RTL",RKV'="EMAIL" W ";text-align:right"
 .W """"
 .W " dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""""
 .
 .N RKVL S RKVL=$$RKV(RKV,DIR)
 .
 .D
 ..I RKV="HOME",$G(HOME) W " value="""_HOME_"""" Q
 ..
 ..I RKV="STREET" D
 ...N VL S VL=$$RKV(RKV)
 ...W " onFocus=""noIfrHide=1"""
 ...I $D(^[$$^W3MAIN]P1STREET($$COUNTRY^W3PRM))>9 W " onKeyUp=""FindStreet(this)"""
 ..
 ..W " value="""_RKVL_""""
 .
 .I RKV["EMAIL" D
 ..W " onKeyUp=""EnglishOnly(event,"_RKV_")"""
 .
 .W " />",!
 ;
 I $G(PRM)="IN",DIR="D" D
 .I '$G(CODE) D ^%W1DAT("YOMH","-","") Q
 .N %W1DAT S %W1DAT("NODAY")=""
 .D ^%W1DAT("YOMH",$$RKV(RKV),"") Q
 ;
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0)_"<a/>"
 ;
 I RKV="TZ" D
 .W "&nbsp;&nbsp;"
 .W $$^%W1DICT("CHECKID")
 .W " <input type=""checkbox"" id=""chktz"" "_$S($$RKV("CHKTZ"):"checked=""checked"" ",1:"")_" />"
 ;
 W "</td>",!
 Q
 ;
INPC(RKV,WD,SIZE) ;
 I $G(PRM)="IN" D
 .N CD S CD=$$GET^%W1PRM("CODE")
 .I CD["!" S CODE=$P(CD,"!")
 .I $G(CODE)="",PRNEW=1 S CODE=$$RKV("NMB","LTR")
 .I PRNEW,'$$DEFISLK^W4PRM S CODE=$$CLR^W4CDLK(CODE)
 .W "<input type=""text"" maxlength="""_SIZE_""" "
 .W "style=""width:"_WD_";text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")
 .W """"
 .W " dir=""LTR"" name="""_RKV_""" id="""_RKV_""" value="""_CODE_""""
 .W " onKeyPress=""KeyPress(this,event)"""
 .W " onChange=""Find('CODE','CODE','LKH')"" >",!
 ;
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0) ; NOM
 Q
 ;
RKV(FLD,DIR)
 N A
 I $$P(FLD)'="",$$D^W4L(CODE) Q $$P(FLD)
 ;
 I $$P(FLD)'="" Q $$P(FLD)
 ;
 Q "&nbsp;"
 ;
P(FLD)
 N OK S OK=0
 I $G(CODE)="" Q ""
 I '$$D^W4L(CODE) Q ""
P1 I FLD="CODE" Q $G(CODE)
 I FLD="NMB" Q $$TELB^W4L(CODE)
 I FLD="SHLUHA" Q $$SHLUHA^W4L(CODE)
 I FLD="NAME" Q $$H2U^%L1FRM($$LKH^W4L(CODE))
 I FLD="MAZAV" Q $$MAZAV^W4L(CODE)
 I FLD="PELE" Q $$PELE^W4L(CODE)
 I FLD="STREET" Q $$H2U^%L1FRM($$KTV^W4L(CODE))
 I FLD="HOME" Q $$BAIT^W4L(CODE)
 I FLD="FLAT" Q $$DIRA^W4L(CODE)
 I FLD="ENTRANCE" Q $$H2U^%L1FRM($$CNISA^W4L(CODE))
 I FLD="FLOOR" Q $$H2U^%L1FRM($$KOMA^W4L(CODE))
 I FLD="CITY" Q $$H2U^%L1FRM($$IR^W4L(CODE))
 I FLD="COMMENT" Q $$H2U^%L1FRM($$CMNT^W4L(CODE))
 I FLD="CMNTIN" Q $$H2U^%L1FRM($$CMNTIN^W4L(CODE))
 I FLD="EMAIL" Q $$EMAIL^W4L(CODE)
 I FLD="FAX" Q $$FAX^W4L(CODE)
 I FLD="YOMH" Q $$JOMH^W4L(CODE)
 I FLD="ISCR" Q $$ISCR^W4L(CODE)
 I FLD="ISCH" Q $$ISCH^W4L(CODE)
 I FLD="ASM" Q $$ASM^W4L(CODE)
 I FLD="HBNOW" Q $$HBNOW^W4L(CODE)
 I FLD="BIGTM" Q $$BIGTM^W4L(CODE)
 I FLD="TMBLIMH" Q $$TMBLIMH^W4L(CODE)
 I FLD="ORDLIST" Q $$ORDLIST^W4L(CODE)
 I FLD="ORDCONT" Q $$ORDCONT^W4L(CODE)
 I FLD="GDCR" Q $$GDCR^W4L(CODE)
 I FLD="GDAY" Q $$GDAY^W4L(CODE)
 I FLD="COMP" Q $$H2U^%L1FRM($$COMP^W4L(CODE))
 I FLD="HESB" Q $$H2U^%L1FRM($$HESB^W4L(CODE))
 I FLD="TZ" Q $$TZ^W4L(CODE)
 I FLD="CHKTZ" Q $$CHKTZ^W4L(CODE)
 I FLD="MIKUD" Q $$MIKUD^W4L(CODE)
 I FLD="CONTACTMAN" Q $$H2U^%L1FRM($$CONTACTMAN^W4L(CODE))
 I FLD="CONTACTMAN1" Q $$H2U^%L1FRM($$CONTACTMAN1^W4L(CODE))
 I FLD="ROLE" Q $$H2U^%L1FRM($$ROLE^W4L(CODE))
 I FLD="ROLE1" Q $$H2U^%L1FRM($$ROLE1^W4L(CODE))
 I FLD="PELE1" Q $$PELE1^W4L(CODE)
 I FLD="EMAIL1" Q $$EMAIL1^W4L(CODE)
 I FLD="IFHBMAIL" Q $$IFHBMAIL^W4L(CODE)
 I FLD="CAREMOTE" Q $$CAREMOTE^W4L(CODE)
 Q ""
 ;
 ;
VW ;
 N PRM S PRM="VW"
 W "<div align=""center"" >",!
 W "<table width=100% dir="""_$$^%W1DIR_""" >",!
 W "<tr>" D NMB
 D PELE
 D NAME
 W "</tr><tr>",!
 D STREET
 D HOME
 D FLAT
 D ENTRANCE
 D FLOOR
 W "</tr>",!
 W "</table>",!
 ;
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
 D CITY
 D COMMENT,YOMH
 W "</tr>",!
 W "<tr>"
 D EMAIL("EMAIL")
 D EMAIL("EMAIL1")
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVE(PRM) ;
 N MC,I
 S MC="CODE~NAME!H~NMB~SHLUHA~PELE~EMAIL~FAX~STREET!H~HOME~FLAT~ENTRANCE"
 S MC=MC_"~FLOOR~CITY!H~COMMENT!H~YOMH~HESB~MIKUD~TZ~GROUP~GDCR~GDAY~CONTACTMAN!H~ROLE!H"
 S MC=MC_"~CONTACTMAN1!H~ROLE1!H~PELE1~EMAIL1~SHOTEF"
 S MC=MC_"~MAZAV~ISCR~ISCH~ASM~HBNOW~ORDLIST~ORDCONT~CADFLT~MM~YY~CVV"
 S MC=MC_"~TZCA~CMNTIN!H"
 S MC=MC_"~CHKTZ~BIGTM~TMBLIMH~IFHBMAIL~LKHR~PRIVATE~CAREMOTE"
 ;
 D KILL^%W3DEB("W4CUSTTB")
 D PUT^%W3DEB("W4CUSTTB","PRM=PRM")
 ;
 F I=1:1:$L(MC,"~") D
 .N FLD,RG,VL
 .S FLD=$P(MC,"~",I)
 .S RG=$P(FLD,"!",2),FLD=$P(FLD,"!")
 .S VL=$TR($P(PRM,"~",I),$C(160)_"?","")
 .S VL=$$CLEAR^%L1FRM(VL)
 .S VL=$$CNWEB^%L1FRM(VL)
 .S VL=$TR(VL,"\*","/X")
 .I RG="H"&($$^%W1DIR="RTL") S VL=$$INVH^%L1FRM(VL)
 .N A,A1,J S A=$$SPA^%L1FRM(VL)
 .S A1="" F J=1:1:$L(A) D
 ..N SMB S SMB=$E(A,J)
 ..I $A(SMB)<32!($A(SMB)>122) Q
 ..S A1=A1_SMB
 .S @FLD=A1
 ;
 ;;S ^AA("W4CUSTTB","MC")=MC
 ;;S ^AA("W4CUSTTB","PRM")=PRM
 ;;S ^AA("W4CUSTTB","LKHR")=LKHR
 ;
 I CITY?1N.N,$D(@$$^W4GL("P1IR")@(CITY)) S CITY=^(CITY)
 ;
 I $G(CODE)="" Q "CODE!D"
 ;
 N LSMB S LSMB=" " I '$$DEFISLK^W4PRM S LSMB=LSMB_"-"
 S CODE=$TR(CODE,LSMB,"")
 ;
 I $L(CODE)<4 Q "CODE!D"
 I '$$TEL(NMB,"M") Q "TEL!D"
 I $L(PELE),'$$TEL(PELE) Q "PELE!D"
 I HOME'?1N.E,HOME'="." Q "HOME!D"
 I '$L(CITY) Q "CITY!D"
 I '$L(NAME) Q "NAME!D"
 I '$L(STREET) Q "STREET!D"
 I '$L(GROUP) Q "GROUP!D"
 I '$$TEL(FAX) Q "FAX!D"
 I '$$N(TZ) Q "TZ!D"
 I $$MUSTTZ^W4PRM,'$L(TZ),'$G(PRIVATE) Q "TZ!D"
 I CHKTZ,$L(TZ),'$$^W4TZ(TZ) Q "TZ!D"
 I $$US1&'$G(PRIVATE),'$L(CONTACTMAN1) Q "CONTACTMAN1!D"
 I $$US1&'$G(PRIVATE),'$$TEL(PELE1) Q "PELE1!D"
 I $$US1&'$G(PRIVATE),'$L($P($P(EMAIL1,"@",2),".",2)) Q "EMAIL1!D"
 ;I '$L($P($P(EMAIL,"@",2),".",2)) Q "EMAIL!D"
 ;
PUT21 N RZD S RZD="*" Q:NAME=""  Q:CODE=""
 I $$DELIS^W4PRM,$G(ISCR)="k"!$G(ISCR),$G(ORDLIST)="" S ORDLIST=2
 S CADFLT=$P(CADFLT,"^")_"^"_MM_"^"_YY_"^"_CVV_"^"_TZCA
 N ST S ST="LKH="_NAME_"<>MAZAV="_'$G(MAZAV)_"<>KTV="_STREET_"<>HESB="_HESB
 S ST=ST_"<>TELB="_NMB_"<>SHLUHA="_SHLUHA_"<>DIRA="_FLAT
 S ST=ST_"<>KOMA="_FLOOR_"<>BAIT="_HOME_"<>CNISA="_ENTRANCE_"<>CMNT="_COMMENT
 S ST=ST_"<>IR="_CITY_"<>MIKUD="_$G(MIKUD)_"<>TZ="_TZ_"<>CHKTZ="_CHKTZ_"<>PELE="_$G(PELE)
 S ST=ST_"<>EMAIL="_EMAIL_"<>FAX="_FAX_"<>JOMH="_$G(YOMH)_"<>SUGL="_$G(GROUP)
 S ST=ST_"<>CONTACTMAN="_CONTACTMAN_"<>ROLE="_ROLE
 S ST=ST_"<>CONTACTMAN1="_CONTACTMAN1_"<>ROLE1="_ROLE1
 S ST=ST_"<>PELE1="_PELE1_"<>EMAIL1="_EMAIL1_"<>SHOTEF="_SHOTEF
 S ST=ST_"<>GDCR="_GDCR_"<>GDAY="_GDAY_"<>ISCR="_ISCR_"<>ISCH="_$G(ISCH)_"<>ASM="_$G(ASM)
 S ST=ST_"<>HBNOW="_HBNOW_"<>BIGTM="_BIGTM_"<>ORDLIST="_ORDLIST_"<>ORDCONT="_ORDCONT
 S ST=ST_"<>CADFLT="_CADFLT
 S ST=ST_"<>CMNTIN="_CMNTIN
 S ST=ST_"<>TMBLIMH="_TMBLIMH
 S ST=ST_"<>IFHBMAIL="_IFHBMAIL
 S ST=ST_"<>PRIVATE="_PRIVATE
 S ST=ST_"<>CAREMOTE="_CAREMOTE
 ;
 D PUT^%W3DEB("W4CUSTTB-SAVE","ST=ST")
 ;
 D GL^W3L
 ;
 I '$D(@GL@(CODE)) D
 .I $$ISCR^W4L(CODE) D PUT2^W3L(CODE,"ISCR=1")
 .I $$ISCH^W4L(CODE) D PUT2^W3L(CODE,"ISCH=1")
 .N AH S AH=$$AH^W4L(CODE)
 .I AH S $P(@GL@(CODE,2),"*",7)=AH
 .S DATPTH=$$^%L1DC($H,1) D PUT2^W4L(CODE,"DATPTH="_DATPTH)
 ;
 D PUT2^W4L(CODE,ST)
 ;
 S MSD=$$GET^%W1PRM("MSD")
 I $G(MSD) D ^%S3GLSV(GL_"("""_CODE_""")",$$^W3FGIB(MSD))
 ;
 I $G(CODE) D
 .N LKHROLD S LKHROLD=$$LKHR^W4L(CODE)
 .I LKHROLD K @$$^W4GL("P1EZL")@(CODE),@$$^W4GL("P1EZLI")@(LKHROLD,CODE)
 .I $L(LKHR)<4 Q
 .S @$$^W4GL("P1EZL")@(CODE)=LKHR
 .S @$$^W4GL("P1EZLI")@(LKHR,CODE)=""
 ;
 Q 1
 ;
 ;
TEL(TEL,PR)
 I $G(PR)="M"!$L(TEL),$TR(TEL,"-","")'?7N.N Q 0
 Q 1
 ;
N(RKV,PR) ;
 I $G(PR)="M"!$L(RKV),RKV'?1N.N Q 0
 Q 1
 ;
FREE(STAM) ;
 N N
 N MIN S MIN=1000
 I $G(@$$^W4PRM@("MINNOMLK")) S MIN=^("MINNOMLK")
 F N=MIN:1 Q:'$D(@$$^W4GL("LKH")@(N))
 Q N
 ;
CHECKORDLIST(VL) ;
 I $$P("ORDLIST")=VL Q " selected=""selected"" "
 I $$P("ORDLIST")="",VL=1 Q " selected=""selected"" "
 Q ""
 ;
CHKTMBLIMH(VL) ;
 I $$P("TMBLIMH")=VL Q " selected=""selected"" "
 I $$P("TMBLIMH")="",VL=0 Q " selected=""selected"" "
 Q ""
 ;
CHECKORDCONT(VL) ;
 I +$$P("ORDCONT")=VL Q " selected=""selected"" "
 Q ""
 ;
 ;
DIVBUT ;
 W "<div id=""divbut"" dir="""_$$^%W1DIR_""" align=""center"">",!
 ;
 I $G(%ARG("CODE")) D DIVCARD
 ;
 W "<table dir="""_$$^%W1DIR_"""><tr>",!
 I $L($G(%ARG("CODE")))>3 D
 . W "<td>"
 .  D ROUNDBUT^%W1JS("rbtcontact",$$^%W1DICT("ADDCONTACTMANS"),"AddContactMans()","color:blue","wh,22")
 . W "</td>"
 .
 . W " <td align=""center"">",!
 .      D ROUNDBUT^%W1JS("reps",$$^%W1DICT("SHOWCUSTREPORT"),"ShowReport()","color:darkblue","wh,22")
 . W " </td>",!
 .
 . W " <td align=""center"">",!
 .      D ROUNDBUT^%W1JS("cred",$$^%W1DICT("CREDITCARD"),"CreditCard()","color:darkblue","wh,22")
 . W " </td>",!
 .
 .I $$CORR^W4PRM D 
 .. W " <td align=""center"">",!
 ..      D ROUNDBUT^%W1JS("corr",$$^%W1DICT("CORRESPONDENCE"),"Correspondence()","color:darkblue","wh,22")
 .. W " </td>",!
 .I '$$NETLK($G(%ARG("CODE"))) D
 .. W "<td>"
 ..      D ROUNDBUT^%W1JS("rbtsubm",$$^%W1DICT("SUBMIT"),"Submit('"_PRNEW_"','"_MSD_"')","color:green","wh,22")
 .. W "</td>",!
  ;
  D BACK
  ;
  W "</tr></table>",!
 W "</div>",!
 Q
 ;
BACK ; 
 W "<td>",!
  D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W "</td>"
 Q
 ;
DIVCARD ; 
 W "<table align=""center"" id=""divcred"" style=""visibility:hidden"" >",!
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("CREDITCARD")_" "
    W "<input type=""text"" id=""idcred"" "
     W " value="""_$$CADFLT^W4L(%ARG("CODE"))_""" "
    W ">",!
    W "</td>"
    ;
    W "<td>"
     W "MM "
     W "<input type=""text"" size=""2"" maxlength=""2"" id=""idmm"" "
      W " value="""_$$MMCA^W4L(%ARG("CODE"))_""" "
     W ">",!
    W "</td>"
    ;
    W "<td>"
     W "YY "
     W "<input type=""text"" size=""2"" maxlength=""2"" id=""idyy"" "
      W " value="""_$$YYCA^W4L(%ARG("CODE"))_""" "
     W ">",!
    W "</td>"
    ;
    W "<td>"
     W "CVV "
     W "<input type=""text"" size=""3"" maxlength=""3"" id=""idcvv"" "
      W " value="""_$$CVV^W4L(%ARG("CODE"))_""" "
     W ">",!
    W "</td>"
    ;
    W "<td>"
     W "ID "
     W "<input type=""text"" size=""9"" maxlength=""9"" id=""idtzca"" "
      W " value="""_$$TZCA^W4L(%ARG("CODE"))_""" "
     W ">",!
    W "</td>"
    ;
    W "<td width=""15%"" "_$$^%W1ALIGN_" >"
     D ROUNDBUT^%W1JS("close",$$^%W1DICT("CLOSE"),"CloseCrCard()","color:red","wh,22")
    W "</td>"
  W "</tr>",! 
 W "</table>",!
 Q
 ;
US1(STAM) ; 
 Q $$DELIS^W4PRM
 ;
 ;
TBLPHONE ; 
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea"" "
  W " cellpadding=""10"" width=""98%"" border=""0"" dir="""_$$^%W1DIR_""" "
 W ">",!
 ;
 N TDWIDTH S TDWIDTH="10%"
 W "<tr>" D NAME W "</tr>",!
 W "<tr>" D GROUP W "</tr>",!
 ;
 W "<tr>",!
 D MAZAV
 W "</tr>",!
 ;
 W "<tr>"
 D HESHBON
 W "</tr>"
 ;
 W "<tr>"
 D CONTACTMAN
 W "</tr>",!
 ;
 W "<tr>" 
  D ROLE
 W "</tr>",!
 ;
 W "<tr>",!
  D NMB
 W "</tr>",!
 ;
 W "<tr>"
  D PELE
 W "</tr>",!
 ;
 W "<tr>"
  D EMAIL("EMAIL")
 W "</tr>",!
 ;
 W "<tr>"
  D FAX
 W "</tr>",!
 ;
 W "<tr>"
  D CONTACTMAN1
 W "</tr>",!
 ;
 W "<tr>"
  D TEL1
 W "</tr>",!
 ;
 W "<tr>"
 D 
 .S ZW="" I $$US1 S ZW=$$ZW
 .D EMAIL("EMAIL1",ZW)
 W "</tr>",!
 ;
 W "<tr>"
  D CITY
 W "</tr>",!
 ;
 W "<tr>"
  D STREET
 W "</tr>",!
 ;
 W "<tr>",!
  D TD W "&nbsp;"_$$ZW_$$^%W1DICT("HOME")_"</td>"
  D HOME
 W "</tr>",!
 ;
 W "<tr>"
  D FLAT
 W "</tr>",! 
 ;
 W "<tr>",!
  D ENTRANCE
 W "</tr>",!
 ; 
 W "<tr>"
  D FLOOR
 W "</tr>",!
 ;
 W "<tr>"
  D COMMENT
 W "</tr>",!
 ;
 W "<tr>",!
  D MIKUD
 W "</tr>",!
 ;
 W "<tr>"
  D CMNTIN
 W "<tr>",!
 ;
 W "<tr>"
  D TZ
 W "</tr>",!
 ;
 W "<tr>"
  D YOMH
 W "</tr>",!
 ;
 I '$$^W4LKH D
 .W "<tr>",!
 .D ISCR
 .W "</tr>",!
 .
 .W "<tr>"
 . D ISCH
 .W "</tr>",!
 .
 .W "<tr>",!
 .D ASM
 .W "</tr>",!
 .
 .W "<tr>" 
 . D HBNOW
 .W "</tr>",!
 .
 .I $$MSL^W4PRM D
 ..W "<tr>",!
 .. D BIGTM
 ..W "</tr>",!
 ..
 ..W "<tr>"  
 .. D TMBLIMH
 ..W "</tr>",!
 .
 .W "<tr>",!
 .D ORDLIST
 .W "</tr>",!
 .;
 .W "<tr>"
 . D ORDCONT
 .W "</tr>",!
 ;
 W "<tr>",!
  D GDCR
 W "</tr>",!
 ;
 W "<tr>"
  D GDAY
 W "</tr>",!
 ;
 W "<tr>",!
 D SHOTEF
 W "</tr>",!
 ;
 W "<tr>"
  D IFHBMAIL
 W "</tr>",!
 ;
 W "<tr>",!
  D ITRA
 W "</tr>",!
 ;
 W "<tr>"
  D ITRAH
 W "</tr>",! 
 W "</table>",!
 W "</div>",!
 ;
 D DIVBUT 
 Q
 ;
 ;
NETLK(LKH) ; 
 I '$$NETLK^W4PRM Q 0
 I '$G(LKH) Q 0
 N DP,DP1,DP2 
 S DP=$$NETLK^W4PRM 
 S DP1=$P(DP,":") 
 S DP2=$P(DP,":",2) 
 I DP1,DP2,LKH'<DP1&(LKH'>DP2) Q 1
 I $$PAPJ^W4PRM,"1313,1414,1515,2323,3333,4321,4444,4445,5555,5757,6666,6868,7777,8888,8989,9999,12345"[LKH Q 1
 Q 0 
 ;
CUSTNET() ;
 N MSG,DP1,DP2
 S DP=$$NETLK^W4PRM 
 S DP1=$P(DP,":") 
 S DP2=$P(DP,":",2) 
 Q $$^%W1DICT("CUSTNET",DP1_"<>"_DP2)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
