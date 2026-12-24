W3ORDHD(PRM,CODE) ; [ 25.11.26 10:46 ] [ 26.09.24 13:11 ] [ 18.01.24 17:42 ] 
 N FUTDAT,TODAT,TOTIME,PRMENU
 N MSD S MSD=$$GET^%W1PRM("MSD")
 Q:'$G(MSD)  Q:'$G(JB)
 S PRMENU=0
 I CODE["$" S CODE=$TR(CODE,"$",""),PRMENU=1
 S CODE=$$SPA^%L1FRM(CODE)
 I $L($G(CODE))>3 D PUT^%W1PRM("CODE",CODE)
 I $L($G(CODE))<4 S CODE=$$GET^%W1PRM("CODE")
 ;
 I '$D(^[$$^W3MAIN]TMPORD(JB)),$D(@$$^W3ORD(JB)@(JB)) M ^[$$^W3MAIN]TMPORD(JB)=@$$^W3ORD(JB)@(JB)
 ;
 N NMB I 'PRMENU S NMB=$$NMB^W3HZMST(JB)
 I PRMENU S NMB=$P(CODE,"~")
 N HOMEPRM S HOMEPRM="" I CODE["~" S HOMEPRM=$P(CODE,"~",2),CODE=$P(CODE,"~")
 ;
 I CODE["!" D
 .S NMB=$$SPA^%L1FRM($P(CODE,"!")),CODE=""
 .D FILL(NMB)
 .I '$P($G(^[$$^W3MAIN]TMPORD(JB)),"~",1) S $P(^[$$^W3MAIN]TMPORD(JB),"~",1)=$TR(NMB,"-","")
 .S ^[$$^W3MAIN]TMPORD(JB,"NOCODE")=""
 ;
 I $G(CODE)="",$$LKH^W3L(NMB)="" S CODE=$G(NMB)
 ;
 D KILL^%W3DEB("W3ORDHD")
 D PUT^%W3DEB("W3ORDHD","ARG=[%ARG & CODE=CODE & JB=JB &MSD=MSD &NMB=NMB")
 ;
 D PUT^%W1PRM("NMB",NMB)
 ;
 N GL S GL="^[$$^W3MAIN]TMPORD"
 ;
 I $G(JB),$G(CODE),$D(^LKH(CODE)),$$NEWORD(JB)!PRMENU D
 .S $P(@GL@(JB),"~",1)=$$TELB^W3L(CODE)
 .S $P(@GL@(JB),"~",2)=$$LKH^W3L(CODE)
 .S $P(@GL@(JB),"~",3)=$$KTV^W3L(CODE)
 .S $P(@GL@(JB),"~",7)=$$CMNT^W3L(CODE)
 .S $P(@GL@(JB),"~",13)=$$KOMA^W3L(CODE)
 .S $P(@GL@(JB),"~",14)=$$DIRA^W3L(CODE)
 .S $P(@GL@(JB),"~",15)=$$BAIT^W3L(CODE)
 .S $P(@GL@(JB),"~",16)=$$CNISA^W3L(CODE)
 .S $P(@GL@(JB),"~",27)=$TR(CODE,"-$","")
 .S $P(@GL@(JB),"~",31)=$$IR^W3L(CODE)
 .S $P(@GL@(JB),"~",32)=$$PELE^W3L(CODE)
 ;
 ;
 W "<form id=""FormHD"" name=""FormHD"">",!
 ;
 ;------------------------------ PRM="INP" -----------
 ;
 D OPTABLE W ">",!
 ;
 I $$^%W1LNG="H" D  ; ---------------- HEBREW -----
 .W "<tr>"
  .N WIDTH,ALIGN
  .S WIDTH="16%" D TEL
  .S WIDTH="15%" D PELE
  .S WIDTH="21%" D NAME
  .S WIDTH="16%",ALIGN="center" D CITY
  .S ALIGN=$S($$^%W1DIR="RTL":"left",1:"right") S WIDTH="30%" D STREET
 .W "</tr>",!
 .W "</table>",!
 .W !
 .
 .D OPTABLE W " >",!
 .W "<tr>",!
 .;
 .D HOME
 .D FLAT
 .D ENTRANCE
 .D FLOOR
 .D COMMENT
 .S %W1DAT("W3ORDHD")=""
 .S WIDTH="16%" D DAT
 .S %W1DAT("W3ORDHD")=""
 .D SHAA
 ;
 ;
 I $$^%W1LNG'="H" D  ;-------------- INPUT LOAZIT --------------
 .W "<tr>"
 .W "<td width=""45%""><table width=""100%"" "
   .N SPAN,%W1DAT
   .D RWSTYLE
   .W "><tr>",!
   .D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL")_"&nbsp;" D TDE
   .D TD D INP("NMB",100,14,"LTR") D TDE
   .D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"&nbsp;&nbsp;" D TDE
   .D TD D INP("PELE",100,14,"LTR") D TDE
   .W "</tr>"
   .
   .W "<tr>"
   .D TD W "&nbsp;"_$$ZW_$$^%W1DICT("STREET") D TDE
   .S SPAN=2 D TD D INP("STREET","100%",40,$$^%W1DIR,"T") D TDE
   .W "<td align=""right"">"_$$^%W1DICT("HOME") D TDE
   .W "</tr>",!
   .
   .W "<tr>",!
   .D TD W "&nbsp;"_$$^%W1DICT("COMMENT")_"&nbsp;&nbsp;" D TDE
   .S SPAN=2 D TD D INP("COMMENT","100%",40,$$^%W1DIR,"T") D TDE
   .W "<td align=""right"">",$$^%W1DICT("TODATE") D TDE
   .W "</tr>",!
   .
   .W "</table></td>"
   .
   .W "<td width=""28%""><table width=""100%"" "
   .D RWSTYLE
   .W "><tr>"
   .W "<td align=""right"">&nbsp;"_$$ZW_$$^%W1DICT("NAME")_"&nbsp;" D TDE
   .S SPAN=2,WIDTH="55%" D TD D INP("NAME","100%",30,$$^%W1DIR,"T") D TDE
   .W "</tr><tr>",!
   .
   .W "<td>&nbsp;" W:$$^%W1LNG="R" "&nbsp;&nbsp;&nbsp;&nbsp;" D INP("HOME",30,3,"LTR") D TDE
   .W "<td align=""right"">" W $$^%W1DICT("FLAT") D TDE
   .D TD W:$$^%W1LNG="R" "&nbsp;&nbsp;" D INP("FLAT",40,5,"LTR") D TDE
   .W "</tr>"
   .
   .W "<tr>" S %W1DAT("TD")="",%W1DAT("W3ORDHD")="" D DAT ; -- V ^%W1DAT <TD>TEXT</TD><TD>DATE</TD>
   .S %W1DAT("W3ORDHD")=""
   .D SHAA W "</tr></table></td>",!
   .
   .W "<td><table width=""100%""" D RWSTYLE
   .W "> <tr>",!
   .W "   <td width=""35%"" align=""right"">&nbsp;"_$$ZW_$$^%W1DICT("CITY") D TDE
   .S SPAN=3,ALIGN="right" D TD D INPCT("CITY",120,$$^%W1DIR,"T")
   .W "   </tr><tr>",!
   .w "  <td width=""35%"" align=""right""> &nbsp;"_$$^%W1DICT("ENTRANCE") D TDE
   .D TD D INP("ENTRANCE",30,5,$$^%W1DIR) D TDE
   .W "  <td width=""27%"" align=""right"">&nbsp;"_$$^%W1DICT("FLOOR") D TDE
   .W "  <td width=""15%"" align=""right"">" D INP("FLOOR",30,3,$$^%W1DIR) D TDE
   .W " </tr>"
   .W "<tr><td>&nbsp;</td></tr>"
   .W "</table></td>"
 ;
 W "</tr>",!
 W "</table>",!
 W "</form>",!
 ;
 I $G(FUTDAT),$G(PRM)'="VW" D
 .W "<script>",!
 .W "Msg(""FUTDAT"","""")",!
 .W "</script>",!
 Q
 ;
CODE D TD W "&nbsp;"_$$ZW_$$^%W1DICT("CUSTCODE")_"&nbsp;"
 I $G(W3FAXHTM),$$^%W1LNG="H" W "&nbsp;&nbsp;"
 N CODE S CODE=$$RKV("CODE")
 I CODE=""!(CODE="&nbsp;") S CODE=$$^%W1DICT("GUEST")
 W ":&nbsp;"_$$SPANSTYLE("")_CODE_"</span>" D TDE
 Q
 ;
NMB D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL")_"&nbsp;"
 I $$^W4DLVCSR!$$DLVWEB^W4DLVCSR D  Q
 .D INP("TELB",100,$S($$^%W1LNG="H":11,1:14),"LTR") D TDE
 N WD S WD=100
 D INP("NMB",WD,$S($$^%W1LNG="H":11,1:14),"LTR") D TDE
 Q
 ;
TEL D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL")_"&nbsp;"
 N GL S GL=$$^W3ORD
 N TEL S TEL="TELB" I $L($$TELB^W3HZMST(JB))<7 S TEL="NMB"
 D INP(TEL,100,$S($$^%W1LNG="H":11,1:14),"LTR") D TDE
 Q
 ;
PELE D TD W "&nbsp;&nbsp;"_$$^%W1DICT("MOBIL")_"&nbsp;&nbsp;"
 N WD S WD="80"
 D INP("PELE",WD,$S($$^%W1LNG="H":12,1:14),"LTR") D TDE
 Q
 ;
EMAIL ;
 N CODE S CODE=$$RKV("CODE")
 Q:CODE=""
 N EMAIL S EMAIL=$$FUNC^%LCASE($$EMAIL^W3L(CODE))
 W "<td>"_$$SPANSTYLE("")_"<a href=""mailto:"_EMAIL_""">"_EMAIL_"</a></span></td>",!
 Q
 ;
NAME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("NAME")_"&nbsp;"
 I $G(W3FAXHTM),$$^%W1LNG="H" W "&nbsp;&nbsp;&nbsp;"
 N WD S WD=160
 D INP("NAME",WD,30,$$^%W1DIR,"T") D TDE
 Q
 ;
COMPANY N SPAN S SPAN=2 D TD W "&nbsp;"_$$ZW_$$^%W1DICT("COMPANYNAME")_"&nbsp;"
 I $G(W3FAXHTM),$$^%W1LNG="H" W "&nbsp;&nbsp;&nbsp;"
 N WD S WD=160
 D INP("COMP",WD,30,$$^%W1DIR,"T") D TDE
 Q
 ;
STREET W "<td "
 W "id=""tdstreet"" dir="""_$$^%W1DIR_""""
 I $D(WIDTH) W " width="""_WIDTH_"""" K WIDTH
 I $G(PRM)="VW" W " align="""_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 I $G(PRM)="IN" W " align="""_$S($$^%W1DIR="LTR":"right",1:"left")_""""
 W " style="""
 I $D(W3ORDHD("TDSTYLE")) D
 .W W3ORDHD("TDSTYLE")_";"
 W """"
 W ">"
 I $G(PRM)="VW",$$^%W1LNG'="H" W "&nbsp;"
 D STREET1
 D TDE
 Q
STREET1 ;
 W "&nbsp;"_$$ZW_$$^%W1DICT("STREET")
 I $G(W3FAXHTM) W "&nbsp;&nbsp;"
 I '$G(W3FAXHTM) W "&nbsp;&nbsp;&nbsp;&nbsp;"
 N WD S WD=210
 D INP("STREET",WD,30,$$^%W1DIR,"T")
 Q
 ;
HOME D TD W "&nbsp;"_$$ZW_$$^%W1DICT("HOME")_"&nbsp;&nbsp;"
 I $G(W3FAXHTM) W "&nbsp;"
 I $$^%W1LNG="R",$G(PRM)="IN" W "&nbsp;"
 N WD S WD=30
 D INP("HOME",WD,3,"LTR") D TDE
 Q
 ;
FLAT D TD W "&nbsp;&nbsp;"_$$^%W1DICT("FLAT")_"&nbsp;&nbsp;"
 I $$^%W1LNG="R" W "&nbsp;"
 N WD S WD=40
 D INP("FLAT",WD,5,"LTR") D TDE
 Q
 ;
ENTRANCE S:$$^%W1LNG="R"&($G(PRM)="IN") ALIGN="right"
 D TD
 W "&nbsp;&nbsp;"_$$^%W1DICT("ENTRANCE")
 I '$G(W3FAXHTM) W "&nbsp;&nbsp;"
 I $G(W3FAXHTM),$$^%W1LNG="H" W "&nbsp;"
 N WD S WD=30
 D INP("ENTRANCE",WD,5,$$^%W1DIR) I '$G(W3FAXHTM) D TDE
 Q
 ;
FLOOR I '$G(W3FAXHTM) S:$$^%W1LNG="R"&($G(PRM)="IN") ALIGN="right" D TD
 I $G(W3FAXHTM) W "&nbsp;&nbsp;&nbsp;&nbsp;"
 I $G(PRM)="IN" W "&nbsp;&nbsp;"_$$ZW_$$^%W1DICT("FLOOR")_"&nbsp;&nbsp;"
 I $G(PRM)="VW" W "&nbsp;"_$$^%W1DICT("FLOOR")_"&nbsp;"
 N WD S WD=30
 D INP("FLOOR",WD,3,$$^%W1DIR) D TDE
 Q
 ;
CITY S:$$^%W1LNG="R"&($G(PRM)="IN") ALIGN="right"
 N WIDTH D TD
 W "&nbsp;"_$$ZW_$$^%W1DICT("CITY")_"&nbsp;&nbsp;"
 I $G(W3FAXHTM),$$^%W1LNG="E" W "&nbsp;"
 N WD S WD=$S($$^%W1LNG="H":100,1:150)
 D INPCT("CITY",WD,14,$$^%W1DIR,"T")
 Q
 ;
COMMENTZG ;
 W "&nbsp;&nbsp;"_$$^%W1DICT("COMMENT")_"&nbsp;&nbsp;"
 Q
COMMENT N WIDTH
 D TD
 I $$RKV("COMMENT")="&nbsp;"!($$RKV("COMMENT")=""),$G(PRM)="VW" D  D TDE Q
 .W "&nbsp;" Q
 D COMMENTZG
 N WD S WD=245
 I $$^W4SMALL S WD="80%"
 D INP("COMMENT",WD,40,$$^%W1DIR,"T") D TDE
 Q
 ;
GETDAT(STAM) ;
 N TODAT,DAT S TODAT=+$H
 N A S A=$$^W3TIME($H,$$CITY^W3HZMST(JB)) I $D(W3TIME("ND")) S TODAT=TODAT+1
 S DAT=$$P(5)
 I DAT S TODAT=$$^%L1DC(DAT,3)
 Q TODAT
 ;
GETTIME(STAM) ;
 N TOTIME,SHAA S TOTIME=$H
 S TOTIME=$P($$^W3TIME($H,$$CITY^W3HZMST(JB)),",",2)
 S SHAA=$$P(6)
 I SHAA'?.P,SHAA'=0,SHAA'="&nbsp;" S TOTIME=$P(SHAA,":")*3600+($P(SHAA,":",2)*60)
 Q TOTIME
 ;
CHECKDAT(DT) ;
 I $G(FUTDAT),$$^%L1DC(DT,8)=6,$G(MSD)=1 Q 0
 Q ($$^W3VLDDT($$^%L1DC(DT,1))>0)
 ;
DAT ;
 N TXTDAT S TXTDAT=""
 ;
 D KILL^%W1PRM("FUTDAT")
 ;
 I '$D(%W1DAT("TD")) D  ;--- NE INOSTR VVOD
 .I $D(%W1DAT("ALIGN")) N ALIGN S ALIGN=%W1DAT("ALIGN")
 .D TD
 .I '$G(W3FAXHTM) W "&nbsp;"
 .I $G(W3FAXHTM),$$^%W1LNG="E" W "&nbsp;&nbsp;"
 .I '$D(%W1DAT("ALIGN")) S %W1DAT("ALIGN")="center"
 .S TXTDAT=$$^%W1DICT("TODATE")
 ;
 S FUTDAT=0
 ;
 I $G(PRM)="IN" D
 .S TODAT=$$GETDAT
 .S TOTIME=$$GETTIME
 .I '$$P(5),'$$P(6) I $$^W3VLDTM($ZD(TODAT,"DDMMYY"),$$T^%L1TIME(TOTIME))=-3 S TODAT=TODAT+1,FUTDAT=TODAT D PUT^%W1PRM("FUTDAT",FUTDAT)
 .I '$$CHECKDAT(TODAT) D
 ..N DT F DT=TODAT+1:1 Q:$$CHECKDAT(DT)
 ..S TODAT=DT,FUTDAT=TODAT D PUT^%W1PRM("FUTDAT",FUTDAT)
 .S %W1DAT("CLND")=1
 .S $P(@GL@(JB),"~",5)=$$^%L1DC(TODAT,1)
 .D ^%W1DAT("DAT",TODAT,TXTDAT)
 ;
 I $G(PRM)="VW" D
 .I '$D(W3FAXHTM) D
 ..I '$D(%W1DAT("TXT")) S TXTDAT=$$^%W1DICT("TODT") Q
 ..S TXTDAT=%W1DAT("TXT")
 .W TXTDAT I '$$^W4SMALL W $S($G(W3FAXHTM)&($$^%W1LNG="H"):"",1:"&nbsp;")
 .N DAY S DAY=$$^%W1DICT("DAY"_$$^%L1DC($$P(5),8))
 .I $$^%W1LNG="H" S DAY=$P(DAY,";")_";"
 .W "&nbsp;:&nbsp;"_$$SPANSTYLE("")_$$P(5)_"&nbsp;"_DAY
 .W $S($G(W3FAXHTM)&($$^%W1LNG="H"):"&nbsp;",1:"")_"</span>"
 ;
 W "</td>" D VOSC
 K %W1DAT
 Q
 ;
SHAA ;
 I $G(PRM)="IN" D
 .I '$D(%W1DAT("TDTM")) D  ; -- NE INOSTR VV
 ..W "<td dir=""LTR"" id=""SHAATD"" >",!
 .W $$FILLTM(TODAT),!
 ;
 I $G(PRM)="VW" D
 .N ALIGN S ALIGN=$S($$^%W1DIR="RTL":"right",1:"left")   
 .I '$D(%W1DAT("TDTM")) S DIR="LTR" D TD
 .I $G(W3FAXHTM),$$^%W1LNG="E" W "&nbsp;&nbsp;"
 .I $D(W3FAXHTM) W $$^%W1DICT("TOTIME")_"&nbsp; :"
 .
 .W $$SPANSTYLE("")_"&nbsp;"_$$P(6)_"&nbsp;</span>"
 .
 .I $G(W3FAXHTM),$$^%W1LNG="H" W "&nbsp;"
 I '$D(%W1DAT("TDTM")) W "</td>" D VOSC
 Q
 ;
SOADIM ;
 I $G(PRM)="VW" D
 .W "<td width=""15%"">"
 .N SOAD S SOAD=$$SOAD^W3HZMST(JB) I 'SOAD W "&nbsp;" Q
 .W $$^%W1DICT("SOADIM")_" : "
 .W "<span style=""font-size:"_$$^W3FSZ(14)_";color:brown"" >"
 . W SOAD
 .W "</span>",!
 .W "</td>",!
 Q
 ;
TD ;
 W "<td "_$S($D(WIDTH):" width="""_WIDTH_"""",1:"")
 I $G(SPAN) W " colspan="""_SPAN_""""
 I $D(ALIGN) W " align="""_ALIGN_""""
 W " style="""
 I $D(SIZE) W "font-size:"_SIZE_";"
 I $D(W3ORDHD("TDSTYLE")) D
 .W W3ORDHD("TDSTYLE")_";"
 W """"
 I $D(DIR) W " dir="""_DIR_""""
 W " >" D VOSC
 K SPAN,WIDTH,ALIGN,SIZE,DIR
 Q
 ;
DATCB W "<td "
 I $G(COLSPAN) W "colspan="""_COLSPAN_""" " K COLSPAN
 I '$G(WIDTH) S WIDTH="18%"
 W " style="""
 I $D(W3ORDHD("TDSTYLE")) D
 .W W3ORDHD("TDSTYLE")_";"
 W """"
 W " width="""_WIDTH_""">"
 W "&nbsp;&nbsp;"_$$^%W1DICT("RECEIVED")_" : "
 W "<span "
 W " style="""
 I $D(W3ORDHD("SPANSTYLE")) W W3ORDHD("SPANSTYLE")
 W """"
 W ">"
 I $$NOFUTDAT^W3PRM D
 .N DATCB S DATCB=$$DATCB^W3HZMST(JB)
 .I 'DATCB D PUT^W3HZMST(JB,"DATCB",$ZD($H,"DD.MM.YY  24:60"))
 ;
 W $$RPL^%L1FRM($$DATCB^W3HZMST(JB,$G(GL,$$^W3ORD))," ","&nbsp;")
 W "</span>"
 W "</td>",!
 K WIDTH Q
 ;
TDE W "</td>" D VOSC
 Q
 ;
INP(RKV,WD,SIZE,DIR,PRTX) ;
 I $G(PRM)="IN" D
 .W "<input type=""text"" maxlength="""_SIZE_""""
 .W " style=""width:"_WD_$S(DIR="LTR":";text-align:"_$S($G(PRTX)="T":"left",1:"right"),1:"")_""""
 .W " dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""""
 .W " onKeyPress=""OnKeyPress(event)"""
 .W " onChange=""CallTfr('"_CODE_"')"""
 .I RKV'="STREET" D
 ..W " onFocus=""noIfrHide=0;ifrHide('"_RKV_"')"""
 ..W " value="""_$$RKV(RKV)_""""
 ..W " tabindex="""_$S(RKV="NMB":1,RKV="PELE":2,RKV="NAME":3,RKV="HOME":6,RKV="FLAT":7,RKV="ENTRANCE":8,RKV="FLOOR":9,RKV="COMMENT":10,1:11)_""""
 .I RKV="STREET" D
 ..N VL S VL=$$RKV(RKV)
 ..I VL'?1N.N W " value="""_$$RPL^%L1FRM(VL,"""","''")_""""
 ..I VL?1N.N W " value="""_$$H2U^%L1FRM($$SNIFA^W3SNIF(VL))_""""
 ..W " tabindex=""5"""
 ..W " onFocus=""noIfrHide=1"""
 ..N CITY S CITY=$$CITY^W3HZMST(JB,$G(GL))
 ..I $D(^[$$^W3MAIN]P1STREET($$COUNTRY^W3PRM))>9 W " onKeyUp=""FindStreet(this)"""
 .W " />"
 ;
 I $G(PRM)="VW" D
 .W ": "_$$SPANSTYLE(RKV)
 .I RKV'="STREET" W "&nbsp;"_$$RKV(RKV)_"</span>"
 .I RKV="STREET" D
 ..N VL S VL=$$RKV(RKV)
 ..I VL'?1N.N W "&nbsp;"_VL
 ..I VL?1N.N W "&nbsp;"_$$H2U^%L1FRM($$SNIFA^W3SNIF(VL))
 ..W "</span>" D VOSC
 Q
 ;
 ;
SPANSTYLE(RKV) ;
 N ST
 S ST="<span"
 I $G(RKV)'="" S ST=ST_" id='"_RKV_"'"
 I $D(W3ORDHD("SPANSTYLE")) S ST=ST_" style="""_W3ORDHD("SPANSTYLE")_""""
 E  I $D(SPANSTYLE) S ST=ST_" style="""_SPANSTYLE_""""
 I $D(DIR) S ST=ST_" dir="""_DIR_""""
 S ST=ST_">" K DIR,SPANSTYLE
 Q ST
 ;
 ;
INPCT(RKV,WD,SIZE,DIR,PRRG,PRTX) ;
 N SEL S SEL=""
 ;
 D PUT^%W3DEB("W3ORDHD","INPCT-RKV=RKV& INPCT-WD=WD& INPCT-SIZE=SIZE& INPCT-DIR=DIR& INPCT-PRRG=PRRG")
 ;
 I $G(PRM)="IN" D
 .I $D(@$$^W4GL("P1IR"))>9 D
 ..W "<select"
 ..W " name="""_RKV_""" id="""_RKV_""""
 ..W " tabindex=""4"""
 ..W " onChange=""ChangeCity()"" >",!
 ..W "<option>&nbsp;</option>",!
 ..W "<option value='TAKEAWAY'"
 ..I $$CITY^W3HZMST(JB)="TAKEAWAY" W " selected=""selected"""
 ..W ">"_$$^%W1DICT("TAKEAWAY")_"</option>",!
 ..N N S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D
 ...N IR S IR=$G(^(N))
 ...N IRI S IRI=IR I $$^%W1DIR="RTL" S IRI=$$INVH^%L1FRM(IR)
 ...W "<option value='"_IRI_"'"
 ...I '$G(PRRG),$TR($$CITY^W3HZMST(JB,$S($G(PRRG)="R":$$^W3ORD,1:"^[$$^W3MAIN]TMPORD")),"-"," ")=$TR(IR,"-"," ") W " selected=""selected"""
 ...I $G(PRRG),$TR($$IR^W3L(PRRG),"-"," ")=$TR(IR,"-"," ") W " selected=""selected"""
 ...W " >"_$$H2U^%L1FRM(IR)_"</option>",!
 ..W "</select>",!
 .
 .I '$D(@$$^W4GL("P1IR")) D
 ..W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_WD_";"
 ..W "text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 ..W " dir="""_$$^%W1DIR_""""
 ..W " name="""_RKV_""" id="""_RKV_""" value="""_$$RKV(RKV)_""""
 ..W " tabindex=""4"""
 ..W " onChange=""ChangeCity()""",!
 ..W " onKeyPress=""OnKeyPress(event)"""
 ..W " onFocus=""clearMenu()"" >",!
 .;;W "&nbsp;"
 ;
 I $G(PRM)="VW" D
 .W " :"_$$SPANSTYLE(RKV),"&nbsp;"
 .N MSD S MSD=$G(@$$^W3ORD(JB)@(JB,"MSD"))
 .I 'MSD S MSD=$$GET^%W1PRM("MSD")
 .
 .W $$RKV(RKV)
 .W "</span>"
 ;
 W "&nbsp;</td>" D VOSC
 Q
 ;
 ;
RKV(RKV)
 I $G(RKV)="" Q "&nbsp;"
 I '$D(GL) S GL="^[$$^W3MAIN]TMPORD"
 D PUT^%W3DEB("W3ORDHD","RKV=RKV &GL=GL")
 ;
 ;;I RKV="TELB",$G(CODE) S VL=$$TELB^W3L(CODE) Q VL
 ;;I RKV="TELB",'$G(CODE) S RKV="NMB"
 ;
 N VL S @("VL=$$"_RKV_"^W3HZMST("_JB_","""_GL_""")")
 ;
 I RKV="HOME",$G(HOMEPRM) S HOME=HOMEPRM
 I RKV="CITY",VL="TAKEAWAY" S VL=$$TV^%W1DICT($$^%W1LNG,"TAKEAWAY","")
 I $$^%W1LNG="H",RKV="COMP",VL?.E1U.E D
 .N J F J=1:1:$L(VL) I $A(VL,J)>95,$A(VL,J)<123 D
 ..S VL=$$FUNC^%UCASE($$INVH^%L1FRM(VL))
 I VL'="" Q $$H2U^%L1FRM(VL)
 Q "&nbsp;"
 ;
RKVI(RKV)
 I $G(RKV)="" Q "&nbsp;"
 N VL ;;S @("VL=$$INV^%L1FRM($$"_RKV_"^W3HZMST("_JB_"))")
 S @("VL=$$"_RKV_"^W3HZMST("_JB_")")
 I VL'="" Q $$H2U^%L1FRM(VL)
 Q "&nbsp;"
 ;
P(I)
 I '$D(GL) S GL="^[$$^W3MAIN]TMPORD"
 I $P($G(@GL@(JB)),"~",I)'="" Q $$H2U^%L1FRM($TR($P(@GL@(JB),"~",I),"?",""))
 Q ""
 ;
GETSNIF(STAM) ;
 Q $$GETSNIF^W3SNIF
 ;
VW ;
 N PRM S PRM="VW"
 I $D(W3ORDLS) S GL=$$^W3ORD
 I '$G(W3FAXHTM) W "<div align=""center"" >",!
 D OPTABLE
 I $D(W3ORDLS("JB")),'$G(W3FAXHTM) D MOUSEOVER^W3ORDLS
 W " >",!
 ;
 I $$^%W1LNG="H",'$G(W3FAXHTM) D  ;-------- VIEW HEBREW
 .W "<tr>",!
 .D CODE
 .D TEL
 .D PELE
 .N WIDTH S WIDTH="22%" D NAME
 .W "</tr>",!
 .W "</table>",!
 .
 .D OPTABLE
 .I $D(W3ORDLS("JB")),'$G(W3FAXHTM) D MOUSEOVER^W3ORDLS
 .W ">" K WIDTH
 .
 .W "<tr>"
 .I $D(W3ORDLS("JB")) K SPAN S:$$MKR^W3HZMST(JB,GL) SPAN=1 D COMPANY
 .D ADDRESS
 .
 .I $D(W3ORDLS("JB")) D  ; -- NEW ORDER ?
 ..I $$SHOW=2 G TOTIME
 ..W "</tr>",!
 ..
 ..W "</tr>" 
 ..;;W "<td>&nbsp;&nbsp;"_$$^%W1DICT("COMMENT")_" "_$$NBSP^%L1FRM(2)_": </td>"
 ..S WIDTH="25%" D DATCB
 ..W "<td colspan=""5"">"
 ..N CMHD S CMHD=$$CMHD^W3HZMST(JB,GL)
 ..I $L(CMHD) D
 ...W "<span style=""color:darkblue;font-size:"_$$^W3FSZ(11)_"""><b>"
 ... W $$H2U^%L1FRM(CMHD)
 ...W "</b></span>&nbsp;"
 ..
 ..I $$CODTS^W3HZMST(JB,GL)=3,$L($$CREDCARD^W3HZMST(JB,GL))<6 D
 ...I $$MKR^W3HZMST(JB,GL)=3 D  Q  ; REST
 ....W "<span style=""color:red;font-size:"_$$^W3FSZ(11)_""">"
 .... W $$^%W1DICT("PAID")
 ....W "</span>",!
 ...W "<span style=""color:red;font-size:"_$$^W3FSZ(11)_""">"_$$^%W1DICT("ASKUSER4CC")_"</span>",!
 ..
 ..I $$CODTS^W3HZMST(JB,GL)=9 D
 ...W "<span style=""color:red;font-size:"_$$^W3FSZ(11)_""">"
 ... W $$^%W1DICT("PICUL")
 ...W "</span>",!
 ..
 ..W "</td>"
TOTIME ..W "</tr>",!
 ..
 ..W "<tr>"
 ..
 ..D MKR
 ..
 ..W "<td style=""color:green;width:20%"">"_$$NAMEMSD(JB)_"</td>"
 ..
 ..I '$$NOFUTDAT^W3PRM D
 ...N W3ORDHD
 ...N SPANSTYLE S SPANSTYLE="font-size:"_$$^W3FSZ(14)
 ...S WIDTH="15%",SIZE="14pt" D DAT
 ...N SPANSTYLE S SPANSTYLE="font-size:"_$$^W3FSZ(14)
 ...S WIDTH="15%",SIZE="14pt" D SHAA
 ...D SOADIM
 .
 .; --------------------------------------------------
 .I '$D(W3ORDLS("JB")) D  ; VIEW ORDER ( W3ORDVW ) 
 ..I '$$TAW D
 ...S WIDTH="7%" D ENTRANCE
 ...S WIDTH="6%" D FLOOR
 ..
 ..S WIDTH="14%",SIZE="14pt" D DATCB
 ..
 ..I '$$NOFUTDAT^W3PRM D
 ...S WIDTH="10%",SIZE="14pt" D DAT S SIZE="14pt",WIDTH="5%" D SHAA
 ..
 ..D MKR
 ..W "</tr>",!
 ..W "</table>",!!
 ..D OPTABLE
 ..W ">",!
 ..W "<tr>",!
 ..S SPAN=3 D COMMENT
 ..S WIDTH="41%"
 ..D COMPANY
 .W "</tr>",!
 . ;; ------------- ZMAN HASPAKA -----------------
 .I '$D(^|$$^W3MAIN|W3ORD(JB)) D
 ..W "<tr style=""color:red;font-weight:bold"">"
 .. N TMS S TMS="&nbsp;"
 .. N IR S IR=$$CITY^W3HZMST(JB)
 .. N TMSPK S TMSPK=$$TMARV^W3SP(IR)
 .. I TMSPK S TMS=$$^%W1DICT("ARRIVETIME",TMSPK)
 .. W "<td colspan=""8"" align=""center"">"_TMS_"</td>"
 ..W "</tr>",! 
 ;
 ;
 I $G(W3FAXHTM) D  G ET ;-------------------- FAX -------------
 .N SPANSTYLE
 .I $$GET^%W1PRM("TAW") D PUT^W3HZMST(JB,"CITY","TAKEAWAY",GL)
 .
 .W "<tr>"
 .S WIDTH="50%" D CODE
 .S WIDTH="50%" D NAME
 .D TRE
 .
 .W "<tr>"
 .D TEL
 .D PELE
 .D TRE
 .
 .W "<tr>"
 .D STREET
 .I '$$TAW D HOME
 .I $$TAW W "<td>&nbsp;</td>"
 .D TRE
 .
 .W "<tr>"
 .I '$$TAW D FLAT,ENTRANCE,FLOOR
 .I $$TAW W "<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>"
 .D TRE
 .
 .W "<tr>"
 .D CITY
 .D COMPANY
 .D TRE
 .
 .W "<tr>"
 .S SPAN=2 D COMMENT
 .D TRE
 .
 .N SPANSTYLE S SPANSTYLE="font-size:20pt"
 .S SIZE="14pt"
 .S ALIGN=$S($$^%W1LNG="H":"right",1:"left")
 .
 .I '$$NOFUTDAT^W3PRM D
 ..W "<tr>"
 ..S SIZE="18pt"
 ..D DAT
 ..S SPANSTYLE="font-size:18pt"
 ..S ALIGN=$S($$^%W1LNG="H":"right",1:"left")
 ..S WIDTH="12%",SIZE="18pt" D SHAA
 ..D TRE
 .
 .W "<tr><td style=""font-size:9pt"">&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("RECEIVED")_"&nbsp; : "_$ZD($H,"24:60  DD.MM.YY")_"</td>"
 .I '$$NOFUTDAT^W3PRM D
 ..D PUT^W3HZMST(JB,"DATCB",$ZD($J,"DD.MM.YY  24:60"))
 .D MKR
 .D TRE
 ;
 ;
 I $$^%W1LNG'="H" D  ;---------------VIEW NO HEBREW ------------
 .N WIDTH,SPAN
 .W "<tr>",!
 .W "<td colspan=""4""><table width=""100%"" " D RWSTYLE W " >",!
 .S WIDTH="22%" D CODE
 .S WIDTH="25%" D TEL
 .S WIDTH="27%" D PELE
 .D NAME
 .W "</table></td></tr>",!
 .W "</tr>",!
 .I '$$TAW D
 ..W "<tr>",!
 ..N WIDTH S WIDTH="25%" D STREET
 ..S WIDTH="15%" D HOME
 ..S WIDTH="20%" D FLAT
 ..D EMAIL
 ..W "</tr>",!
 ..
 .W "<tr>",!
 .I '$$TAW D
 ..D ENTRANCE
 ..D FLOOR
 ..D CITY
 .I '$D(W3ORDLS) D
 ..S WIDTH="14%",SIZE="14pt" D DAT
 ..S WIDTH="10%",SIZE="14pt" D SHAA
 ..I $$TAW W "<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>",!
 .W "</tr>",!
 .
 .I $$TAW D TAWMSG^W3ORDDET
 .
 .W "<tr>",!
 .S SPAN=2 D COMMENT
 .I $D(W3ORDLS) D
 ..S WIDTH="14%",SIZE="14pt" D DAT
 ..S WIDTH="7%",SIZE="14pt" D SHAA
 .W "</tr>",!
 ;
ET W "</table>" D VOSC
 I '$G(W3FAXHTM) W "</div>",!
 Q
 ;;MOUSEOVER ;
 W " onMouseOver=""ChangeCursor(this)"" onClick=""ShowOrd('"_W3ORDLS("JB")_"','"_W3ORDLS_"')""",!
 Q
 ;
FILL(NMB) ;
 I $G(JB),'$G(CODE),$L($G(NMB))>3,'($D(@GL@(JB))#2)!$G(PRMENU) D
 .N EXIST S EXIST=0
 .I $$D^W3L(NMB) D EXIST
 .N NMB1 S NMB1=$TR(NMB,"-","") Q:NMB1=""
 .I EXIST D HOMEPRM(NMB1) Q
 .I $$D^W3L(NMB1) D EXIST D HOMEPRM(NMB1) Q
 .N GL,GLTMP S GL=$$GLA^W3L
 .I '$$D^W3L(NMB1,GL),$G(@$$^W4GL("LKHAT")@(NMB1)) D
 ..S NMB1=@$$^W4GL("LKHAT")@(NMB1)
 ..I NMB1 D PUT^%W1PRM("CODE",NMB1_"!") S NMB=NMB1
 .I '$$D^W3L(NMB1,GL),$$^%W1LNG="H" D
 ..I $E(NMB1,1,2)="02" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="03" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="04" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="08" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="09" S NMB1=$E(NMB1,3,12) Q
 .I $$D^W3L(NMB1) D EXIST D HOMEPRM(NMB1) Q
 .I '$$D^W3L(NMB1,GL) D HOMEPRM(NMB1) Q
 .I $G(HOMEPRM)?1N.N,+$$BAIT^W3L(NMB1,GL)'=+HOMEPRM D HOMEPRM(NMB1) Q
 .S $P(@$$^W3TMPORD@(JB),"~",1)=$$TELB^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",2)=$$LKH^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",3)=$$KTV^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",7)=$$CMNT^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",13)=$$KOMA^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",14)=$$DIRA^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",15)=$$BAIT^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",16)=$$CNISA^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",31)=$$IR^W3L(NMB1,GL)
 .S $P(@$$^W3TMPORD@(JB),"~",32)=$$PELE^W3L(NMB1,GL)
 Q
 ;
EXIST ;
 W "<script>",!
 W " MsgA(""PHONEOFMEMBER"")",!
 W "</script>",!
 S EXIST=1 Q
TODAY(DAT) ;
 I $$^%L1DC(DAT,3)=+$H Q 1
 Q 0
HOMEPRM(NMB1) ;
 I $G(HOMEPRM) S $P(^[$$^W3MAIN]TMPORD(JB),"~",15)=HOMEPRM Q
 Q
OPTABLE ;
 W "<table width=""100%"" border=""0"" dir="""_$$^%W1DIR_""""
 D RWSTYLE
 I $G(PRM)="IN" W " onClick=""ifrHide('Table')"""
 I $G(W3FAXHTM) W " style=""font-size:"_$$^W3FSZ_";"""
 Q
RWSTYLE ;
 W " class=""hdfld"" "
 Q
NEWORD(JB) ;
 I $D(@$$^W3ORD(JB)@(JB)) Q 0
 I '$D(^[$$^W3MAIN]TMPORD(JB)) Q 1
 I $D(^[$$^W3MAIN]TMPORD(JB))>9 Q 0
 N NEO S NEO=1
 N I F I=1:1:$L(^(JB)) I $P(^[$$^W3MAIN]TMPORD(JB),"~") S NEO=0 Q
 Q NEO
 ;
SUBMIT ;
 Q
 ;
ZW(STAM) ;
 I $G(PRM)="VW" Q $S($$^%W1LNG="H":" ",1:"")
 Q "*"
 ;
ADDRESS ;
 S:'$D(GL) GL=""
 N KTV
 S KTV=$$H2U^%L1FRM($$KTV^W3HZMST(JB,GL))
 I $$TAW S KTV=$$^%W1DICT("TAKEAWAY")
 W "<td align='"_$S($$^%W1DIR="RTL":"right",1:"left")_"'"
 I $D(WIDTH) W " width='"_WIDTH_"'"
 ;;I $$SHOW=2 W " colspan='4'"
 W " colspan='5'"
 W " style="""
 I $$SHOW'=2,$D(W3ORDHD("TDSTYLE")) W W3ORDHD("TDSTYLE")
 I $$SHOW=2 W "font-size:"_$$^W3FSZ(14)_";color:darkblue;font-weight:bold"
 W """"
 W " >&nbsp;&nbsp;"_$$^%W1DICT("ADDRESS")_" : "
 W "<span "
 W " style="""
 I $D(W3ORDHD("SPANSTYLE")) W W3ORDHD("SPANSTYLE")
 W """"
 W ">"_KTV_"</span></td>",!
 K WIDTH Q
 ;
FILLTM(TODAT) ;
 N TOTIME,SHAA S TOTIME=$$GETTIME
 I TODAT["." S TODAT=$$^%L1DC(TODAT,3)
 I '$G(MSD) S MSD=$$GET^%W1PRM("MSD")
 I $G(TODAT),$G(MSD),$$^W3VLDTM($ZD(TODAT,"DDMMYY"),$$T^%L1TIME(TOTIME))=-2 S TOTIME=$$DP1^W3VLDTM(MSD,$ZD(TODAT,"DD.MM.YY"))
 I $$P(6)=""!($$P(6)="&nbsp;"),$G(TODAT),TODAT'=+$H S TOTIME=":00"
 N TXTTOTIME S TXTTOTIME=$$^%W1DICT("TOTIME")
 S $P(@GL@(JB),"~",6)=$$T^%L1TIME(TOTIME)
 N FROMHR,FROMMIN
 S (FROMHR,FROMMIN)=0
 I TOTIME[":" S FROMHR=$TR($P(TOTIME,":")," ",""),FROMMIN=$P(TOTIME,":",2)
 I TOTIME?1N.N S FROMHR=$P($$T^%L1TIME(TOTIME),":"),FROMMIN=$P($$T^%L1TIME(TOTIME),":",2)
 D PUT^%W3DEB("W3ORDHD","TODAT=TODAT & TOTIME=TOTIME & FROMHR=FROMHR & FROMMIN=FROMMIN")
 ;
 S TDTM="<select style=""background-color:yellow"" name=""SHAAhr"" id=""SHAAhrid"" onChange=""CallTfr('"_$G(CODE)_"')"" >"
 N MESHAA,ADSHAA
 S MESHAA=$$DP1^W3VLDTM(MSD,$$^%L1DC(TODAT,1))
 S ADSHAA=$$DP2^W3VLDTM(MSD,$$^%L1DC(TODAT,1))
 S MEMIN=0
 ;
 I +TODAT=+$H,$$T^%L1TIME($H)>MESHAA S MESHAA=+$$T^%L1TIME($H)
 ;
 I $G(MSD)=1!($G(MSD)=99999) D  ; --- SF
 .I TODAT>$H,$$^%L1DC(TODAT,8)'=6 S ADSHAA=24
 .I TODAT=($H+1)!$$GET^%W1PRM("FUTDAT") S MESHAA=9
 .I TODAT=+$H,MESHAA<9 S MESHAA=9
 ;
 N I F I=MESHAA:1:ADSHAA-1 D
 .S TDTM=TDTM_"<option value="""_I_""""
 .I +I=+FROMHR S TDTM=TDTM_" selected=""selected"""
 .S TDTM=TDTM_" >"_$TR($J(I,2)," ",0)_"</option>"
 ;
 S TDTM=TDTM_"</select> : "
 ;D TIME^%W1DAT("SHAA",TOTIME,TXTTOTIME)
 N OST S OST=(FROMMIN#5)
 S FROMMIN=(FROMMIN\5+$S(OST>2:1,1:0))*5
 S TDTM=TDTM_"<select style=""background-color:yellow"" name=""SHAAmn"" id=""SHAAmnid"" onChange=""CallTfr('"_$G(CODE)_"')"" >"
 F I=MEMIN:5:55 D
 .S TDTM=TDTM_"<option value="""_I_""""
 .I +I=+FROMMIN S TDTM=TDTM_" selected=""selected"""
 .S TDTM=TDTM_" >"_$TR($J(I,2)," ",0)_"</option>"
 S TDTM=TDTM_"</select>"
 Q TDTM
 ;
TVMENU ;
 W "<table width=""100%"" border=""0"" bgcolor=""white"">",!
 W " <tr>",!
 S PRMENU=1,PRM="IN"
 S %W1DAT("W3ORDHD")=""
 S ALIGN=$S($$^%W1DIR="RTL":"left",1:"right")
 S WIDTH="30%" D DAT
 W "</tr>",!
 W "<tr>",!
 S ALIGN=$S($$^%W1DIR="RTL":"left",1:"right")
 D CITY
 W "</tr></table>",!
 Q
 ;
MKR ;
 ;;I $$^W3HZMH(JB) Q
 N MKR S MKR=$$MKR^W3HZMST(JB,GL) Q:'MKR
 W "<td style=""color:"_$$FGMAKOR^W3CSS_""" id=""makor"">"
  W "&nbsp;&nbsp;"_$$^%W1DICT("MAKOR")_" <span style=""color:brown""> "_$$^W3MKR(MKR)
  N MKBL S MKBL=$$MKBL^W3HZMST(JB)
  ;;I $$SHOWMKBL^W4PRM,MKBL,MKBL?5N D
  I MKBL,MKBL?5N D
  .W "<span style=""color:brown""> "_$$H2U^%L1FRM($$^W4NAME(MKBL))_"</span>"
 W "</td>",!
 Q
 ;
NAMEMSD(HZ) ;
 I '$G(HZ) Q ""
 N RST,RSTN
 S RSTN=$G(@$$^W3ORD(HZ)@(HZ,"MSDN"))
 I RSTN'?.P Q $$H2U^%L1FRM(RSTN)
 S RST=$G(@$$^W3ORD(HZ)@(HZ,"MSD"))
 I RST="" Q ""
 Q $$NAME^W3MSD(RST)
 ;
TAW(STAM) ;
 I $$CITY^W3HZMST(JB,$G(GL))="TAKEAWAY" Q 1
 I $$GET^%W1PRM("TAW") Q 1
 Q 0
 ;
TRE ;
 W "<tr>" D VOSC
 Q
VOSC ;
 I '$D(W3FAXHTM("SNDMAIL")) W !
 Q
SHOW(STAM) ;
 Q $$SHOW^W3ORDLS
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

