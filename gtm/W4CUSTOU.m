W4CUSTOU(PRM,CODE) ; [ 25.06.26 08:09 ] [ 29.09.15 10:25 ] [ 03.01.14 13:01 ] 
 N (JB,%ARG,CODE,PRM)
 N TDWIDTH,TDALIGN,TDDIR
 D KILL^%W3DEB("W4CUSTOU")
 D PUT^%W3DEB("W4CUSTOU","CODE=CODE & PRM=PRM & %ARG=[%ARG")
 S PR800=$$GET^%W1PRM("PR800")
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 D PUT^%W3DEB("W4CUSTTB","MSD=MSD")
 ;
 N GL D GL^W3L
 I '$D(CODE) S CODE=""
 N PRNEW S PRNEW=0 I $G(CODE)["NEW" S CODE="",PRNEW=1
 ;
 W "<div align=""center"">",!
 W "<table id=""TblHeadVw"" class=""hdvw"" width=""100%"" style=""font-size:"_$$^W3FSZ($S(PR800:16,1:18))_""" border=""1"">",!
 W "<tr><td dir="""_$$^%W1DIR_""" style=""padding:3"">"_$$^%W1DICT("CUSTOMTABLE")_"</td></tr>",!
 W "</table>",!
 W "<span style='color:red'>"_$$^%W1DICT("FLDMUSTASTR")_"</span>",!
 W "<br>",!
 ;
 W "<table width=""60%"" border=0 dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
  D CODE,NAME
 W "</tr>",!
 W "</table>",!
 ;
 W "<table style=""border:solid;border-style:groove;border-color:#eaeaea"" cellpadding=""10"" width=""60%"" border=""0"" dir="""_$$^%W1DIR_""" >",!
 W "<tr>" D GROUP,MAZAV W "</tr>",!
 W "<tr>" D DEP,ROLE W "</tr>",!
 ;
 W "<tr>",!
 D FLOOR
 D FLAT
 W "</tr>",!
 ;
 W "<tr>"
 D EMAIL("EMAIL")
 W "</tr>",!
 ;
 W "<tr>",!
 D COMMENT
 W "</tr>",!
 ;
 W "<tr>",!
 D ISCR,ISCH
 W "</tr>",!
 .;
 ;
 W "<tr>",!
 D GDCR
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
       D ROUNDBUT^%W1JS("rbtsubm",$$^%W1DICT("SUBMIT"),"SubmOu('"_PRNEW_"','"_MSD_"')","color:green","wh,22")
  W "</td>",!
  W "<td>",!
       D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
   W "</td></tr></table>",!
 W "</div>",!
 Q
 ;
CODE D TD W "&nbsp;"_$$ZW_$$^%W1DICT("MOBIL")
 W "<td>" D INPC("CODE",100,12)
 W "&nbsp;&nbsp;<img id=""filter"" src=""w3filter.jpg"""
 W " "_$$^W4TOUCH_"=""Find('CODE','CODE!','LKH')"" >",!
 W "</td>",!
 Q
 ;
NMB D TD W "&nbsp;"_$$^%W1DICT("MOBIL")
 W "<td>"_$G(CODE)_"</td>",!
 Q
 ;
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td><td>&nbsp;" D INP("PELE",100,12,"LTR")
 Q
 ;
NAME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("NAME")_"</td><td>&nbsp;&nbsp;"
 D INP("NAME",160,30,$$^%W1DIR)
 Q
 ;
ROLE D TD W "&nbsp;"_$$^%W1DICT("ROLE")_"</td><td>&nbsp;&nbsp;"
 D INP("ROLE",160,30,$$^%W1DIR)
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
 .S SEL=SEL_"<option value="""_N_""" "_SELECTED_" >"_N_" "_$$H2U^%L1FRM($G(@$$^W4GL("SUGL")@(N)))_"</option>"
 Q SEL
 ;
DEP D TD W "&nbsp;"_$$^%W1DICT("DEPARTMENT")_"</td>"
 W "<td>&nbsp;"
 D INP("DEP",180,30,$$^%W1DIR)
 Q
 ;
FLAT D TD W "&nbsp;"_$$^%W1DICT("ROOM")_"</td><td>&nbsp;&nbsp;"
 D INP("FLAT",30,5,"LTR")
 Q
 ;
FLOOR D TD W "&nbsp;"_$$^%W1DICT("FLOOR")_"</td><td>&nbsp;"
 D INP("FLOOR",30,3,$$^%W1DIR)
 Q
 ;
COMMENT ;
 D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"</td>"
 W "<td colspan=""3"">&nbsp;"
 D INP("COMMENT","95%",60,$$^%W1DIR)
 Q
 ;
EMAIL(ID) ;
 D TD W "&nbsp;"_$$^%W1DICT("EMAIL")_"</td>"
 W "<td colspan=""3"">&nbsp;"
 N EMAIL X "S EMAIL=$$"_ID_"^W4L(CODE)"
 N PRMAIL
 I EMAIL["@",EMAIL[".",$F(EMAIL,".")>$F(EMAIL,"@") D
 .W $$^W4MAILTO(EMAIL),!  S PRMAIL=""
 D INP(ID,"95%",60,"LTR")
 Q
 ;
MAZAV ;
 D TD
 W "&nbsp;"_$$^%W1DICT("CUSTCLOSED")_"</td><td>&nbsp;&nbsp;"
 W "<input type=""checkbox"" id=""MAZAV"" "_$S('$$RKV("MAZAV")&$$D^W4L(CODE):" checked=""checked""",1:"")_" />"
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
 . W "<input id=""GDCR"" type=""text"" maxlength=""10"" style=""text-align:right"" dir=""LTR"" size=""10"" value="""_$J($$GDCR^W4L(CODE),2,2)_"""/>"
 I $$^W4LKH W "&nbsp;"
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
 ..W " value="""_RKVL_""""
 .
 .I RKV="EMAIL" D
 ..W " onKeyUp=""EnglishOnly(event,'EMAIL')"""
 .
 .W " />",!
 ;
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0)_"<a/>"
 I RKV["EMAIL"!$D(PRMAIL),$G(PRM)="IN",$L($G(EMAIL)) W "</a>",!
 W "</td>",!
 Q
 ;
 ;
INPC(RKV,WD,SIZE) ;
 I $G(PRM)="IN" D
 .N CD S CD=$$GET^%W1PRM("CODE")
 .I CD["!" S CODE=$P(CD,"!")
 .I PRNEW S CODE=$$^W4CDLK(CODE)
 .W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_WD_";text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 .W " dir=""LTR"" name="""_RKV_""" id="""_RKV_""" value="""_CODE_""""
 .W " onKeyPress=""KeyPress(this,event)"""
 .W " onChange=""Find('CODE','CODE','LKH')"" >",!
 ;
 I $G(PRM)="VW" W "<a> :&nbsp;"_$$RKV(0) ; NOM
 Q
 ;
 ;
RKV(FLD,DIR)
 N A
 I $$P(FLD)'="",$$D^W4L(CODE) Q $$P(FLD)
 ;
 I $$P(FLD)'="" Q $$P(FLD)
 ;
 Q "&nbsp;"
 ;
 ;
P(FLD)
 N OK S OK=0
 I $G(CODE)="" Q ""
 I '$$D^W4L(CODE) Q ""
P1 I FLD="CODE" Q $G(CODE)
 I FLD="NAME" Q $$H2U^%L1FRM($$LKH^W4L(CODE))
 I FLD="MAZAV" Q $$MAZAV^W4L(CODE)
 I FLD="PELE" Q $$PELE^W4L(CODE)
 I FLD="FLAT" Q $$DIRA^W4L(CODE)
 I FLD="FLOOR" Q $$H2U^%L1FRM($$KOMA^W4L(CODE))
 I FLD="COMMENT" Q $$H2U^%L1FRM($$CMNT^W4L(CODE))
 I FLD="EMAIL" Q $$EMAIL^W4L(CODE)
 I FLD="ISCR" Q $$ISCR^W4L(CODE)
 I FLD="ISCH" Q $$ISCH^W4L(CODE)
 I FLD="GDCR" Q $$GDCR^W4L(CODE)
 I FLD="ROLE" Q $$H2U^%L1FRM($$ROLE^W4L(CODE))
 I FLD="DEP" Q $$H2U^%L1FRM($$DEP^W4L(CODE))
 Q ""
 ;
VW ;
 N PRM S PRM="VW"
 W "<div align=""center"" >",!
 W "<table width=100% dir="""_$$^%W1DIR_""" >",!
 W "<tr>" D NMB
 D NAME
 W "</tr>"
 ;
 W "<tr>",!
 D DEP
 D ROLE
 W "</tr>",!
 ;
 W "<tr>",!
 D FLOOR
 D FLAT
 W "</tr>",!
 ;
 W "</table>",!
 ;
 W "<table width=100% dir="""_$$^%W1DIR_""" />",!
 W "<tr>",!
  D COMMENT
 W "</tr>",!
 W "<tr>",!
  D EMAIL("EMAIL")
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVE(PRM) ;
 N MC,I
 S MC="CODE~NAME!H~MAZAV"
 S MC=MC_"~DEP!H~ROLE!H"
 S MC=MC_"~FLOOR~FLAT!H~COMMENT!H~EMAIL~GROUP~GDCR"
 S MC=MC_"~ISCR~ISCH"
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
 .I RG="H"&($$^%W1DIR="RTL") S VL=$$INVH^%L1FRM(VL)
 .N A,A1,J S A=$$SPA^%L1FRM(VL)
 .S A1="" F J=1:1:$L(A) D
 ..N SMB S SMB=$E(A,J)
 ..I $A(SMB)<32!($A(SMB)>122) Q
 ..S A1=A1_SMB
 .S @FLD=A1
 ;
 I $G(CODE)="" Q "CODE!D"
 ;
 S CODE=$TR(CODE," -","")
 ;
 I CODE'?1N.N!($L(CODE)<4) Q "CODE!D"
 I '$L(NAME) Q "NAME!D"
 ;
PUT21 N RZD S RZD="*" Q:NAME=""  Q:CODE=""
 N ST S ST="LKH="_NAME_"<>MAZAV="_'$G(MAZAV)
 S ST=ST_"<>DEP="_DEP_"<>ROLE="_ROLE
 S ST=ST_"<>KOMA="_FLOOR_"<>DIRA="_FLAT_"<>CMNT="_COMMENT
 S ST=ST_"<>EMAIL="_EMAIL_"<>SUGL="_$G(GROUP)
 S ST=ST_"<>GDCR="_GDCR_"<>ISCR="_ISCR_"<>ISCH="_$G(ISCH)
 ;
 D PUT^%W3DEB("W4CUSTOU-SAVE","ST=ST")
 ;
 D GL^W3L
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
 I $G(MSD) D ^%S2GLSV(GL_"("""_CODE_""")",$$^W3FGIB(MSD))
 Q 1
 ;
TEL(TEL,PR)
 I $G(PR)="M"!$L(TEL),$TR(TEL,"-","")'?7N.N Q 0
 Q 1
 ;
N(RKV,PR) ;
 I $G(PR)="M"!$L(RKV),RKV'?1N.N Q 0
 Q 1
 
