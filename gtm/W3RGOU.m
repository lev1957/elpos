W3RGOU(PRM,CODE) ; [ 13.10.13 13:49 ] [ 06.06.12 16:42 ] [ 03.06.12 14:21 ]
 ;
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
 W "<div style=""height:100%"" >",!
 ;
 W "<div align=""center"" >",!
 ;
 W "<table id=""TblHeadVw"" class=""hdvw"" width=""100%"" style=""font-size:"_$$^W3FSZ($S(PR800:16,1:18))_""" border=""1"">",!
 I 'CODE W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"_$$^%W1DICT("NEWREGISTRY")_"</td></tr>",!
 I CODE W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"_$$^%W1DICT("UPDATEPROFILE")_"</td></tr>",!
 W "</table>",!
 ;
 W "<span style='color:red'><strong>"_$$^%W1DICT("FLDMUSTASTR")_"</strong></span>",!
 W "<br>",!
 ;
 W "<table width=""50%"" border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
 D CODE,NAME
 W "</tr>",!
 W "</table>",!
 ;
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea;cellpadding:10;background-color:white;color:black"" width=""50%"" border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr>",!
 D DEP
 W "</tr>",!
 ;
 W "<tr>",!
 D ROLE
 W "</tr>",!
 ;
 W "<tr>"
 D FLOOR
 W "</tr>",!
 ;
 W "<tr>",!
 D FLAT
 W "</tr>",!
 ;
 W "<tr>",!
 D EMAIL
 W "</tr>",!
 ;
 W "<tr>",!
 D COMMENT
 W "</tr>",!
 ;
 W "<tr>",!
 D ISCR,ISCH
 W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 W "<br>",!
 W "<div align=""center"">",!
 ;
 ;W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" style=""color:green"" onClick=""Submit('"_PRNEW_"','"_MSD_"')"" />",!
 W "<table><tr><td>",!
 D ROUNDBUT^%W1JS("rbtsubm",$$^%W1DICT("SUBMIT"),"SubmOut('"_PRNEW_"','"_MSD_"')","color:green","wh,22")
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
 D TD W "&nbsp;"_$$ZW_$$^%W1DICT("MOBIL")_"</td>"
 W "<td>" D INPC("CODE",100,12,"LTR")
 Q
 ;
NAME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("NAME")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("NAME",180,30,$$^%W1DIR)
 Q
 ;
DEP D TD W "&nbsp;"_$$^%W1DICT("DEPARTMENT")_"</td><td>&nbsp;&nbsp;"
 D INP("DEP",180,30,$$^%W1DIR)
 Q
 ;
ROLE D TD W "&nbsp;"_$$^%W1DICT("ROLE")_"</td><td>&nbsp;&nbsp;"
 D INP("ROLE",180,30,$$^%W1DIR)
 Q
 ;
FLOOR D TD W "&nbsp;"_$$^%W1DICT("FLOOR")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("FLOOR",30,3,$$^%W1DIR)
 Q
 ;
FLAT D TD W "&nbsp;"_$$^%W1DICT("ROOM")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("ROOM",40,5,"LTR")
 Q
 ;
COMMENT D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("COMMENT","95%",60,$$^%W1DIR)
 Q
 ;
EMAIL D TD W "&nbsp;"_$$ZW_$$^%W1DICT("EMAIL")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("EMAIL","95%",60,"LTR")
 Q
 ;
ISCR ;
 D TD I '$$RKV("ISCR") W "&nbsp;</td><td>&nbsp;</td>" Q
 W "&nbsp;"_$$^%W1DICT("ISCR")_"</td><td>&nbsp;&nbsp;"
 N MZV S MZV=$S($$RKV("ISCR"):$$^%W1DICT("YES"),1:$$^%W1DICT("NO"))
 ;;W "<span style=""color:white;background-color:red"">&nbsp;"_MZV_"&nbsp;</span>",!
 W "<span class=""hdvw"" style=""font-size:"_$$^W3FSZ(12)_""">&nbsp;"_MZV_"&nbsp;</span>",!
 Q
 ;
ISCH ;
 D TD I '$$RKV("ISCH") W "&nbsp;</td><td>&nbsp;</td>" Q
 W "&nbsp;"_$$^%W1DICT("ISCH")_"</td><td>&nbsp;&nbsp;"
 N MZV S MZV=$S($$RKV("ISCH"):$$^%W1DICT("YES"),1:$$^%W1DICT("NO"))
 ;W "<span style=""color:white;background-color:red"">&nbsp;"_MZV_"&nbsp;</span>",!
 W "<span class=""hdvw"" style=""font-size:"_$$^W3FSZ(12)_""">&nbsp;"_MZV_"&nbsp;</span>",!
 Q
 ;
ZW(STAM) Q "<span style=""color:red"">*</span>"
 ;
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
 .I RKV="EMAIL" D
 ..W " onKeyUp=""EnglishOnly(event,'EMAIL')"""
 .
 .W " value="""_RKVL_""" "
 .W " />",!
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
 I $$P(FLD)'="" Q $$P(FLD)
 ;
 Q "&nbsp;"
 ;
 ;
P(FLD)
 N OK S OK=0
 I $G(CODE)="" Q ""
 I $G(PRNEW)=1 Q ""
 I '$$D^W3L(CODE),$G(PRNEW)'=2 Q ""
P1 I FLD="CODE" Q $G(CODE)
 I FLD="NAME" Q $$H2U^%L1FRM($$LKH^W3L(CODE,GL))
 I FLD="PELE" Q $$PELE^W3L(CODE,GL)
 I FLD="DEP" Q $$H2U^%L1FRM($$DEP^W4L(CODE,GL))
 I FLD="ROLE" Q $$H2U^%L1FRM($$ROLE^W4L(CODE,GL))
 I FLD="FLAT"!(FLD="ROOM") Q $$DIRA^W3L(CODE,GL)
 I FLD="ENTRANCE" Q $$H2U^%L1FRM($$CNISA^W3L(CODE,GL))
 I FLD="FLOOR" Q $$H2U^%L1FRM($$KOMA^W3L(CODE,GL))
 I FLD="COMMENT" Q $$H2U^%L1FRM($$CMNT^W3L(CODE,GL))
 I FLD="EMAIL" Q $$EMAIL^W3L(CODE,GL)
 I FLD="ISCR" Q $$ISCR^W3L(CODE,GL)
 I FLD="ISCH" Q $$ISCH^W3L(CODE,GL)
 Q ""
 ;
NMB D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td><td>&nbsp;"
 D INP("CODE",130,18,"LTR")
 Q
 ;
VW ;
 N PRM S PRM="VW"
 W "<div align=""center"" >",!
 ;
 W "<table width=100% dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
  D NMB
  D NAME
 W "</tr><tr>",!
  D FLAT
  D FLOOR
 W "</tr>",!
 W "</table>",!
 ;
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
  D EMAIL
  D COMMENT
 W "</tr>",!
 W "</table>",!
 ;
 W "</div>",!
 Q
