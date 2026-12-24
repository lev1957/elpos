W4SPKTB(PRM,CODE) ; [ 23.02.24 08:11 ] [ 04.02.24 15:43 ] [ 25.02.20 05:20 ] 
 ;
 ;;W "<form onsubmit=""return ValidateRG()"" action=""w3ordlk.jsp"" >",!
 N (JB,%ARG,CODE,PRM)
 D TMP^W4SPKACM K @TMP
 N TDWIDTH,TDALIGN,TDDIR
 D KILL^%W3DEB("W4SPKTB")
 D PUT^%W3DEB("W4SPKTB","CODE=CODE & PRM=PRM & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 D PUT^%W3DEB("W4SPKTB","MSD=MSD")
 ;
 N GL D GL
 I '$D(CODE) S CODE=""
 N PRNEW S PRNEW=0 I $G(CODE)["NEW" S CODE="",PRNEW=1
 ;
 D PUT^%W1PRM("CODE",CODE)
 ;
 W "<div align=""center"">",!
 D ^%W1HD("SUPPLTABLE")
 ;
 W "<span style='color:red'>"_$$^%W1DICT("FLDMUSTASTR")_"</span>",!
 W "<br>",!
 ;
 W "<table width=""96%"" border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
 S TDSPAN=2 D CODE
 W "</tr>",!
 W "</table>",!
 ;
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea"" cellpadding=""10"" width=90% border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr>" D NAME,TZ W "</tr>",!
 ;
 W "<tr>",!
  D MAZAV
  D HESHBON
 W "</tr>",!
 ;
 W "<tr>",!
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
  D EMAIL
  D FAX
 W "</tr>",!
 ;
 W "<tr>"
  D CITY
  D STREET
 W "</tr>",!
 ;
 W "<tr>",!
  D HOME
  D FLAT
 W "</tr>",!
 ;
 W "<tr>",!
  D FLOOR
  D MIKUD
 W "</tr>",!
 ;
 W "<tr>",!
  D COMMENT
  D SHOTEF
 W "</tr>",!
 ;
 W "<tr>",!
  D NIKMAS
  D NIKMASAD
 W "</tr>",!
 ;
 W "<tr>",!
  D ITRA
 W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 W "<br>",!
 ;
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<table><tr>",!
 I $G(%ARG("CODE")) D
 .W "<td>"
 . D ROUNDBUT^%W1JS("rbtcontact",$$^%W1DICT("ADDCONTACTMANS"),"AddContactMans()","color:blue","wh,22")
 .W "</td>"
 W "<td>"
  D ROUNDBUT^%W1JS("rbtsubm",$$^%W1DICT("SUBMIT"),"Submit('"_PRNEW_"','"_MSD_"')","color:green","wh,22")
 W "</td>"
 W "<td>",!
  D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W "</td></tr></table>",!
 W "</div>",!
 ;W "</form>",!
 Q
 ;
CODE D TD W "&nbsp;"_$$ZW_$$^%W1DICT("SUPPLCODE")_"<br>"
 W "<span style=""font-size:"_$$^W3FSZ(8)_";color:darkblue"">"_$$^%W1DICT("MINLNG",4)_"</span><br>"
 ;W "<span style=""font-size:"_$$^W3FSZ(8)_";color:darkblue"">"_$$^%W1DICT("TELRECOMMEND")_"</span></td>"
 W "<td>" D INPC("CODE",100,12)
 W "&nbsp;&nbsp;<img id=""filter"" src=""w3filter.jpg"""
 W " "_$$^W4TOUCH_"=""Find('CODE','CODE!','W4SPK')"" >",!
 W "</td>",!
 Q
 ;
HESHBON D TD W "&nbsp;"_$$^%W1DICT("ACCOUNTMG")_"</td><td>&nbsp;"
 D INP("HESB",100,12,"LTR")
 Q
 ;
NMB D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL")_"</td><td>"
 W "<table><tr><td>"
 D INP("NMB",100,12,"LTR")
 D SHLUHA
 W "</tr></table></td>"
 Q
 ;
SHLUHA ;
 D TD W "&nbsp;"_$$^%W1DICT("SHLUHA")_"</td><td>&nbsp;&nbsp;"
 D INP("SHLUHA",50,4,"LTR")
 Q
 ;
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td><td>&nbsp;" D INP("PELE",100,12,"LTR")
 Q
 ;
NAME ;
 N TDWIDTH S TDWIDTH="10%"
 D TD W "&nbsp;"_$$ZW_$$^%W1DICT("NAME")_"</td>"
 W "<td width=""35%"">&nbsp;"
 D INP("NAME","95%",50,$$^%W1DIR)
 Q
 ;
STREET ;;D TD W "&nbsp;"_$$ZW_$$^%W1DICT("STREET")_"</td><td>&nbsp;"
 D TD W "&nbsp;"_$$^%W1DICT("STREET")_"</td><td>&nbsp;"
 D INP("STREET","95%",40,$$^%W1DIR)
 Q
 ;
HOME ;;D TD W "&nbsp;"_$$ZW_$$^%W1DICT("HOME")_"</td><td>&nbsp;&nbsp;"
 D TD W "&nbsp;"_$$^%W1DICT("HOME")_"</td><td>&nbsp;&nbsp;"
 D INP("HOME",40,4,"LTR")
 Q
 ;
FLAT D TD W "&nbsp;"_$$^%W1DICT("FLAT")_"</td><td>&nbsp;"
 D INP("FLAT",30,5,"LTR")
 Q
 ;
FLOOR D TD W "&nbsp;"_$$^%W1DICT("FLOOR")_"</td><td>&nbsp;&nbsp;"
 D INP("FLOOR",30,3,$$^%W1DIR)
 Q
 ;
CITY ;;D TD W "&nbsp;"_$$^%W1DICT("CITY")_"</td><td>&nbsp;&nbsp;"
 D TD W "&nbsp;"_$$^%W1DICT("CITY")_"</td><td>&nbsp;&nbsp;"
 N RKV S RKV="CITY"
 ;
 I $D(@$$GLCITY)>9,'$$CITYINPUT^W4PRM D  Q
 .W "<select"
 .W " name="""_RKV_""" id="""_RKV_""""
 .W " tabindex=""4"""
 .W " onChange=""ChangeCity()"" >",!
 .W "<option>&nbsp;</option>",!
 .N N S N="" F  S N=$O(@$$GLCITY@(N)) Q:N=""  D
 ..N IR S IR=$G(^(N))
 ..W "<option value='"_N_"'"
 ..I IR=$$CITY^W4SPK(CODE) W " selected=""selected"""
 ..W " >"_$$H2U^%L1FRM(IR)_"</option>",!
 .W "</select>",!
 .W "</td>"
 ;
 D INPCT
 W "</td>"
 Q
 ;
MIKUD D TD W "&nbsp;"_$$^%W1DICT("ZIP")_"</td><td>&nbsp;"
 D INP("MIKUD",80,8,"LTR")
 Q
 ;
TZ N TDWIDTH S TDWIDTH="14%" D TD
 ;;W "&nbsp;"_$$ZW_$$^%W1DICT("BUSINESSID")_"</td>"
 W "&nbsp;"_$$^%W1DICT("BUSINESSID")_"</td>"
 W "<td width=""45%"">&nbsp;"
 D INP("TZ",120,10,"LTR")
 Q
 ;
COMMENT D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"</td>"
 W "<td dir="""_$$^%W1DIR_""">&nbsp;&nbsp;"
  W "<textarea cols=""40"" rows=""2"" id=""COMMENT"" >"
   N RKV S RKV=$$RKV("COMMENT")
   I $TR(RKV," ","")="&nbsp;" S RKV=""
   W $$H2U^%L1FRM(RKV)
  W "</textarea>",!
 W "</td>"
 Q
 ;
EMAIL D TD W "&nbsp;"_$$^%W1DICT("EMAIL")_"</td><td>&nbsp;&nbsp;"
 N EMAIL S EMAIL="" I $G(CODE) S EMAIL=$$EMAIL^W4SPK(CODE)
 I $L(EMAIL) W $$^W4MAILTO(EMAIL)
 D INP("EMAIL","95%",60,"LTR")
 Q
 ;
FAX D TD W "&nbsp;"_$$^%W1DICT("FAX")_"</td><td>&nbsp;"
 D INP("FAX",100,12,"LTR")
 Q
 ;
MAZAV ;
 D TD
 W "&nbsp;"_$$^%W1DICT("SPKCLOSED")_"</td><td>&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""MAZAV"" "_$S('$$RKV("MAZAV")&$$D^W4SPK(CODE):" checked=""checked""",1:"")_" />"
 Q
 ;
NIKMAS D TD W "&nbsp;"_$$^%W1DICT("AHNIKMAS")_"</td><td>&nbsp;&nbsp;"
 D INP("AHNIKMAS",30,3,$$^%W1DIR)
 Q
 ;
NIKMASAD D TD
 W "&nbsp;"_$$^%W1DICT("NIKMASAD")_"</td><td dir=""LTR"" "_$$^%W1ALIGN_" >&nbsp;"
 N DAT S DAT=$$NIKMASAD^W4SPK(CODE)
 D ^%W1DAT("NIKMASAD",DAT)
 Q
 ;
ITRA ;
 D TD N ITRA S ITRA="&nbsp;"
 I $G(CODE) S ITRA=$J($$ITRA^W4SPK(CODE),2,2)
 W "&nbsp;"_$$^%W1DICT("ITRA")_"</td><td dir=""LTR"" "_$$^%W1ALIGN_" >&nbsp;&nbsp;"
 I $G(CODE) W "<span style=""color:"_$S(ITRA<0:"red",1:"black")_";font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"_$J($$ITRA^W4SPK(CODE),2,2)_"</span>"
 W "</td>",!
 Q
 ;
CONTACTMAN ;
 D TD W "&nbsp;"_$$^%W1DICT("CONTACTMAN")_"</td><td>&nbsp;&nbsp;"
 D INP("CONTACTMAN",120,14,$$^%W1DIR)
 Q
 ;
ROLE ;
 D TD W "&nbsp;"_$$^%W1DICT("ROLE")_"</td><td>&nbsp;"
 D INP("ROLE",120,14,$$^%W1DIR)
 Q
 ;
SHOTEF D TD W "&nbsp;"_$$^%W1DICT("SHOTEF")_"</td><td>&nbsp;"
 D INP("SHOTEF",40,4,"LTR")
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
 .I RKV="EMAIL" D
 ..W " onKeyUp=""EnglishOnly(event,'EMAIL')"""
 .
 .W " />",!
 ;
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0)_"<a/>"
 I RKV="EMAIL",$L($G(EMAIL)) W "</a>"
 W "</td>",!
 Q
 ;
INPC(RKV,WD,SIZE) ;
 I $G(PRM)="IN" D
 .N CD S CD=$$GET^%W1PRM("CODE")
 .I CD["!" S CODE=$P(CD,"!")
 .I $G(CODE)="",PRNEW=1 S CODE=$$RKV("NMB","LTR")
 .I PRNEW S CODE=$TR(CODE,"-","")
 .W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_WD_";text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 .W " dir=""LTR"" name="""_RKV_""" id="""_RKV_""" value="""_CODE_""""
 .W " onKeyPress=""KeyPress(this,event)"""
 .W " onChange=""Find('CODE','CODE','W4SPK')"" >",!
 ;
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0) ; NOM
 Q
 ;
 ;
INPCT ;
 W "<input type=""text"" size=""12"" style=""width:160px"
 W ";text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 W " dir="""_$$^%W1DIR_""""
 N VL S VL="" I $G(CODE) S VL=$$H2U^%L1FRM($TR($$CITY^W4SPK(CODE),"-"," "))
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
RKV(FLD,DIR)
 N A
 I $$P(FLD)'="",$$D^W4SPK(CODE) Q $$P(FLD)
 ;
 I $$P(FLD)'="" Q $$P(FLD)
 ;
 Q "&nbsp;"
 ;
P(FLD)
 N OK S OK=0
 I $G(CODE)="" Q ""
 I '$$D^W4SPK(CODE) Q ""
P1 I FLD="CODE" Q $G(CODE)
 I FLD="NMB" Q $$TELB^W4SPK(CODE)
 I FLD="SHLUHA" Q $$SHLUHA^W4SPK(CODE)
 I FLD="NAME" Q $$H2U^%L1FRM($$NAME^W4SPK(CODE))
 I FLD="MAZAV" Q $$MAZAV^W4SPK(CODE)
 I FLD="PELE" Q $$PELE^W4SPK(CODE)
 I FLD="STREET" Q $$H2U^%L1FRM($$KTV^W4SPK(CODE))
 I FLD="HOME" Q $$BAIT^W4SPK(CODE)
 I FLD="FLAT" Q $$DIRA^W4SPK(CODE)
 I FLD="FLOOR" Q $$H2U^%L1FRM($$KOMA^W4SPK(CODE))
 I FLD="CITY" Q $$H2U^%L1FRM($$IR^W4SPK(CODE))
 I FLD="COMMENT" Q $$H2U^%L1FRM($$CMNT^W4SPK(CODE))
 I FLD="EMAIL" Q $$EMAIL^W4SPK(CODE)
 I FLD="FAX" Q $$FAX^W4SPK(CODE)
 I FLD="COMP" Q $$H2U^%L1FRM($$COMP^W4SPK(CODE))
 I FLD="HESB" Q $$H2U^%L1FRM($$HESB^W4SPK(CODE))
 I FLD="TZ" Q $$TZ^W4SPK(CODE)
 I FLD="MIKUD" Q $$MIKUD^W4SPK(CODE)
 I FLD="SHOTEF" Q $$SHOTEF^W4SPK(CODE)
 I FLD="CONTACTMAN" Q $$H2U^%L1FRM($$CONTACTMAN^W4SPK(CODE))
 I FLD="ROLE" Q $$H2U^%L1FRM($$ROLE^W4SPK(CODE))
 I FLD="AHNIKMAS" Q $$AHNIKMAS^W4SPK(CODE)
 I FLD="NIKMASAD" Q $$NIKMASAD^W4SPK(CODE)
 Q ""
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
 D FLOOR
 W "</tr>",!
 W "</table>",!
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
 D CITY
 D COMMENT
 D EMAIL
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SAVE(PRM) ;
 N MC,I
 S MC="CODE~NAME!H~CONTACTMAN!H~ROLE!H~NMB~SHLUHA~PELE~EMAIL~FAX~STREET!H~HOME~FLAT"
 S MC=MC_"~FLOOR~CITY!H~COMMENT!H~HESB~MIKUD~TZ~MAZAV~SHOTEF"
 S MC=MC_"~AHNIKMAS~NIKMASAD"
 ;
 D KILL^%W3DEB("W4SPKTB")
 D PUT^%W3DEB("W4SPKTB","PRM=PRM")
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
 I CITY?1N.N,$D(@$$GLCITY@(CITY)) S CITY=^(CITY)
 ;
 I $G(CODE)="" Q "CODE!D"
 ;
 S CODE=$TR(CODE," -","")
 ;
 I CODE'?1N.N Q "CODE!D"
 I '$$TEL(NMB,"M") Q "TEL!D"
 I $L(PELE),'$$TEL(PELE) Q "PELE!D"
 I $L(PELE),$L(PELE)<10 Q "PELE!D"
 ;;I HOME'?1N.E Q "HOME!D"
 ;;I '$L(CITY) Q "CITY!D"
 I '$L(NAME) Q "NAME!D"
 ;;I '$L(STREET) Q "STREET!D"
 I '$$TEL(FAX) Q "FAX!D"
 ;;I '$$N(TZ)!'$L(TZ) Q "TZ!D"
 I $L(TZ),'$$^W4TZ(TZ) Q "TZ!D"
 ;
PUT21 N RZD S RZD="*" Q:NAME=""  Q:CODE=""
 N ST S ST="NAME="_NAME_"<>MAZAV="_'$G(MAZAV)_"<>KTV="_STREET_"<>HESB="_HESB_"<>TELB="_NMB_"<>DIRA="_FLAT
 S ST=ST_"<>KOMA="_FLOOR_"<>BAIT="_HOME_"<>CMNT="_COMMENT
 S ST=ST_"<>IR="_CITY_"<>MIKUD="_$G(MIKUD)_"<>TZ="_TZ_"<>PELE="_$G(PELE)
 S ST=ST_"<>EMAIL="_EMAIL_"<>FAX="_FAX_"<>SHLUHA="_SHLUHA
 S ST=ST_"<>SHOTEF="_SHOTEF_"<>CONTACTMAN="_CONTACTMAN_"<>ROLE="_ROLE
 S ST=ST_"<>AHNIKMAS="_AHNIKMAS_"<>NIKMASAD="_NIKMASAD
 ;
 D PUT^%W3DEB("W4SPKTB-SAVE","ST=ST")
 ;
 S GL=$$^W4GL("W4SPK")
 ;
 D PUT2^W4SPK(CODE,ST)
 ;
 S MSD=$$GET^%W1PRM("MSD")
 I $G(MSD) D ^%S3GLSV(GL_"("""_CODE_""")",$$^W3FGIB(MSD))
 M @(GL_"1")=@GL
 Q 1
 ;
TEL(TEL,PR)
 I $G(PR)="M"!$L(TEL),$TR(TEL,"-","")'?7N.N Q 0
 Q 1
 ;
N(RKV,PR) ;
 I $G(PR)="M"!$L(RKV),RKV'?1N.N Q 0
 Q 1
 ;
GL S GL=$$^W4GL("W4SPK")
 Q
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
