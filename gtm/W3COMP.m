W3COMP(PRM,CODE) ; [ 18.12.25 17:07 ] [ 17.10.18 12:24 ] [ 06.06.12 16:35 ] 
 N (JB,%ARG,CODE,PRM)
 N TDWIDTH,TDALIGN,TDDIR
 D KILL^%W3DEB("W3COMP")
 D PUT^%W3DEB("W3COMP","CODE=CODE & PRM=PRM & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 D PUT^%W3DEB("W3COMP","MSD=MSD")
 ;
 N GL D GL
 I '$D(CODE) S CODE=""
 N PRNEW S PRNEW=0 I $G(CODE)["NEW" S CODE="",PRNEW=1
 ;
 W "<div align=""center"">",!
 W "<table id=""TblHeadVw"" class=""hdvw"" width=""100%"" style=""font-size:"_$$^W3FSZ($S(PR800:16,1:18))_""" border=""1"">",!
 W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"
  W $$^%W1DICT("MAINCUSTOMER")_"</td></tr>",!
 W "</table>",!
 ;
 W "<span style='color:red'>"_$$^%W1DICT("FLDMUSTASTR")_"</span>",!
 W "<br>",!
 ;
 W "<table width=90% border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
 ;S TDSPAN=2
 D CODE,NAME,PSW
 W "</tr>",!
 W "</table>",!
 ;
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea"" cellpadding=""10"" width=90% border=""0"" dir="""_$$^%W1DIR_""" >",!
 ;
 I '$$OUTCOMP^W3VHOD D
 .W "<tr>",!
 .D GROUP,MAZAV
 .W "</tr>",!
 ;
 W "<tr>",!
 D NMB,FAX
 W "</tr>",!
 ;
 W "<tr>",!
 D EMAIL("EMAIL")
 W "</tr>",!
 ;
 W "<tr>"
 D CONTACTMAN,PELE
 W "</tr>",!
 ;
 W "<tr>"
 D CITY
 D STREET
 W "</tr>",!
 ;
 W "<tr>",!
 D HOME
 D ENTRANCE
 W "</tr>",!
 W "<tr>",!
 D FLOOR
 D MIKUD
 W "</tr>",!
 ;
 W "<tr>",!
 D COMMENT
 W "</tr>",!
 ;
 W "<tr>",!
 D TZ,DMSHNIS
 W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 W "<br>",!
 ;
 ;
 W "<div align=""center"">",!
 ;
 W "<table dir="""_$$^%W1DIR_"""><tr><td>",!
       D ROUNDBUT^%W1JS("rbtsubm",$$^%W1DICT("SUBMIT"),"Submit('"_PRNEW_"','"_MSD_"')","color:green","wh,22")
  W "</td>",!
  ;
  W "<td>",!
       D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
   W "</td></tr></table>",!
 W "</div>",!
 ;W "</form>",!
 Q
 ;
 ;
CODE S TDWIDTH="18%" D TD W "&nbsp;"_$$^%W1DICT("COMPANYCODE")_"<br>"
 ;
 I $$OUTCOMP^W3VHOD D  Q
 .W "<td style=""width:15%"">"
 .W $$OUTCOMP^W3VHOD W "</td>",!
 ;
 D INPC("CODE",100,12)
 W "&nbsp;&nbsp;<img id=""filter"" src=""w3filter.jpg"""
 W " "_$$^W4TOUCH_"=""Find('CODE','CODE!','LKH')"" >",!
 W "</td>",!
 Q
 ;
PSW S TDWIDTH="18%" S TDALIGN=$S($$^%W1DIR="RTL":"left",1:"right") D TD
 W "&nbsp;"_$$ZW_$$^%W1DICT("PASSWORD")_"&nbsp;"
 W "<span>"_$$^%W1DICT("NUMBERONLY")_"</span>&nbsp;"
 W "<td width=""12%"">"
 D INP("PSW",100,12,"LTR")
 Q
 ;
GROUP D TD W "&nbsp;"_$$^%W1DICT("CUSTGROUP")_"</td>"
 W "<td id=""TDGROUP"">&nbsp;"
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
 .S SEL=SEL_"<option value="""_N_""" "_SELECTED_" >"_N_" "_$$H2U^%L1FRM($G(@$$^W4GL("SUGL")@(N)))_"<option>"
 Q SEL
 ;
NMB D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL")_"</td>"
 W "<td>&nbsp;&nbsp;"
 D INP("NMB",100,12,"LTR")
 Q
 ;
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td><td>&nbsp;"
 D INP("PELE",100,12,"LTR")
 Q
 ;
NAME S TDWIDTH="6%" D TD W "&nbsp;"_$$ZW_$$^%W1DICT("NAME")_"</td>"
 W "<td width=""20%"">&nbsp;&nbsp;"
 D INP("NAME",180,30,$$^%W1DIR)
 Q
 ;
CONTACTMAN D TD W "&nbsp;"_$$^%W1DICT("CONTACTMAN")_"</td><td>&nbsp;&nbsp;"
 D INP("CONTACTMAN",160,30,$$^%W1DIR)
 Q
 ;
ROLE D TD W "&nbsp;"_$$^%W1DICT("ROLE")_"</td><td>&nbsp;&nbsp;"
 D INP("ROLE",160,30,$$^%W1DIR)
 Q
 ;
STREET D TD W "&nbsp;"_$$ZW_$$^%W1DICT("STREET")_"</td>"
 W "<td colspan=""3"">&nbsp;&nbsp;"
 D INP("STREET","95%",30,$$^%W1DIR)
 Q
 ;
HOME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("HOME")_"</td><td>&nbsp;&nbsp;"
 D INP("HOME",30,3,"LTR")
 Q
 ;
ENTRANCE D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE")_"</td><td>&nbsp;&nbsp;" D INP("ENTRANCE",30,5,$$^%W1DIR)
 Q
 ;
FLOOR D TD W "&nbsp;"_$$^%W1DICT("FLOOR")_"</td>"
 W "<td>&nbsp;&nbsp;"
 D INP("FLOOR",30,3,$$^%W1DIR)
 Q
 ;
CITY D TD W "&nbsp;"_$$ZW_$$^%W1DICT("CITY")_"</td><td>&nbsp;&nbsp;"
 N RKV S RKV="CITY"
 I $D(@$$^W4GL("P1IR"))>9 D  Q
 .W "<select"
 .W " name="""_RKV_""" id="""_RKV_""""
 .W " tabindex=""4"""
 .W " onChange=""ChangeCity()"" >",!
 .W "<option>&nbsp;</option>",!
 .N N S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D
 ..N IR S IR=$G(^(N))
 ..W "<option value='"_N_"'"
 ..I IR=$$CITY^W4L(CODE,GL) W " selected=""selected"""
 ..W " >"_$$H2U^%L1FRM(IR)_"</option>",!
 .W "</select>",!
 ;
 D INP("CITY",120,20,$$^%W1DIR)
 Q
 ;
 ;
MIKUD D TD W "&nbsp;"_$$^%W1DICT("ZIP")_"</td><td>&nbsp;&nbsp;"
 D INP("MIKUD",80,6,"LTR")
 Q
 ;
TZ D TD W "&nbsp;"_$$ZW_$$^%W1DICT("BUSINESSID")_"</td><td>&nbsp;&nbsp;"
 D INP("TZ",120,10,"LTR")
 Q
 ;
DMSHNIS D TD W "&nbsp;"_$$^%W1DICT("DMSH")_"</td>"
 W "<td>&nbsp;&nbsp;"
 D INP("DMSHNIS",100,8,"LTR")
 Q
 ;
COMMENT D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"</td>"
 W "<td colspan=""3"">&nbsp;&nbsp;"
 D INP("COMMENT","95%",40,$$^%W1DIR)
 Q
 ;
EMAIL(ID) D TD W "&nbsp;"_$$^%W1DICT("EMAIL")_"</td>"
 D GL
 W "<td colspan=""3"">&nbsp;&nbsp;"
 N EMAIL X "S EMAIL=$$"_ID_"^W4L(CODE,GL)"
 I EMAIL["@",EMAIL[".",$F(EMAIL,".")>$F(EMAIL,"@") D
 .W "<a href=""mailto:"_EMAIL_""" >",!
 D INP(ID,"95%",60,"LTR")
 Q
 ;
FAX D TD W "&nbsp;"_$$^%W1DICT("FAX")_"</td>"
 W "<td>&nbsp;&nbsp;"
 D INP("FAX",100,12,"LTR")
 Q
 ;
MAZAV ;
 D TD
 W "&nbsp;"_$$^%W1DICT("CUSTCLOSED")_"</td><td>&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""MAZAV"" "_$S('$$RKV("MAZAV")&$$D^W4L(CODE,GL):" checked=""checked""",1:"")_" />"
 Q
 ;
ISCR ;
 D TD
 W "&nbsp;"_$$^%W1DICT("ISCR")_"</td><td>&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""ISCR"" "_$S($$RKV("ISCR"):" checked=""checked""",1:"")_" />"
 Q
 ;
ISCH ;
 D TD
 W "&nbsp;"_$$^%W1DICT("ISCH")_"</td><td>&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""ISCH"" "_$S($$RKV("ISCH"):" checked=""checked""",1:"")_" />"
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
 I RKV["EMAIL",$G(PRM)="IN",$L($G(EMAIL)) W "</a>",!
 W "</td>",!
 Q
 ;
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
 .W " onChange=""Find('CODE','CODE','LKH')"" >",!
 ;
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0) ; NOM
 Q
 ;
RKV(FLD,DIR)
 N A D GL
 I $$P(FLD)'="",$$D^W4L(CODE,GL) Q $$P(FLD)
 ;
 I $$P(FLD)'="" Q $$P(FLD)
 ;
 Q "&nbsp;"
 ;
 ;
P(FLD)
 N OK S OK=0 D GL
 I $G(CODE)="" Q ""
 I '$$D^W4L(CODE,GL) Q ""
P1 I FLD="CODE" Q $G(CODE)
 I FLD="NMB" Q $$TELB^W4L(CODE,GL)
 I FLD="NAME" Q $$H2U^%L1FRM($$LKH^W4L(CODE,GL))
 I FLD="PSW" Q $$PSW^W4L(CODE,GL)
 I FLD="MAZAV" Q $$MAZAV^W4L(CODE,GL)
 I FLD="PELE" Q $$PELE^W4L(CODE,GL)
 I FLD="STREET" Q $$H2U^%L1FRM($$KTV^W4L(CODE,GL))
 I FLD="HOME" Q $$BAIT^W4L(CODE,GL)
 I FLD="ENTRANCE" Q $$H2U^%L1FRM($$CNISA^W4L(CODE,GL))
 I FLD="FLOOR" Q $$H2U^%L1FRM($$KOMA^W4L(CODE,GL))
 I FLD="CITY" Q $$H2U^%L1FRM($$IR^W4L(CODE,GL))
 I FLD="COMMENT" Q $$H2U^%L1FRM($$CMNT^W4L(CODE,GL))
 I FLD="EMAIL" Q $$EMAIL^W4L(CODE,GL)
 I FLD="FAX" Q $$FAX^W4L(CODE,GL)
 I FLD="ISCR" Q $$ISCR^W4L(CODE,GL)
 I FLD="ISCH" Q $$ISCH^W4L(CODE,GL)
 I FLD="TZ" Q $$TZ^W4L(CODE,GL)
 I FLD="DMSHNIS" Q $J($$DMSHNIS^W4L(CODE,GL),2,2)
 I FLD="MIKUD" Q $$MIKUD^W4L(CODE,GL)
 I FLD="CONTACTMAN" Q $$H2U^%L1FRM($$CONTACTMAN^W4L(CODE,GL))
 I FLD="CONTACTMAN1" Q $$H2U^%L1FRM($$CONTACTMAN1^W4L(CODE,GL))
 I FLD="ROLE" Q $$H2U^%L1FRM($$ROLE^W4L(CODE,GL))
 I FLD="ROLE1" Q $$H2U^%L1FRM($$ROLE1^W4L(CODE,GL))
 I FLD="PELE1" Q $$PELE1^W4L(CODE,GL)
 I FLD="EMAIL1" Q $$EMAIL1^W4L(CODE,GL)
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
 D ENTRANCE
 D FLOOR
 W "</tr>",!
 W "</table>",!
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
 D CITY
 D COMMENT
 D EMAIL("EMAIL")
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SAVE(PRM) ;
 N MC,I
 S MC="CODE~NAME!H~PSW~NMB~PELE~EMAIL~FAX~STREET!H~HOME~ENTRANCE!H"
 S MC=MC_"~FLOOR!H~CITY!H~MIKUD~COMMENT!H~TZ~DMSHNIS~CONTACTMAN!H"
 S MC=MC_"~GROUP~MAZAV"
 ;
 D KILL^%W3DEB("W3COMP")
 D PUT^%W3DEB("W3COMP","PRM=PRM")
 ;
 F I=1:1:$L(MC,"~") D
 .N FLD,RG,VL
 .S FLD=$P(MC,"~",I)
 .S RG=$P(FLD,"!",2),FLD=$P(FLD,"!")
 .S VL=$TR($P(PRM,"~",I),$C(160)_"?","")
 .S VL=$$CLEAR^%L1FRM(VL)
 .S VL=$$CNWEB^%L1FRM(VL)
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
 S CODE=$TR(CODE," -","")
 ;
 I CODE'?1N.N Q "CODE!D"
 I '$$TEL(NMB,"M") Q "TEL!D"
 I $L(PELE),'$$TEL(PELE) Q "PELE!D"
 I HOME'?1N.E Q "HOME!D"
 I '$L(CITY) Q "CITY!D"
 I '$L(NAME) Q "NAME!D"
 I '$L(STREET) Q "STREET!D"
 ;;I '$L(GROUP) Q "GROUP!D"
 I '$$TEL(FAX) Q "FAX!D"
 I '$$N(TZ)!'$L(TZ) Q "TZ!D"
 I $L(TZ),'$$^W4TZ(TZ) Q "TZ!D"
 ;I '$L($P($P(EMAIL,"@",2),".",2)) Q $$^%W1DICT("EMAIL")
 I $L(EMAIL),'$L($P($P(EMAIL,"@",2),".",2)) Q "EMAIL!D"
 ;
PUT21 N RZD S RZD="*" Q:NAME=""  Q:CODE=""
 N ST S ST="LKH="_NAME_"<>PSW="_$G(PSW)_"<>TELB="_NMB
 S ST=ST_"<>KTV="_STREET_"<>BAIT="_HOME_"<>KOMA="_FLOOR_"<>CNISA="_ENTRANCE
 S ST=ST_"<>IR="_CITY_"<>MIKUD="_$G(MIKUD)_"<>CMNT="_COMMENT
 S ST=ST_"<>EMAIL="_EMAIL_"<>FAX="_FAX
 S ST=ST_"<>TZ="_TZ_"<>DMSHNIS="_DMSHNIS_"<>CONTACTMAN="_CONTACTMAN_"<>PELE="_$G(PELE)_"<>ROLE="_$G(ROLE)
 S ST=ST_"<>GROUP="_$G(GROUP)_"<>MAZAV="_'$G(MAZAV)
 ;
 D PUT^%W3DEB("W3COMP-SAVE","ST=ST")
 ;
 D GL
 I '$D(@GL@(CODE)) D
 .N AH S AH=$$AH^W4L(CODE,GL)
 .I AH S $P(@GL@(CODE,2),"*",7)=AH
 .S DATPTH=$$^%L1DC($H,1) D PUT2^W4L(CODE,"DATPTH="_DATPTH,GL)
 ;
 D PUT2^W4L(CODE,ST,GL)
 ;
 S MSD=$$GET^%W1PRM("MSD")
 I $G(MSD) D ^%S2GLSV(GL_"("""_CODE_""")",$$^W3FGIB(MSD))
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
GL S GL=$$^W4GL("W3COMP")
 Q
 
 
