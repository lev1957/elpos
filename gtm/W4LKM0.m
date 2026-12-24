W4LKM(PRM,CODE) ; [ 27.06.21 10:04 ] [ 31.05.21 07:46 ] [ 30.05.21 12:26 ] 
 I $$OUTCOMP^W3VHOD D ^W4CUSTOU(PRM,CODE) Q
 ;
 N (JB,%ARG,CODE,PRM)
 ;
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
 D PUT^%W3DEB("W4LKM","MSD=MSD")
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
   W $$^%W1DICT("CLUBCUSTCARD")
 W "</td></tr>",!
 W "</table>",!
 W "<span style='color:red'>"_$$^%W1DICT("FLDMUSTASTR")_"</span>",!
 W "<br>",!
 ;
 W "<table width=""60%"" border=0 dir="""_$$^%W1DIR_""" border=""0"">",!
 W "<tr>"
  D CODE,NAME,STATUS
 W "</tr>",!
 W "</table>",!
 ;
 W "<br>",!
 ;
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea"" "
  W " cellpadding=""10"" width=""60%"" border=""0"" dir="""_$$^%W1DIR_""" "
 W ">",!
 ;
 W "<tr>",!
 D TEL
 D MAIL("EMAIL")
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
    W "</tr>",!
   W "</table>",!
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>",!
  D YOMH
  D NEKUDOT
 W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;
 ;
 D DIVBUT 
 Q
 ;
CODE D TD W "&nbsp;"_$$ZW_$$^%W1DICT("USERCODE")_"<br>"
  W "<span style=""font-size:"_$$^W3FSZ(8)_";color:darkblue"">"_$$^%W1DICT("TELRECOMMEND")_"</span>"
 W "</td>",!
 ;
 W "<td width=""28%"">" D INPC("CODE",100,12)
 W "&nbsp;&nbsp;<img id=""filter"" src=""w3filter.jpg"""
 W " onMouseUp=""Find('CODE','CODE!','LKH')"" >",!
 W "</td>"
 ;
 Q
 ;
 ;
TEL D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("PELE",100,12,"LTR")
 Q
 ;
NAME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("NAME")_"</td><td>&nbsp;&nbsp;"
 D INP("NAME","95%",45,$$^%W1DIR)
 Q
 ;
 ;
STREET D TD W "&nbsp;"_$$ZW_$$^%W1DICT("STREET")_"</td>"
 W "<td colspan=""1"">&nbsp;"
 D INP("STREET","95%",50,$$^%W1DIR)
 Q
 ;
HOME ;;D TD W "&nbsp;"_$$ZW_$$^%W1DICT("HOME")_"</td>"
 W "<td "_$$^%W1ALIGN_">"
 D INP("HOME",50,5,"LTR")
 Q
 ;
FLAT D TD W "&nbsp;"_$$^%W1DICT("FLAT")_"</td><td>&nbsp;"
 D INP("FLAT",60,5,"LTR")
 Q
 ;
ENTRANCE D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("ENTRANCE",60,5,$$^%W1DIR)
 Q
 ;
FLOOR D TD W "&nbsp;"_$$^%W1DICT("FLOOR")_"</td><td>&nbsp;"
 D INP("FLOOR",60,5,$$^%W1DIR)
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
 ..I IR=$$IR(CODE) W " selected=""selected"""
 ..W " >"_$$H2U^%L1FRM(IR)_"</option>",!
 .W "</select>",!
 ;
 D INPCT
 W "</td>",!
 Q
 ;
 ;
INPCT ;
 W "<input type=""text"" size=""20"" "  ;;style=""width:180px"
 W ";text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 W " dir="""_$$^%W1DIR_""""
 N VL S VL="" I $G(CODE) S VL=$$H2U^%L1FRM($TR($$IR(CODE),"-"," "))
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
TZ N ZW S ZW=" "
 I $$MUSTTZ^W4PRM S ZW=$$ZW
 D TD W "&nbsp;"_ZW_$$^%W1DICT("BUSINESSID")_"</td><td>&nbsp;&nbsp;"
 D INP("TZ",120,10,"LTR")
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
 ;
MAIL(ID,ZW) D TD
 S:$G(ZW)="" ZW=" "
 W ZW_$$^%W1DICT(ID)_"</td><td>&nbsp;"
 N EMAIL X "S EMAIL=$$"_ID_"(CODE)"
 D INP(ID,"95%",60,"LTR")
 Q
 ;
YOMH D TD
  W "&nbsp;"_$$^%W1DICT("BIRTHDAY")
  W "</td>"
  W "<td>"
  S %W1DAT("ALIGN")=$S($$^%W1DIR="RTL":"right",1:"left")
  S %W1DAT("NODAY")=""
  D INP("YOMH",8,8,"D")
 Q
 ;
STATUS ;
 D TD
  W "&nbsp;"_$$^%W1DICT("CUSTCLOSED")_"</td><td>&nbsp;&nbsp;"
  W "<input type=""checkbox"" id=""MAZAV"" "_$S('$$RKV("MAZAV")&$$D(CODE):" checked=""checked""",1:"")_" />"
 W "</td>",!
 Q
 ;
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
 .W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_WD_";text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 .W " dir=""LTR"" name="""_RKV_""" id="""_RKV_""" value="""_CODE_""""
 .W " onKeyPress=""KeyPress(this,event)"""
 .W " onChange=""Find('CODE','CODE','LKH')"" >",!
 ;
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0) ; NOM
 Q
 ;
RKV(FLD,DIR)
 N A
 I $$P(FLD)'="",$$D(CODE) Q $$P(FLD)
 ;
 I $$P(FLD)'="" Q $$P(FLD)
 ;
 Q "&nbsp;"
 ;
P(FLD)
 N OK S OK=0
 I $G(CODE)="" Q ""
 I '$$D(CODE) Q ""
P1 I FLD="CODE" Q $G(CODE)
 I FLD="NAME" Q $$H2U^%L1FRM($$LKH(CODE))
 I FLD="MAZAV" Q $$MAZAV(CODE)
 I FLD="PELE" Q $$PELE(CODE)
 I FLD="STREET" Q $$H2U^%L1FRM($$KTV(CODE))
 I FLD="HOME" Q $$BAIT(CODE)
 I FLD="FLAT" Q $$DIRA(CODE)
 I FLD="CITY" Q $$H2U^%L1FRM($$IR(CODE))
 I FLD="EMAIL" Q $$EMAIL(CODE)
 I FLD="YOMH" Q $$JOMH(CODE)
 Q ""
 ;
 ;
VW ;
 N PRM S PRM="VW"
 W "<div align=""center"" >",!
 W "<table width=100% dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
 D TEL
 D NAME
 W "</tr><tr>",!
 D STREET
 D HOME
 D FLAT
 W "</tr>",!
 W "</table>",!
 ;
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
 D CITY
 D YOMH
 W "</tr>",!
 W "<tr>"
 D MAIL("EMAIL")
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SAVE(PRM) ;
 N MC,I
 S MC="CODE~NAME!H~NMB~PELE~EMAIL~STREET!H~HOME~FLAT"
 S MC=MC_"~CITY!H~YOMH"
 S MC=MC_"~MAZAV"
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
 I CITY?1N.N,$D(@$$^W4GL("P1IR")@(CITY)) S CITY=^(CITY)
 ;
 I $G(CODE)="" Q "CODE!D"
 ;
 N LSMB S LSMB=" " I '$$DEFISLK^W4PRM S LSMB=LSMB_"-"
 S CODE=$TR(CODE,LSMB,"")
 ;
 I $L(CODE)<4 Q "CODE!D"
 I $L(PELE),'$$ISTEL(PELE) Q "PELE!D"
 I HOME'?1N.E,HOME'="." Q "HOME!D"
 I '$L(CITY) Q "CITY!D"
 I '$L(NAME) Q "NAME!D"
 I '$L(STREET) Q "STREET!D"
 ;
PUT21 N RZD S RZD="*" Q:NAME=""  Q:CODE=""
 N ST S ST="LKH="_NAME_"<>MAZAV="_'$G(MAZAV)_"<>KTV="_STREET
 S ST=ST_"<>DIRA="_FLAT
 S ST=ST_"<>KOMA="_FLOOR_"<>BAIT="_HOME
 S ST=ST_"<>IR="_CITY_"<>PELE="_$G(PELE)
 S ST=ST_"<>EMAIL="_EMAIL_"<>JOMH="_$G(YOMH)
 ;
 S GL=$$GL
 ;
 I '$D(@GL@(CODE)) D
 .S DATPTH=$$^%L1DC($H,1) D PUT2^W4L(CODE,"DATPTH="_DATPTH)
 ;
 D PUT2(CODE,ST)
 ;
 S MSD=$$GET^%W1PRM("MSD")
 I $G(MSD) D ^%S2GLSV(GL_"("""_CODE_""")",$$^W3FGIB(MSD))
 ;
 Q 1
 ;
 ;
DIVBUT ;
 W "<div id=""divbut"" dir="""_$$^%W1DIR_""" align=""center"">",!
 ;
 W "<td>"
       D ROUNDBUT^%W1JS("rbtsubm",$$^%W1DICT("SUBMIT"),"Submit('"_PRNEW_"','"_MSD_"')","color:green","wh,22")
 W "</td>",!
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
 ;
NEKUDOT ;
 W "<td>"
  W $$^%W1DICT("NEKUDOT")
 W "</td>"
 Q
 ;
GL(STAM) ;
 Q $$^W4GL("W4LKM")
 ;
D(CODE) ; 
 Q $$D^W4L(CODE,$$GL)
 ;
LKH(CODE) ;
 Q $$LKH^W4L(CODE,$$GL)
 ;
MAZAV(CODE) ;
 Q $$MAZAV^W4L(CODE,$$GL)
 ;
PELE(CODE) ; 
 Q $$PELE^W4L(CODE,$$GL)
 ;
KTV(CODE) ;
 Q $$KTV^W4L(CODE,$$GL)
 ;
BAIT(CODE) ; 
 Q $$BAIT^W4L(CODE,$$GL)
 ;
DIRA(CODE) ; 
 Q $$DIRA^W4L(CODE,$$GL)
 ;
IR(CODE)
 Q $$IR^W4L(CODE,$$GL)
 ;
JOMH(CODE) ; 
 Q $$JOMH^W4L(CODE,$$GL)
 ;
EMAIL(CODE) ; 
 Q $$EMAIL^W4L(CODE,$$GL)
 ;
PUT2(CODE,ST)
 D PUT2^W4L(CODE,ST,$$GL)
 Q
 ;
ISTEL(TEL,PR)
 I $G(PR)="M"!$L(TEL),$TR(TEL,"-","")'?7N.N Q 0
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
