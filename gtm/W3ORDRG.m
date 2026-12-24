W3ORDRG(PRM,CODE) ; [ 17.10.18 12:40 ] [ 02.12.14 12:01 ] [ 13.10.13 13:47 ] 
 ;
 I $$OUTCOMP^W3VHOD D ^W3RGOU(PRM,CODE) Q
 ;
 ;;W "<form onsubmit=""return ValidateRG()"" action=""w3ordlk.jsp"" >",!
 N (JB,%ARG,CODE,PRM)
 N TDWIDTH,TDALIGN,TDDIR
 D KILL^%W3DEB("W3ORDRG")
 D PUT^%W3DEB("W3ORDRG","CODE=CODE & PRM=PRM & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 D PUT^%W3DEB("W3ORDRG","MSD=MSD")
 ;
 N GL D GL^W3L
 I '$D(CODE) S CODE=""
 N PRNEW S PRNEW=0 I $G(CODE)["NEW" S CODE="",PRNEW=1
 I $$ONLINE^W4DLVCSR D
 .I $G(CODE)["!" S CODE=$P(CODE,"!"),PRNEW=2,GL=$$GLA^W3L
 .E  I CODE'="",'$$D^W3L(CODE) S GL=$$GLA^W3L,PRNEW=2
 ;
 W "<div>",!
 ;
 W "<div align=""center"" >",!
 W "<table id=""TblHeadVw"" class=""hdvw"" width=""100%"" style=""font-size:"_$$^W3FSZ($S(PR800:16,1:18))_""" border=""1"">",!
 I 'CODE W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"_$$^%W1DICT("NEWREGISTRY")_"</td></tr>",!
 I CODE W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"_$$^%W1DICT("UPDATEPROFILE")_"</td></tr>",!
 W "</table>",!
 W "<span style='color:red'><strong>"_$$^%W1DICT("FLDMUSTASTR")_"</strong></span>",!
 W "<br>",!
 W "<table width=90% border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
 D CODE
 D PSW
 W "</tr>",!
 W "</table>",!
 ;
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea;cellpadding:10;background-color:white;color:black"" width=90% border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr>" D NAME,COMP W "</tr>",!
 W "<tr>",!
 D NMB
 D PELE
 W "</tr><tr>",!
 D EMAIL
 D FAX
 W "</tr><tr>",!
 D CITY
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
 D COMMENT,YOMH
 W "</tr>",!
 W "<tr>",!
 D AGREE
 W "</tr>",!
 W "<tr>",!
 D ISCR,ISCH
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 W "<br>",!
 W "<div align=""center"">",!
 ;
 ;W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" style=""color:green"" onClick=""Submit('"_PRNEW_"','"_MSD_"')"" />",!
 W "<table><tr><td>",!
 D ROUNDBUT^%W1JS("rbtsubm",$$^%W1DICT("SUBMIT"),"Submit('"_PRNEW_"','"_MSD_"')","color:green","wh,22")
 ;W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" style=""color:red"" onClick=""Back('"_PRNEW_"','"_MSD_"')"" />",!
 W "</td><td>",!
 D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back('"_PRNEW_"','"_MSD_"')","color:red","wh,22")
 W "</td></tr></table>",!
 W "</div>",!
 ;
 W "</div>",! ; -- KLALI
 Q
 ;
CODE N TDALIGN S TDALIGN=$S($$^%W1DIR="RTL":"right",1:"left")
 S TDWIDTH="15%"
 D TD W "&nbsp;"_$$ZW_$$^%W1DICT("USERCODE")_"<br><span style=""font-size:"_$$^W3FSZ(8)_""">"_$$^%W1DICT("TELRECOMMEND")_"</span></td>"
 W "<td>" D INPC("CODE",100,12,"LTR")
 Q
PSW S TDWIDTH="15%" S TDALIGN=$S($$^%W1DIR="RTL":"right",1:"left") D TD
 W "&nbsp;"_$$ZW_$$^%W1DICT("PASSWORD")_"<br/>"
 W "<span>"_$$^%W1DICT("NUMBERONLY")_"</span><br>"_$$^%W1DICT("RETYPEPSW")_"</td><td>"
 D INP("PSW",60,12,"LTR")
 Q
NMB D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL")_"</td><td>&nbsp;&nbsp;" D INP("NMB",130,18,"LTR")
 Q
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td><td>&nbsp;" D INP("PELE",130,18,"LTR")
 Q
NAME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("NAME")_"</td><td>&nbsp;&nbsp;" D INP("NAME",160,30,$$^%W1DIR)
 Q
COMP D TD W "&nbsp;"_$$^%W1DICT("COMPANYNAME")_"</td><td>&nbsp;" D INP("COMP",160,30,$$^%W1DIR)
 Q
STREET D TD W "&nbsp;"_$$ZW_$$^%W1DICT("STREET")_"</td><td>&nbsp;" D INP("STREET","95%",30,$$^%W1DIR)
 Q
HOME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("HOME")_"</td><td>&nbsp;&nbsp;" D INP("HOME",40,4,"LTR")
 Q
FLAT D TD W "&nbsp;"_$$^%W1DICT("FLAT")_"</td><td>&nbsp;" D INP("FLAT",40,5,"LTR")
 Q
ENTRANCE D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE")_"</td><td>&nbsp;&nbsp;" D INP("ENTRANCE",40,5,$$^%W1DIR)
 Q
FLOOR D TD W "&nbsp;"_$$ZW_$$^%W1DICT("FLOOR")_"</td><td>&nbsp;" D INP("FLOOR",30,3,$$^%W1DIR)
 Q
CITY D TD W "&nbsp;"_$$ZW_$$^%W1DICT("CITY")_"</td><td>&nbsp;&nbsp;"
 I $D(@$$^W4GL("P1IR"))>9 D  Q
 .N NOTAKEAWAY S NOTAKEAWAY=""
 .D INPCT^W3ORDDET("CITY",130,20,$$^%W1DIR,CODE_$S(PRNEW=1:"R",1:""))
 D INP("CITY",130,20,$$^%W1DIR)
 Q
COMMENT D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"</td><td>&nbsp;&nbsp;" D INP("COMMENT",300,40,$$^%W1DIR)
 Q
AGREE S TDSPAN=4
 D TD
 W "&nbsp;"_$$^%W1DICT("AGREERCVINF")_"&nbsp;&nbsp;"
 N AGREE S AGREE="" I $$AGREE^W3L(CODE) S AGREE=" checked=""checked"" "
 W "<input type=""checkbox"" id=""AGREE"" name=""AGREE"" "_AGREE
 I $G(PRM)'="IN" W " disable=""disable"" "
 W """></td>"
 Q
EMAIL D TD W "&nbsp;"_$$ZW_$$^%W1DICT("EMAIL")_"</td><td>&nbsp;&nbsp;" D INP("EMAIL","95%",60,"LTR")
 Q
FAX D TD W "&nbsp;"_$$^%W1DICT("FAX")_"</td><td>&nbsp;" D INP("FAX",130,18,"LTR")
 Q
YOMH D TD
 W "&nbsp;"_$$^%W1DICT("BIRTHDAY")_"</td>"
 W "<td dir=""LTR"""
 I $$^%W1DIR="RTL" W " align=""right"""
 W " >"
 S %W1DAT("NODAY")=""
 S %W1DAT("ALIGN")=$S($$^%W1DIR="RTL":"right",1:"left")
 D INP("YOMH",8,8,"D")
 Q
ISCR ;
 D TD I '$$RKV("ISCR") W "&nbsp;</td><td>&nbsp;</td>" Q
 W "&nbsp;"_$$^%W1DICT("ISCR")_"</td><td>&nbsp;&nbsp;"
 N MZV S MZV=$S($$RKV("ISCR"):$$^%W1DICT("YES"),1:$$^%W1DICT("NO"))
 ;;W "<span style=""color:white;background-color:red"">&nbsp;"_MZV_"&nbsp;</span>",!
 W "<span class=""hdvw"" style=""font-size:"_$$^W3FSZ(12)_""">&nbsp;"_MZV_"&nbsp;</span>",!
 Q
ISCH ;
 D TD I '$$RKV("ISCH") W "&nbsp;</td><td>&nbsp;</td>" Q
 W "&nbsp;"_$$^%W1DICT("ISCH")_"</td><td>&nbsp;&nbsp;"
 N MZV S MZV=$S($$RKV("ISCH"):$$^%W1DICT("YES"),1:$$^%W1DICT("NO"))
 ;W "<span style=""color:white;background-color:red"">&nbsp;"_MZV_"&nbsp;</span>",!
 W "<span class=""hdvw"" style=""font-size:"_$$^W3FSZ(12)_""">&nbsp;"_MZV_"&nbsp;</span>",!
 Q
ZW(STAM) Q "<span style=""color:red"">*</span>"
TD ;
 W "<td "_$S($D(TDWIDTH):" width="""_TDWIDTH_"""",1:"")
 I $D(TDDIR) W " dir="""_TDDIR_""""
 I $D(TDSPAN) W " colspan="""_TDSPAN_""""
 I $D(TDALIGN) W " align="""_TDALIGN_""""
 I '$D(TDALIGN) W " align=""left"" "
 W " >",!
 K TDSPAN,TDWIDTH,TDALIGN,TDDIR
 Q
 ;
INP(RKV,WD,SIZE,DIR) ;
 I $G(PRM)="IN",DIR'="D" D
 .W "<input type="""_$S(RKV="PSW":"password",1:"text")_""" maxlength="""_SIZE_""""
 .I RKV'="PSW" W " style=""width:"_WD
 .I RKV="PSW" W " style=""width:120"
 .I $$^%W1DIR="RTL",RKV'="EMAIL" W ";text-align:right"
 .W """"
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
 ...I $D(^[$$^W3MAIN]P1STREET($$COUNTRY^W3PRM))>9 W " onKeyUp=""FindStreet(this)"""
 ..
 ..;;S RKVL=$$CLHTML^%L1FRM(RKVL)
 ..W " value="""_RKVL_""""
 .
 .I RKV="PSW" D
 ..W " value="""_$$PSW^W3L(CODE)_""""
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
 .I RKV="EMAIL" D
 ..W " onKeyUp=""EnglishOnly(event,'EMAIL')"""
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
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0) ; NOM
 W "</td>",!
 Q
 ;
RKV(FLD,DIR)
 N A
 I $$P(FLD)'="",$$D^W3L(CODE) Q $$P(FLD)
 ;
 I $G(JB),$D(@$$^W3ORD(JB)@(JB))#2,PRNEW D  I $G(A)'="" Q A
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
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
 D CITY
 D COMMENT,YOMH
 D EMAIL
 W "</tr>",!
 W "</table>",!
 w "</div>",!
 Q
 
