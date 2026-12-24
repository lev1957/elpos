W5ORDDT2(PRM) ; [ 18.12.18 06:30 ] [ 04.10.18 17:44 ] [ 30.09.18 11:58 ] 
 ;
 N FUTDAT,TODAT,TOTIME,PRMENU,GL,W3ORDDET
 N MSD S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W3DEB("W3ORDDET","PRM=PRM & CODE=CODE & MSD=MSD")
 Q:'$G(MSD)  Q:'$G(JB)
 ;
 S PRMENU=1
 S W3ORDDET=""
 ;---------------------------- FILL ^TMPORD ----
 S CODE=$$GETP^%W1PRM("CODE")
 ;
 N NMB S NMB="" I $$NMB^W3HZMST(JB) S NMB=$$NMB^W3HZMST(JB)
 ;
 I 'NMB S NMB=$P(CODE,"~")
 ;
 D GL ; -- TMPORD
 ;
FORM ;--------------------------------------------------------------------
 ;------------------------------ PRM="INP" -----------
 ;
 W "<div align=""center"">",!
 ;
 W "<span style=""color:brown;font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_""">"_$$^%W1DICT("FILLORDERDETAILS")_"</span>",!
 W "<br />",!
 ;
 D OPTABLE W ">",!
 D
   .W "<tr><td></td></tr>",!
   .W "<tr ",!
   .I $$POLYGON^W4PRM W "style=""display:none"" "
   .W ">"
   .S WIDTH="25%" D TD W "&nbsp;"_$$ZW_$$^%W1DICT("CITY") D TDE
   .S SPAN=3 D TD D INPCT("CITY","70%",20,$$^%W1DIR,"T") D TDE 
   .W "</tr>",!
   .
   .W "<tr>",!
   .W "<td id=""hdstreet"">" W $$ZW_$$^%W1DICT("STREET") D TDE
   .W "<td id=""tdstreet"" colspan=""3"">"
   . D INP("STREET","88%",40,$$^%W1DIR,"T")
   .D TDE
   .W "</tr>",!
   .
   .W "<tr>"
   .D TD W "&nbsp;"_$$ZW_$$^%W1DICT("HOME1") D TDE
   .D TD D INP("HOME","70%",3,"LTR") D TDE
   .D TD W $$^%W1DICT("FLAT") D TDE
   .D TD D INP("FLAT","70%",5,"LTR") D TDE
   .W "</tr>",!
   .
   .
   .W "<tr>"
   .D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE") D TDE
   .D TD D INP("ENTRANCE","70%",5,$$^%W1DIR) D TDE
   .D TD W $$ZW_$$^%W1DICT("FLOOR") D TDE
   .D TD D INP("FLOOR","70%",5,$$^%W1DIR) D TDE
   .W "</tr>",!
   .
   .W "<tr>",!
   .D TD W "&nbsp;"_$$^%W1DICT("COMMENT") D TDE
   .S SPAN=3 D TD D INP("COMMENT","88%",40,$$^%W1DIR,"T") D TDE
   .W "</tr>",!
   .
   .W "<tr>"
   . D TD
   .  W "&nbsp;"_$$^%W1DICT("TODATE")
   . D TDE
   .S %W1DAT("TD")=""
   .S %W1DAT("ALIGN")=$S($$^%W1DIR="RTL":"right",1:"left")
   .S %W1DAT("W3ORDHD")=""
   .W " <td colspan=""2""><table><tr>" D DAT W "</tr></table></td>",!
   .;;W " <td style=""color:green;font-weight:bold"">"_$$^%W1DICT("DLVPAY")_"</td>"
   .W "</tr>",!
   .
   .W "<tr>",!
   .S %W1DAT("W3ORDHD")=""
   .D TD W $$^%W1DICT("TOTIME") D TDE
   .D SHAA
   .W "</tr>",!
   .W "<tr><td></td></tr>",!
   .W "<tr style="""" >"
   . D TD W "&nbsp;"_$$^%W1DICT("DLVPAY") D TDE
   . W "<td>"
   .  W "  <input type=""text"" name=""dms"" id=""DMSH"" size=5 "
   .  W "   readonly=""readonly"" "
   .  W "   class=""botinp"" style=""color:green;font-weight:bold"" "
   .  W "   value="""_$J($$DMSH^W3HZMST(JB),2,2)_""" />",!
   . W "</td>"
   .W "</tr>",!
 ;
 W "</table>" ;
 ;
 ;
 ; --------------------- ------ BUTTONS ----------------------
 W "<br />",!
 W "<div align=""center"">",!
 W "<table width=""30%"" dir="""_$$^%W1DIR_""" border=0>",!
 W " <tr>"
 ;
 W "  <td align=""center"" >",!
  W "  <input type=""button"" value="""_$$^%W1DICT("BACK")_""" onClick=""Back2Prev()"" style=""color:red"" />"
 W "  </td>"
 W "  <td>&nbsp;</td>",!
 W "  <td align=""center"">",!
  W "  <input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" onClick=""TerminateOrd("_$G(JB)_")"" style=""color:green"" />"
 W "  </td>"
 W " </tr>",!
 W "</table>",!
 ;---------------------------- END BUTTONS ---
 W "</div>",!
 ;
 ;
 I $G(FUTDAT) D
 .W "<script>",!
 .N TOP S TOP=""
 .W "MsgIfr(self,""ifrmsg"",""FUTDAT"","""",""font-size:"_$$^W3FSZ(20)_";background-color:red;color:white"","""","""","""",'"_TOP_"')",!
 .W "</script>",!
 Q
 ;
 ;
GETDAT(STAM) ;
 N TODAT,DAT S TODAT=+$H
 N A S A=$$^W3TIME($H,$$CITY^W3HZMST(JB))
 I $D(W3TIME("ND")) S TODAT=TODAT+1
 S DAT=$$DAT^W3HZMST(JB)
 I DAT S TODAT=$$^%L1DC(DAT,3)
 Q TODAT
 ;
GETTIME(STAM) ;
 N TOTIME,SHAA,TODAT S TOTIME=$H
 S TOTIME=$P($$^W3TIME($H,$$CITY^W3HZMST(JB)),",",2)+600
 Q TOTIME
 ;
CHECKDAT(DT) ;
 I $G(FUTDAT),$$^%L1DC(DT,8)=6,$G(MSD)=1 Q 0
 Q ($$^W3VLDDT($$^%L1DC(DT,1))>0)
 ;
 ;
DAT ;
 N TXTDAT S TXTDAT="",TODAT=""
 I $$DAT^W3HZMST(JB) S TODAT=$$^%L1DC($$DAT^W3HZMST(JB),3)
 D KILL^%W1PRM("FUTDAT")
 ;
 S FUTDAT=0
 ;
 I 'TODAT D
 .S TODAT=$$GETDAT
 .N TOTIME S TOTIME=$$GETTIME
 .I $P(TOTIME,":")'?2N1":"2N!(TOTIME="00:00") S TOTIME=$P($H,",",2)
 .N P6 S P6=$$SHAA^W3HZMST(JB)
 .I 'P6 I $$^W3VLDTM($ZD(TODAT,"DDMMYY"),$$T^%L1TIME(TOTIME))=-3 D
 ..S TODAT=TODAT+1,FUTDAT=TODAT D PUT^%W1PRM("FUTDAT",FUTDAT)
 .I '$$CHECKDAT(TODAT) D
 ..N DT F DT=TODAT+1:1:TODAT+200 Q:$$CHECKDAT(DT)
 ..S TODAT=DT,FUTDAT=TODAT D PUT^%W1PRM("FUTDAT",FUTDAT)
 .
 .I $$NMB^W3HZMST(JB) D PUT^W3HZMST(JB,"DAT",$$^%L1DC(TODAT,1))
 ;
 S %W1DAT("CLND")="2;60"
 D ^%W1DAT("DAT",TODAT,TXTDAT)
 Q
 ;
 ;
SHAA ;
 W "<td id=""SHAATD"" dir=""LTR"" colspan=""2"" "
  W "align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""">"
  W $$FILLTM(TODAT),!
 W "</td>",!
 Q
 ;
TD ;
 W "<td "_$S($D(WIDTH):" width="""_WIDTH_"""",1:"")
 I $G(SPAN) W " colspan="""_SPAN_""""
 I $D(ALIGN) W " align="""_ALIGN_""""
 I $D(SIZE) W " style=""font-size:"_SIZE_""""
 I $D(DIR) W " dir="""_DIR_""""
 W " >",!
 K SPAN,WIDTH,ALIGN,SIZE,DIR
 Q
TDE W "</td>",!
 Q
 ;
DATCB W "<td width=""16%"">"_$$^%W1DICT("RECEIVED")_" : "_$$RPL^%L1FRM($$DATCB^W3HZMST(JB,$G(GL,$$^W3ORD))," ","&nbsp;")_"</td>",!
 Q
 ;
INP(RKV,WD,SIZE,DIR,PRTX) ;
 D INP^W3ORDDET(RKV,$G(WD),$G(SIZE),$G(DIR),$G(PRTX))
 Q
 ;
 ;
SPANSTYLE(RKV) ;
 D SPANSTYLE^W3ORDDET(RKV) ;
 Q
 ;
 ;
INPCT(RKV,WD,SIZE,DIR,PRRG,PRTX) ;
 D INPCT^W3ORDDET(RKV,WD,SIZE,$G(DIR),$G(PRRG),$G(PRTX)) ;
 Q
 ;
SHOWVL(VL) W "<b>"_VL_"</b>",!
 Q
 ;
RKV(RKV)
 D RKV^W3ORDDET(RKV)
 Q
 ;
P(I)
 D P^W3ORDDET(I)
 Q
 ;
GETSNIF(STAM) ;
 Q $$GETSNIF^W3SNIF
 ;
ET W "</table>",!
 I '$G(W3FAXHTM) W "</div>",!
 Q
 ;
TODAY(DAT) ;
 I $$^%L1DC(DAT,3)=+$H Q 1
 Q 0
 ;
HOMEPRM(NMB1) ;
 I $G(HOMEPRM) S $P(^[$$^W3MAIN]TMPORD(JB),"~",15)=HOMEPRM Q
 Q
 ;
OPTABLE ;
 W "<table id=""orddt2"" class=""tbround"" border=""0"" "
 W " cellpadding=""12px"" "
 W " style=""width:92%"" dir="""_$$^%W1DIR_""""
 W " onClick=""HideStreet('table')"""
 Q
 ;
PADDING ;
 S PADDING=""
 Q
RWSTYLE ;
 Q
 ;
ZW(STAM) ;
 I $G(PRM)="VW" Q " "
 Q "<span style=""color:red"">*</span>"
 ;
ADDRESS ;
 D ADDRESS^W3ORDDET
 Q
 ;
FILLTM(TODAT) ;
 Q $$FILLTM^W3ORDDET(TODAT)
 ;
GL ;
 S GL="^[$$^W3MAIN]TMPORD"
 Q
 ;
MUSTSTREET(CITYI) ;
 D MUSTSTREET^W3ORDDET(CITYI)
 Q
 ;
CLR(TXT) ;
 Q $$SPA^%L1FRM($$CLEAR^%L1FRM($$CNWEB^%L1FRM(TXT)))
 ;
SORTCITY ;
 D SORTCITY^W3ORDDET
 Q
 ;
NEWMIN(PRM) ;
 D NEWMIN^W3ORDDET(PRM)
 Q
 ;
TAKEAWAY(STAM) ;
 I '$D(NOTAKEAWAY),$$TAKEAWAY^W3PRM Q 1
 Q 0
 ;
 ;
VLD(PRM) ;
 N NAME,COMP,NMB,PELE,EMAIL,REZ
 S REZ="OK"
 S CITY=$$CNWEB^%L1FRM($P(PRM,"^",1,1))
 S STREET=$$CNWEB^%L1FRM($P(PRM,"^",2,2))
 ;
 ;;S ^AA("W5ORDDT2","PRM")=PRM
 ;;S ^AA("W5ORDDT2","CITY-VLD")=CITY
 ;;S ^AA("W5ORDDT2","STREET-VLD")=STREET
 ;
 I $$RPL^%L1FRM(CITY,"&nbsp;","")?.P,STREET[";" D
 .S CITY=$$SPA^%L1FRM($P(STREET,";",2))
 .I CITY'="" D PUT^W3HZMST(JB,"CITY",$$INVH^%L1FRM(CITY))
 .S STREET=$$SPA^%L1FRM($P(STREET,";",1))
 .D PUT^W3HZMST(JB,"STREET",$$INVH^%L1FRM(STREET))
 .;;S ^AA("W5ORDDT2","CITY-VLD1")=$$INVH^%L1FRM(CITY)
 .;;S ^AA("W5ORDDT2","STREET-VLD1")=$$INVH^%L1FRM(STREET)
 ;
 S HOME=$P(PRM,"^",3,3)
 S FLOOR=$P(PRM,"^",4,4)
 ;
 I $L(CITY)<2 Q "FLDMUST^CITY!D^CITY"
 ;
 I CITY'="TAKEAWAY" D
 .I $L(STREET)<2 S REZ="FLDMUST^STREET!D^STREET"
 .I $L(HOME)=0 S REZ="FLDMUST^HOME!D^HOME"
 .I $$MUSTFLOOR^W3PRM,FLOOR="" S REZ="FLDMUST^FLOOR!D^FLOOR"
 ;
 Q REZ
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
