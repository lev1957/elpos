W5ORDRG(PRM,CODE) ; [ 17.10.18 13:08 ] [ 30.09.18 19:31 ] [ 28.09.18 12:11 ] 
 ;
 N (JB,%ARG,CODE,PRM)
 N TDWIDTH,TDALIGN,TDDIR
 D KILL^%W3DEB("W3ORDRG")
 D PUT^%W3DEB("W3ORDRG","CODE=CODE & PRM=PRM & %ARG=[%ARG")
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W3DEB("W3ORDRG","MSD=MSD")
 ;
 N GL D GL^W3L
 I '$D(CODE) S CODE=""
 N PRNEW S PRNEW=0
 ;I $G(CODE)["NEW" S CODE=$$NMB^W3HZMST(JB),PRNEW=1
 I $G(CODE)["!" S CODE=$P(CODE,"!"),PRNEW=2,GL=$$GLL^W3L
 E  I CODE'="",'$$D^W3L(CODE) S GL=$$GLL^W3L,PRNEW=2
 ;
 W "<div align=""center"">",!
 W "<table id=""TblHeadVw"" class=""hdvw"" width=""100%"" border=""0"" style="""_$$RAD^W3CSM("1em")_""">",!
 I PRNEW W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"_$$^%W1DICT("NEWREGISTRY")_"</td></tr>",!
 I 'PRNEW W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"_$$^%W1DICT("UPDATEPROFILE")_"</td></tr>",!
 W "</table>",!
 ;
 W "<span style='color:red;font-size:"_$$^W3FSZ(10)_"'>"
    W $$^%W1DICT("FLDMUSTASTR")
 W "</span>",!
 W "<br>",!
 ;
 W "<table width=90% border=0 dir="""_$$^%W1DIR_""" >",!
 W " <tr>"
    D CODE
 W " </tr>"
 W " <tr>"
    D PSW
 W " </tr>",!
 W "</table>",!
 ;
 W "<br />",!
 W "<table class=""tbround"" width=90% border=0 dir="""_$$^%W1DIR_""" >",!
 W " <tr>" D NAME W "</tr>",!
 ;
 W " <tr>" D COMP W "</tr>",!
 ;
 W " <tr>",!
   D NMB
 W " </tr>",!
 ;
 W " <tr>"
   D PELE
 W " </tr>",!
 W " <tr>"
 D EMAIL
 W " </tr>"
 W "<tr>",!
   D CITY
 W "</tr>",!
 W "<tr>",!
 D STREET
 W "</tr>",!
 W "<tr>",!
 D HOME
 D FLAT
 W "</tr>",!
 W "<tr>",!
  D ENTRANCE
  D FLOOR
 W "</tr>",!
 W "<tr>",!
  D COMMENT
 W "</tr>",!
  ;;D AGREE
 W "<tr><td></td></tr>",!
 W "</table>",!
 W "</div>",!
 ;
 W "<br>",!
 W "<div align=""center"">",!
 ;
 W "<table><tr><td>",!
 W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" style=""color:green"" onClick=""Submit()"" />",!
 W "</td><td>",!
 W "&nbsp;"
 W "</td><td>",!
 W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" style=""color:red"" onClick=""Back()"" />",!
 W "</td></tr></table>",!
 W "</div>",!
 Q
 ;
 ;
CODE N TDALIGN S TDALIGN=$S($$^%W1DIR="RTL":"right",1:"left")
 S TDWIDTH="70%"
 D TD W "&nbsp;"_$$ZW_$$^%W1DICT("USERCODE")_"<br>"
 W "<span style=""font-size:"_$$^W3FSZ(8)_";color:brown"">"_$$^%W1DICT("TELRECOMMEND")_"</span></td>"
 W "<td>" D INPC("CODE",360*$$KF,12,"LTR")
 Q
 ;
PSW S TDALIGN=$S($$^%W1DIR="RTL":"right",1:"left") D TD
 W "&nbsp;"_$$ZW_$$^%W1DICT("PASSWORD")
 W "<span>"_$$^%W1DICT("NUMBERONLY1")_"</span><br><br>"
 W "<span style=""color:green;font-weight:bold"">&nbsp;&nbsp;"_$$^%W1DICT("RETYPEPSW")_"</span>"
 W "</td>"
 ;
 W "<td>"
 D INP("PSW",360*$$KF,12,"LTR")
 Q
 ;
 ;
NMB D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL")_"</td>"
 W "<td colspan=""2"">&nbsp;"
 D INP("NMB",360*$$KF,12,"LTR")
 Q
 ;
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td>"
 W "<td colspan=""2"">&nbsp;"
 D INP("PELE",360*$$KF,12,"LTR")
 Q
 ;
NAME S TDWIDTH="28%" D TD W "&nbsp;"_$$ZW_$$^%W1DICT("NAME")_"</td>"
 W "<td colspan=""2"">&nbsp;"
 D INP("NAME",400*$$KF,24,$$^%W1DIR)
 Q
 ;
COMP D TD W "&nbsp;"_$$^%W1DICT("COMPANYNAME")_"</td>"
 W "<td colspan=""2"">&nbsp;"
 D INP("COMP",400*$$KF,24,$$^%W1DIR)
 Q
 ;
STREET D TD W "&nbsp;"_$$ZW_$$^%W1DICT("STREET")_"</td>"
 W "<td colspan=""3"">&nbsp;"
 D INP("STREET","95%",30,$$^%W1DIR)
 Q
 ;
HOME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("HOME")_"</td>"
 W "<td>&nbsp;"
 D INP("HOME",120*$$KF,3,"LTR")
 Q
 ;
FLAT D TD W "&nbsp;"_$$^%W1DICT("FLAT")_"</td>"
 W "<td>&nbsp;"
 D INP("FLAT",120*$$KF,5,"LTR")
 Q
 ;
ENTRANCE D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE")_"</td>"
 W "<td>&nbsp;"
 D INP("ENTRANCE",120*$$KF,5,$$^%W1DIR)
 Q
 ;
FLOOR D TD W "&nbsp;"_$$ZW_$$^%W1DICT("FLOOR")_"</td>"
 W "<td>&nbsp;"
 D INP("FLOOR",120*$$KF,3,$$^%W1DIR)
 Q
 ;
CITY D TD W "&nbsp;"_$$ZW_$$^%W1DICT("CITY")_"</td>"
 W "<td colspan=""2"">&nbsp;"
 I $D(@$$^W4GL("P1IR"))>9 D  Q
 .N NOTAKEAWAY S NOTAKEAWAY=""
 .N NMB S NMB=CODE
 .D INPCT^W3ORDDET("CITY",400,20,$$^%W1DIR,CODE_$S(PRNEW=1:"R",1:""))
 D INP("CITY",400*$$KF,20,$$^%W1DIR)
 Q
 ;
COMMENT D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"</td>"
 W "<td colspan=""3"" >&nbsp;"
 D INP("COMMENT",670*$$KF,40,$$^%W1DIR)
 Q
 ;
AGREE W "<tr>" S TDSPAN=3
 N TDALIGN S TDALIGN=$S($$^%W1DIR="RTL":"right",1:"left")
 D TD W "<span style=""color:brown"" >"
 W "&nbsp;"_$$^%W1DICT("AGREERCVINF")_"</span>&nbsp;"
 W "</td>"
 W "<td>"
  N AGREE S AGREE="" I $$AGREE^W3L(CODE) S AGREE=" checked=""checked"" "
  W "<input type=""checkbox"" id=""AGREE"" name=""AGREE"" "_AGREE
  W " onClick=""ClickSmallChk('AGREE','lbchk')"" "
  W ">",!
  W " <label for=""AGREE"" id=""lbchk"" class=""bgbtn"" style=""cursor:pointer"">",!
   I $$AGREE^W3L(CODE) W $$SHOWV^W3CSM
   E  W $$SHOWO^W3CSM
  W " </label>",!
 W "</td>",!
 W "</tr>",!
 Q
 ;
EMAIL D TD W "&nbsp;"_$$ZW_$$^%W1DICT("EMAIL")_"</td>"
 W "<td colspan=""3"">&nbsp;" D INP("EMAIL","90%",60,"LTR")
 Q
 ;
YOMH D TD
 W "&nbsp;"_$$^%W1DICT("BIRTHDAY")_"</td>"
 W "<td dir=""LTR"""
 I $$^%W1DIR="RTL" W " align=""right"""
 W " >"
 S %W1DAT("ALIGN")=$S($$^%W1DIR="RTL":"right",1:"left")
 D INP("YOMH",8,8,"D")
 Q
 ;
ISCR ;
 D TD I '$$RKV("ISCR") W "&nbsp;</td><td>&nbsp;</td>" Q
 W "&nbsp;"_$$^%W1DICT("ISCR")_"</td><td>&nbsp;&nbsp;"
 N MZV S MZV=$S($$RKV("ISCR"):$$^%W1DICT("YES"),1:$$^%W1DICT("NO"))
 W "<span class=""hdvw"" style=""font-size:"_$$^W3FSZ(12)_""">&nbsp;"_MZV_"&nbsp;</span>",!
 Q
 ;
ISCH ;
 D TD I '$$RKV("ISCH") W "&nbsp;</td><td>&nbsp;</td>" Q
 W "&nbsp;"_$$^%W1DICT("ISCH")_"</td><td>&nbsp;&nbsp;"
 N MZV S MZV=$S($$RKV("ISCH"):$$^%W1DICT("YES"),1:$$^%W1DICT("NO"))
 W "<span class=""hdvw"" style=""font-size:"_$$^W3FSZ(12)_""">&nbsp;"_MZV_"&nbsp;</span>",!
 Q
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
 I DIR'="D" D
 .W "<input type="""_$S(RKV="PSW":"password",1:"text")_""" "
 .W " maxlength="""_SIZE_""""
 .W " style=""width:"_WD
 .I $$^%W1DIR="RTL",RKV'="EMAIL" W ";text-align:right"
 .W """"
 .W " onClick=""OnInpClick(this)"" "
 .W " onBlur=""OnInpBlur(this)"" "
 .W " dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""""
 .
 .N RKVL S RKVL=$$RKV(RKV,DIR)
 .
 .I RKV'="PSW"!'$L(RKVL) D
 ..I RKV="HOME",$G(HOME) W " value="""_HOME_"""" Q
 ..
 ..I RKV="STREET" D
 ...N VL S VL=$$RKV(RKV)
 ...W " onFocus=""noIfrHide=1"""
 ...I $D(^[$$^W3MAIN]P1STREET($$COUNTRY^W3PRM))>9 D
 ....W " onKeyUp=""FindStreet(this)"""
 ..
 ..W " value="""_RKVL_""""
 .
 .I RKV="PSW" D
 ..W " value="""_$$PSW^W3L(CODE)_""""
 ..W " onKeyUp=""NumberOnly(event,'PSW')"""
 ..W " onClick=""this.select()"""
 ..W " /><br /><br />",!
 ..
 ..W "<input type=""password"" maxlength="""_SIZE_""""
 ..W " style=""width:"_(360*$$KF)_"px"
 ..I $$^%W1DIR="RTL" W ";text-align:right"
 ..W """"
 ..W " value="""_RKVL_""""
 ..W " dir="""_DIR_""" name=""PSW"" id=""PSW1"""
 ..W " onKeyUp=""NumberOnly(event,'PSW1')"""
 ..W " onClick=""this.select()"""
 .
 .I RKV="EMAIL" D
 ..W " onKeyUp=""EnglishOnly(event,'EMAIL')"""
 .
 .W " />",!
 ;
 I $G(PRM)="IN",DIR="D" D
 .I '$G(CODE) D ^%W1DAT("YOMH","-","") Q
 .D ^%W1DAT("YOMH",$$RKV(RKV),"") Q
 ;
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
 .W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_WD_""""
 .W " dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""" value="""_CODE_""""
 .W " onKeyPress=""KeyPress(this,event)"""
 .W " onBlur=""TestCust('CODE');CheckCode(this)"""
 .W " />"
 W "</td>",!
 Q
 ;
RKV(FLD,DIR)
 N A
 I $$P(FLD)'="",$$D^W3L(CODE) Q $$P(FLD)
 ;
 I $G(JB),$D(@$$^W3ORD@(JB))#2,PRNEW D  I $G(A)'="" Q A
 .S A=$$GET^W3HZMST(JB,FLD,$$^W3ORD)
 .I $$GET^W3HZMST(JB,"CITY",$$^W3ORD)="TAKEAWAY",FLD="STREET"!(FLD="HOME")!(FLD="FLAT")!(FLD="FLOOR")!(FLD="ENTRANCE") S A=""
 .I A="" S A="&nbsp;" Q
 .S A=$$H2U^%L1FRM(A) Q
 ;
 I $$P(FLD)'="" Q $$P(FLD)
 ;
 Q "&nbsp;"
 ;
P(FLD)
 N OK S OK=0
 I $G(CODE)="" Q ""
 I $G(PRNEW)=1 Q ""
 I '$$D^W3L(CODE),$G(PRNEW)'=2 Q ""
P1 I FLD="CODE" Q $G(CODE)
 I FLD="NMB" Q $$TELB^W3L(CODE,GL)
 I FLD="NAME" Q $$H2U^%L1FRM($$LKH^W3L(CODE,GL))
 I FLD="PSW" Q $$PSW^W3L(CODE,GL)
 I FLD="PELE" Q $$PELE^W3L(CODE,GL)
 I FLD="STREET" Q $$H2U^%L1FRM($$KTV^W3L(CODE,GL))
 I FLD="HOME" Q $$BAIT^W3L(CODE,GL)
 I FLD="FLAT" Q $$DIRA^W3L(CODE,GL)
 I FLD="ENTRANCE" Q $$H2U^%L1FRM($$CNISA^W3L(CODE,GL))
 I FLD="FLOOR" Q $$H2U^%L1FRM($$KOMA^W3L(CODE,GL))
 I FLD="CITY" Q $$H2U^%L1FRM($$IR^W3L(CODE,GL))
 I FLD="COMMENT" Q $$H2U^%L1FRM($$CMNT^W3L(CODE,GL))
 I FLD="EMAIL" Q $$EMAIL^W3L(CODE,GL)
 I FLD="FAX" Q $$FAX^W3L(CODE,GL)
 I FLD="YOMH" Q $$JOMH^W3L(CODE,GL)
 I FLD="ISCR" Q $$ISCR^W3L(CODE,GL)
 I FLD="ISCH" Q $$ISCH^W3L(CODE,GL)
 I FLD="COMP" Q $$H2U^%L1FRM($$COMP^W3L(CODE,GL))
 I FLD="AGREE" Q $$AGREE^W3L(CODE,GL)
 Q ""
 ;
KF(STAM) ;
 I $$^W4SMALL,'$$^W4SIMUL Q 1
 Q .3
 
 
 
 
 
 
 
 
 
 
