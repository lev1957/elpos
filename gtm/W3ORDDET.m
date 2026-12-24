W3ORDDET(PRM,CODE) ; [ 22.12.26 15:58 ] [ 10.12.26 09:07 ] [ 23.09.26 16:56 ] 
 N (JB,%ARG,%REM,PRM,CODE,LKH)
 ;
 D INIT
 ;
 Q:'$G(MSD)  Q:'$G(JB)
 ;
 I $G(%ARG("PWRLNKID"))'="" D
 .D ^W4BGBODY
 .S ^PWRLNKPR(+$H,$P($H,",",2),+$G(CODE))=$G(PRM)
 .M ^PWRLNKPR(+$H,$P($H,",",2),+$G(CODE),"ARG")=%ARG
 .D PUT^%W1PRM("PWRLNKID",$G(%ARG("PWRLNKID")))
 .D PUT^W3HZMST(JB,"MKBL",$G(%ARG("MKBL")))
 .D PUT^W3HZMST(JB,"SOAD",$G(%ARG("SOAD")))
 .N NAME S NAME=$$SPA^%L1FRM($G(%ARG("MAZMIN"))),MAZMIN=NAME
 .N COMP S COMP=$$SPA^%L1FRM($G(%ARG("COMP")))
 .;;I $L(COMP) S NAME=COMP
 .D PUT^W3HZMST(JB,"NAME",$$INVH^%L1FRM(NAME))
 .D PUT^W3HZMST(JB,"KINDORD",$G(%ARG("KINDORD")))
 .D PUT^W3HZMST(JB,"MKR",$G(%ARG("MKR")))
 .D PUT^W3HZMST(JB,"DAT",$G(%ARG("DAT")))
 .D PUT^W3HZMST(JB,"SHAA",$G(%ARG("SHAA")))
 .D PUT^W3HZMST(JB,"ADSHAA",$G(%ARG("ADSHAA")))
 .D PUT^W3HZMST(JB,"COMMENT",$$INVH^%L1FRM($G(%ARG("COMMENT"))))
 .D PUT^W3HZMST(JB,"CMHD",$$INVH^%L1FRM($G(%ARG("CMHD"))))
 .;
 .I $G(CODE)="" S CODE=$$ARG("CODE")
 .I CODE D  ; -- 12/12/23
 ..S MAZMIN=$$INVH^%L1FRM($G(%ARG("MAZMIN")))
 ..S NAME=MAZMIN
 ..S PELE=$$GETPWR(CODE,"PELE") D PUT^W3HZMST(JB,"PELE",PELE)
 ..S CITY=$$GETPWR(CODE,"CITY","H") D PUT^W3HZMST(JB,"CITY",CITY)
 ..S STREET=$$GETPWR(CODE,"STREET","H") D PUT^W3HZMST(JB,"STREET",STREET)
 ..S HOME=$$GETPWR(CODE,"HOME") D PUT^W3HZMST(JB,"HOME",HOME)
 ..S FLAT=$$GETPWR(CODE,"FLAT") D PUT^W3HZMST(JB,"FLAT",FLAT)
 ..S FLOOR=$$GETPWR(CODE,"FLOOR","H") D PUT^W3HZMST(JB,"FLOOR",FLOOR)
 ..S ENTRANCE=$$GETPWR(CODE,"ENTRANCE","H") D PUT^W3HZMST(JB,"ENTRANCE",ENTRANCE)
 ..S FAX=$$GETPWR(CODE,"FAX") D PUT^W3HZMST(JB,"FAX",FAX)
 ..S EMAIL=$$GETPWR(CODE,"EMAIL") D PUT^W3HZMST(JB,"EMAIL",EMAIL)
 ..S MIKUD=$$GETPWR(CODE,"MIKUD") D PUT^W3HZMST(JB,"MIKUD",MIKUD)
 ..S TZ=$$GETPWR(CODE,"TZ") D PUT^W3HZMST(JB,"TZ",TZ)
 .
 .D SETLKH ; -- PARAMETRIM MIBAHUZ
 ;
 I $$NOMOD(JB),$G(PRM)="IN" S PRM="VW"
 ;;W "PRM="_PRM,!
 ;
 ;---------------------------- FILL ^TMPORD ----
 ;
 I $$ONLINE,'$D(^[$$^W3MAIN]TMPORD(JB)),$D(@$$^W3ORD(JB)@(JB)) D
 .M ^[$$^W3MAIN]TMPORD(JB)=@$$^W3ORD(JB)@(JB)
 ;
 D CODENMB
 ;
 D GL ; -- TMPORD
 ;
 N HOMEPRM S HOMEPRM=""
 I CODE["~" S HOMEPRM=$P(CODE,"~",2),CODE=$P(CODE,"~")
 ;
 I $$ONLINE,CODE["!",'$$NOMOD(JB) D  ; ---- NEW CUST
 .S NMB=$$SPA^%L1FRM($P(CODE,"!")),CODE=""
 .S ^[$$^W3MAIN]TMPORD(JB,"NOCODE")=""
 .I NMB["~" S NMB=$P(NMB,"~")
 .D FILL(NMB) ; ---------------- FROM ^LKHA
 .I '$$NMB^W3HZMST(JB) D
 ..S $P(^[$$^W3MAIN]TMPORD(JB),"~",1)=$TR(NMB,"-","")
 ;
 I $$ONLINE,$G(CODE)="",$$LKH^W3L(NMB)="" S CODE=$G(NMB)
 ;
 D KILL^%W3DEB("W3ORDDET")
 D PUT^%W3DEB("W3ORDDET","ARG=[%ARG & CODE=CODE & JB=JB &MSD=MSD &NMB=NMB")
 ;
 D PUT^%W1PRM("NMB",NMB)
 ;
 I $L($G(CODE))>3,$$D^W3L(CODE),$$NMB^W3HZMST(JB)?.P,'$$NOMOD(JB) D  G FORM
 .D FILLHD(CODE)
 ;
 I $$ONLINE,$$MUSTREGISTRY^W3PRM,$G(CODE),$$D^W3L(CODE) D
 .D SETLK2ORD(CODE) ; ---- ^W3L --> ^TMPORD IF MUSTREGISTRY
 ;
 ;
FORM ;
 ;------------------------------ PRM="INP" -----------
 ;
 W "<div align=""center"" >",!
 ;
 I $$ONLINE!$$CCWEBR^W4PRM D  ; --- CUSTOMER CODE
 .W "<span style=""color:"_$$FGODHD1^W3CSS_";font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_""">"
 . W $$^%W1DICT("FILLORDERDETAILS")
 .W "</span>",!
 .W "<br />",!
 ;
 D PADDING
 I $$DLVCSR!$$TELEPHONE!$$CCWEBR^W4PRM D KOTDLV ; --- CUSTOMER CODE
 ;
 I $$^W4TABLET=2 G TBLPHONE
 ;
 D OPTABLE W ">",!
 D
  .I $$DLVCSR!'$$^W4ELPOS,$$^W4TABLET'=1,'$$KBVRT!'$$1024^W4WDSCR D
  ..W "<tr><td colspan=""4"">&nbsp;</td></tr>",!
  . 
  .W "<tr>"
  . S WIDTH="12%"
  . D TDNAME
  . D TDCOMP
  .W "</tr>",!
  .
  .W "<tr>"
  .  D TDTEL
  .I '$$SHORTDET^W4PRM D
  .  .N WFAX S WFAX=$$^%W1DICT("FAX")
  .  .D TD W "&nbsp;"_WFAX D TDE
  .  .W "<td><table cellspacing=""0"" cellpadding=""0""><tr>"
  .  .W "<td style=""padding-right:0px"">"
  .  .D INP("FAX",120,14,"LTR")
  .  .D TDE
  . D TDPELE
  . I '$$SHORTDET^W4PRM W "</tr></table></td>"
  .W "</tr>",!
  .
  .I $$GETP^%W1PRM("TAW") G CMNT
  .
  .W "<tr>",!
  . D TDCITY
  . D TDSTREET
  .W "</tr>",!
  .
  .
  .W "<tr>"
  . D TDHOME
  . D TDFLAT
  .W "</tr>",!
  .
  .
  .W "<tr>"
  . D TDENTRANCE
  . D TD W $$ZW_$$^%W1DICT("FLOOR") D TDE
  . W "<td><table cellspacing=""0"" cellpadding=""0""><tr>"
  . W "<td style=""padding-right:0"">" D INP("FLOOR",50,6,$$^%W1DIR) D TDE
  . D TDMIKUD
  . W "</tr></table></td>"
  .W "</tr>",!
  .
CMNT .W "<tr>",!
  .   D TDCMNT
  . W "</tr>",!
  .
  .W "<tr>",!
  .   D TDCMNTIN
  . W "</tr>",!
  .
  .I $$ELPOS,$$MSLSD^W4PRM D
  ..W "<tr>"
  .. D TDGUEST
  .. D TDTZ
  ..W "</tr>",!
  .
  .
  .I $$NOFUTDAT^W3PRM,'$$NOMOD(JB) D
  ..D DAT ; --- LO MAZIG
  ..N A S A=$$FILLTM(TODAT)
  .
  .I '$$NOFUTDAT^W3PRM D
  ..W "<tr>"
  .. D TDDAT
  .. I '$$ADSHAA^W4PRM D TDSHAA
  ..
  .. I $$ADSHAA^W4PRM D
  ... S %W1DAT("W3ORDHD")=""
  ... D TD W $$^%W1DICT("TOTIME") D TDE
  ... W "<td><table cellspacing=""0"" cellpadding=""0""><tr>"
  ... D SHAA("SHAATD","SHAA")
  ... D TD W $$^%W1DICT("ADSHAA") D TDE
  ... D TD D ADSHAA D TDE
  ... W "</tr></table></td>"
  ..W "</tr>",!
  .
  .
  .W "<tr>"
  . D TDHRA
  .W "</tr>",!
  .
  .I $$DLVCSR D
  ..
  ..I '$$KBVRT W "<tr><td colspan=""4""><hr></td></tr>",!
  ..
  ..W "<tr>"
  .. D TDHZMLAK
  .. D TDISHURIM
  ..W "</tr>",!
  ..
  ..W "<tr>",!
  .. D TDEMAIL
  .. I $$MKRDLV^W4PRM D TDRSRCH
  ..W "</tr>",!
  ..
  ..I $G(CODE),'$$KBVRT D
  ...D CRNEWMAIL^W4EMAIL(CODE_";EMAIL",3,1)
  ..
  ..;;I '$$^W4TABLET,'$$KBVRT,'$$1024^W4WDSCR W "<tr><td>&nbsp;</td></tr>",!
  ; 
  ;;I '$$ELPOS,'$$KBVRT,'$$1024^W4WDSCR W "<tr><td>&nbsp;</td></tr>",!
 ;;W "<tr><td>"_$S($$1024^W4WDSCR:"",1:"&nbsp;")_"</td></tr>",!
 W "</table>" ;
 ;
 ;
 D ORDTOT ; --- TOTORD, DISCOUNT, DMSH
 ;
 D DIVBUT
 ;
 W "</div>",!
 ;
 I $$KBVRT D ^W4KBABC
 Q
 ;
 ;
ORDTOT ;
 N ORDTOT S ORDTOT=$$^W4GETSUM(JB)
 N TOT S TOT=$P(ORDTOT,";")
 N HNH S HNH=$P(ORDTOT,";",2)
 N DMSH S DMSH=$P(ORDTOT,";",3)
 N TSHL S TSHL=$P(ORDTOT,";",5)
 I '$$KBVRT D
 .W "<table cellpadding=""0"" cellspacing=""0"" dir="""_$$^%W1DIR_""" ><tr>"
 . I $G(CODE),$G(@$$^W4GL("P1LKDM")@(CODE)) D
 .. W "<tr><td style=""font-weight:bold;color:red;text-align:center"" >"
 .. W $$^%W1DICT("CUSTOMDLVFREE")_" ! "
 .. W "</td><tr>",!
 . W "<td id=""mhmincnc"" name=""mhmincnc""></td>"
 .W "</tr></table>",!
 ;
 D OPTABLE W " >"
 ;
 W "<tr>",!
 W "<td>"_$$^%W1DICT("TOTORD")_"&nbsp;" ;_"<br />"
 W "<input type=""text"" name=""totord"" id=""idtotord"" "
  W $$ONKEYPRESS(0)
  W " onFocus=""ifrHide('MUST','ifr')"" "
  W " value="""_$J(TOT,2,2)_""" "
 W "size=6 class=""botinp"" /></td>",!
 ;
 I '$$DLVWEB^W4DLVCSR D
 .N AHUZ S AHUZ=+$$AHUZ^W4MENUBT I AHUZ S AHUZ=AHUZ_"%"
 .I 'AHUZ S AHUZ=""
 .N HNA S HNA=TOT*AHUZ*.01
 .I AHUZ,HNH-HNA>1!(HNH-HNA<-1) S AHUZ=""
 .W "<td>"_$$^%W1DICT("DISC",AHUZ)_"&nbsp;"
 .W "<input type=""text"" name=""discont"" id=""HNH"" size=7 "
 . W " value="""_$J(HNH,2,2)_""" "
 . W " class=""botinp"" style=""color:red""/>",!
 .W "</td>",!
 ;
 ;
 I $$DLVWEB^W4DLVCSR(JB) D
 .W "<td width=""15%"">"_$$^%W1DICT("DISCOUNT")_"&nbsp;"
 .W "<input type=""text"" name=""discontperc"" id=""AHUZ"" size=1"
 . W " maxlength=""2"" class=""botinp"" value="""_$$AHUZ^W3MENUBT_""" "
 . W " style=""color:darkred"" onKeyUp=""DiscPerc(this)"" "
 . W " onMouseDown=""ShowPsw('H')"" readonly=""readonly"" "
 .W "/>",!
 .
 .W "</td><td width=""10%"">"
 .
 .W " <input type=""text"" name=""discont"" id=""iddiscont"" size=6 "
 . W " class=""botinp"" style=""color:red"" "
 .W " />",!
 .W "</td>",!
 ;
 W "<td>"_$$^%W1DICT("DLVPAY")_"&nbsp;" ;_"<br />"
 W " <input type=""text"" name=""dms"" id=""DMSH"" size=5 class=""botinp"" "
   D
   .I '$$ORDINPROGRESS,$G(CODE),DMSH'["!",$$CITY^W3HZMST(JB)?.P!($$STREET^W3HZMST(JB)?.P) D
   ..I $D(@$$^W4GL("W4DMSPEC")@(CODE)) S DMSH=^(CODE) Q
   ..N CITY,STREET,HOME
   ..S CITY=$$CITY^W4L(CODE)
   ..S STREET=$$KTV^W4L(CODE)
   ..S HOME=$$BAIT^W4L(CODE)
   ..I CITY="" S CITY=$G(@$$^W4GL("P1IR")@(1))
   ..S DMSH=$$DMSHCITY^W3HZMST(JB,CODE_"^"_CITY_"^"_STREET_"^"_HOME)
   .
   .W " value="""_$J(DMSH,2,2)_$S(DMSH["!":"!",1:"")_""" "
  W "/>",!
 W "</td>",!
 ;
 W "<td>"_$$^%W1DICT("TOPAYMENT")_"&nbsp;" ;_"<br />"
  W " <input type=""text"" name=""sum"" id=""idsum"" size=6 "
  W " value="""_$J(TSHL,2,2)_""" class=""botinp"" />",!
 W "</td>",!
 ;
 I $G(CODE),$$^W4DLVCSR,$$ISCR^W4L(CODE) D
 .W "<td>"_$$^%W1DICT("ITRA")_"&nbsp;" ;_"<br />"
 .  W " <input type=""text"" name=""itra"" id=""iditra"" size=6 class=""botinp"" ",!
 .  W " readonly=""readonly"" "
 .  W " value="""_$J($$ITRA^W4L(CODE),2,2)_""" "
 . W "/>",!
 .W "</td>",!
 ;
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
FILLHD(CODE) ;
 S $P(@GL@(JB),"~",1)=$S($$ONLINE:$$TELB^W3L(CODE),1:NMB)
 I '$$PWRLNK S $P(@GL@(JB),"~",2)=$$LKH^W3L(CODE)
 I $$NAME2COMP(CODE),'$$ORDINPROGRESS,'$$PWRLNK S $P(@GL@(JB),"~",2)=""
 N KTV S KTV=$$KTV^W3L(CODE)
 I KTV?1N.N S KTV=""
 S $P(@GL@(JB),"~",3)=KTV
 I $P($G(@GL@(JB)),"~",7)?.P S $P(@GL@(JB),"~",7)=$TR($$CMNT^W3L(CODE),"~\","-/")
 S $P(@GL@(JB),"~",13)=$$KOMA^W3L(CODE)
 S $P(@GL@(JB),"~",15)=$$BAIT^W3L(CODE)
 I '$$PWRLNK D
 .S $P(@GL@(JB),"~",14)=$$DIRA^W3L(CODE)
 .S $P(@GL@(JB),"~",16)=$$CNISA^W3L(CODE)
 S $P(@GL@(JB),"~",27)=$TR(CODE,"-$","")
 N IR S IR=$$IR^W3L(CODE)
 I IR["TAKEAWAY" S IR=""
 S $P(@GL@(JB),"~",31)=IR
 S $P(@GL@(JB),"~",32)=$$PELE^W3L(CODE)
 N COMP S COMP=$$COMP(CODE)
 S $P(@GL@(JB),"~",47)=COMP
 D PUT^%W1PRM("NMB",CODE)
 Q
 ;
TDNAME ;
 W "<td width="""_WIDTH_""" >"
 K WIDTH W "&nbsp;"_$$ZW_$$^%W1DICT("MAZMINNAME") D TDE
 D TD D INP("NAME","300px",55,$$^%W1DIR,"T") D TDE
 Q
 ;
TDCOMP ;
 D TD W $S($$MUSTCOMP^W3PRM:$$ZW,1:" ")_$$^%W1DICT("COMPANYNAME") D TDE
 D TD D INP("COMP","100%",45,$$^%W1DIR,"T") D TDE
 Q
 ;
TDTEL ;
 D TD W "&nbsp;"_$$ZW_$$^%W1DICT("TEL") D TDE
 D
 .;;I $L($$TELB^W3HZMST(JB))<7 S TEL="NMB" ; -- 16/12/24
 .;;E  S TEL="TELB"; -- 16/12/24
 .S TEL="TELB"
 .D TD D INP(TEL,"120px",14,"LTR") D TDE
 Q
 ;
TDPELE ;
 S WIDTH=$S($$^%W1LNG="H":"12%",1:"16%")
 D TD W $$^%W1DICT("MOBIL") D TDE
 D TD D INP("PELE","120px",14,"LTR") D TDE
 Q
 ;
TDCITY ; 
 I $$POLYGON^W4PRM Q
 D TD W "&nbsp;"_$$ZW_$$^%W1DICT("CITY") D TDE
 D TD D INPCT("CITY","180px",20,$$^%W1DIR,"T") D TDE
 Q
 ;
TDSTREET ;
 W "<td id=""hdstreet"" >"
  I '$$POLYGON^W4PRM W $$ZW_$$^%W1DICT("STREET")
  I $$POLYGON^W4PRM W $$ZW_$$^%W1DICT("ADDRESS")
 D TDE
 W "<td id=""tdstreet"">" D INP("STREET","70%",40,$$^%W1DIR,"T")
  I $$POLYGON^W4PRM W $$CHKTAW($$TAW)
 D TDE
 Q
 ;
TDHOME ;
 D TD W "&nbsp;"_$S($$NOMUSTHOME^W3PRM:"",1:$$ZW)_$$^%W1DICT("HOME") D TDE
 D TD D INP("HOME","50px",5,"LTR") D TDE
 Q
 ;
TDFLAT ;
 D TD W $$^%W1DICT("FLAT") D TDE
 D TD D INP("FLAT","50px",5,"LTR") D TDE
 Q
 ;
 ;
TDENTRANCE ;
 D TD W "&nbsp;"_$$^%W1DICT("ENTRANCE") D TDE
 D TD D INP("ENTRANCE","50px",5,$$^%W1DIR) D TDE
 Q
 ;
TDFLOOR ;
 D TD W $$ZW_$$^%W1DICT("FLOOR") D TDE
 D TD D INP("FLOOR","50px",5,$$^%W1DIR) D TDE
 Q
 ;
TDMIKUD ;
 I $$SHORTDET^W4PRM D TDSP,TDSP Q
 D TD W $$NBSP^%L1FRM(5)_$$^%W1DICT("ZIP") D TDE
 D TD D INP("MIKUD","90px",9,$$^%W1DIR) D TDE
 Q
 ;
TDGUEST ;
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 D TD W "&nbsp;"_$$^%W1DICT("GUESTSQN") D TDE
 D TD
 I $$NOMOD(JB) D  D TDE Q 
 .I HZM,$$CLOSE^W4HZMST(HZM) D SHOWVL($$SOAD^W4HZMST(HZM)) Q 
 .D SHOWVL($$SOAD^W3HZMST(HZM))
 ;
 W "<select id=""SOAD"" ",!
  W " tabindex="""_$$TABIND("SOAD")_""""
 W ">",!
 D
 . N MAX S MAX=$$MAXMSLSD^W4PRM S:MAX<1 MAX=10
 . N K F K=1:1:MAX D
 .. W "<option value="""_K_""" "
 .. I K=$$SOAD^W3HZMST(JB) W "selected=""selected"" "
 .. W ">"_K_"</option>",!
 W "</select>",!
 D TDE
 Q 
 ;
TDTZ ;
 D TD W "&nbsp;"_$$^%W1DICT("BUSINESSID") D TDE
 D TD
 D
 .I $G(CODE),$$NOMOD(JB) D SHOWVL($$TZ^W4L(CODE)) Q 
 .
 .W "<input type=""text"" id=""TZ"" maxlength=""9"" size=""9"" "
 .I $G(CODE) W " value="""_$G(%ARG("TZ"),$$TZ^W4L(CODE))_""" "
 .W " tabindex="""_$$TABIND("TZ")_""""
 .W $$ONKEYPRESS
 .W "/>"
 D TDE
 Q
 ;
TDCMNT ;
 D TD W "&nbsp;"_$$^%W1DICT("COMMENT2ADR") D TDE
 S SPAN=3 D TD D INP("COMMENT","89%",120,$$^%W1DIR,"T") D TDE
 Q
 ;
TDCMNTIN ;
 D TD W "&nbsp;"_$$^%W1DICT("COMMENTIN") D TDE
 ;;D INP("CMNTIN","77%",100,$$^%W1DIR,"T") D TDE
 W "<td colspan=""3"" style=""color:red;font-weight:bold"" >"
  I $G(CODE) W $$H2U^%L1FRM($$CMNTIN^W4L(CODE))
 D TDE
 Q
 ;
TDHRA ;
 D TD W "&nbsp;"_$$^%W1DICT("COMMENT2ORD") D TDE
 S SPAN=3 D TD D INP("CMHD","89%",120,$$^%W1DIR,"T") D TDE
 Q
 ;
TDDAT ;
 D TD W "&nbsp;"_$$^%W1DICT("TODATE") D TDE
 S %W1DAT("TD")=""
 S %W1DAT("ALIGN")=$S($$^%W1DIR="RTL":"right",1:"left")
 S %W1DAT("W3ORDHD")=""
 W "<td><table><tr>" D DAT W "</tr></table></td>",!
 Q
 ;
TDSHAA ;
 S %W1DAT("W3ORDHD")=""
 D TD W $$^%W1DICT("TOTIME") D TDE
 D SHAA("SHAATD","SHAA")
 Q
 ;
SHAA(ID,LBL) ;
 W "<td id="""_ID_""" "_$$STYLE^%W1DIR("LTR")
 W " align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""">"
  D
  .I '$$NOMOD(JB) W $$FILLTM(TODAT),! Q
  .N VL X "S VL=$$"_LBL_"^W3HZMST(JB)"
  .I $$NOMOD(JB) D SHOWVL(VL)
 W "</td>",!
 Q
 ;
ADSHAA ;
 N ADSHAAHZ S ADSHAAHZ=$$ADSHAA^W3HZMST(JB)
 I $$NOMOD(JB) D SHOWVL(ADSHAAHZ) Q
 ;
 I $$^%W1HB D
 .D ADSHAAMN
 .W " : "
 .D ADSHAAHR
 ;
 I '$$^%W1HB D
 .D ADSHAAHR
 .W " : "
 .D ADSHAAMN
 Q
 ;
ADSHAAHR ;
 W "<select style=""background-color:yellow"" "
 W " name=""ADSHAAhr"" id=""ADSHAAhrid"" "
 W " tabindex="""_$$TABIND("ADSHAAhrid")_""""
 W $$ONKEYPRESS
 W " >"
 N I F I=0:1:23 D
 .W "<option value="""_I_""" "
 . I I=+ADSHAAHZ W " selected=""selected"" "
 .W ">"
 . W $TR($J(I,2)," ",0)
 .W "</option>",!
 W "</select>",!
 Q
 ;
ADSHAAMN ;
 W "<select style=""background-color:yellow"" "
 W " tabindex="""_$$TABIND("ADSHAAmnid")_""""
 W " name=""ADSHAAmn"" id=""ADSHAAmnid"" "
 W $$ONKEYPRESS
 W " >"
 ;
 F I=0:5:55 D
 .W "<option value="""_I_""""
 .I +I=+$P(ADSHAAHZ,":",2) W " selected=""selected"" "
 .W " >"_$TR($J(I,2)," ",0)_"</option>",!
 W "</select>",!
 Q
 ;
TDHZMLAK ;
 D TD W $$ZWEZD("HZMLAK")_$$^%W1DICT("HZMLK") D TDE
 I $$NOMOD(JB) D SHOWVL($$HZMLAK^W3HZMST(JB)) Q
 ;
  W "<td colspan=""2"" >"
  D
  . W "<input type=""text"" "
  .  W "size=""12"" maxlength=""22"" "
  .  W " name=""HZMLAK"" id=""HZMLAK"""
  .  W " tabindex="""_$$TABIND("HZMLAK")_""""
  .  W $$ONKEYPRESS
  .  W $$INPBGCOLOR
  .  W " value="""_$$H2U^%L1FRM($$HZMLAK^W3HZMST(JB))_""""
  .  W " />"
  ;
  I $$PWRLNK^W4PRM D
  .W $$NBSP^%L1FRM($S($$1024^W4WDSCR:5,1:11))
  .W $$^%W1DICT("MKRNOM") W $$NBSP^%L1FRM(2)
  .W "<input type=""text"" "
  .W "size=""12"" maxlength=""22"" "
  .W " name=""MKRNOM"" id=""MKRNOM"""
  .W " tabindex=""13"" "
  .W $$ONKEYPRESS
  .W $$INPBGCOLOR
  .N MKRNOM S MKRNOM=$$MKRNOM^W3HZMST(JB)
  .I $G(%ARG("MKRNOM")) S MKRNOM=%ARG("MKRNOM")
  .W " value="""_$$H2U^%L1FRM(MKRNOM)_""""
  .W " />"
  D TDE
 Q
 ;
TDISHURIM ;
 I $L($G(CODE))<4 Q
 ;
 W "<td colspan=""3"" >" 
  W $$^%W1DICT("ASM")_" : &nbsp;"_$$BOLD($$^%W1DICT($S($$ASM^W4L(CODE):"YES",1:"NO")))
  W $$NBSP^%L1FRM(5)
  W $$^%W1DICT("ISCR")_" : &nbsp;"_$$BOLD($$^%W1DICT($S($$ISCR^W4L(CODE):"YES",1:"NO")))
  W $$NBSP^%L1FRM(5)
  W $$^%W1DICT("ISCH")_" : &nbsp;"_$$BOLD($$^%W1DICT($S($$ISCH^W4L(CODE):"YES",1:"NO")))
  I $$1024^W4WDSCR W "<BR>"
  I '$$1024^W4WDSCR W $$NBSP^%L1FRM(5)
  W $$^%W1DICT("HBNOW")_" : &nbsp;"_$$BOLD($$^%W1DICT($S($$HBNOW^W4L(CODE):"YES",1:"NO")))
  W $$NBSP^%L1FRM(5)
  W $$^%W1DICT("DELIVERYFREE")_" : &nbsp;"_$$BOLD($$^%W1DICT($S($D(@$$^W4GL("P1LKDM")@(CODE)):"YES",1:"NO")))
 W "</td>"
 Q
 ;
BOLD(TXT) ;
 Q "<span style=""font-weight:bold"">"_TXT_"</span>"
 ;
TDFAX ;
 D TD W "&nbsp;"_$$^%W1DICT("FAX") D TDE
 D TD D INP("FAX",120,14,"LTR") D TDE
 Q
 ;
TDEMAIL ;
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 N SPAN
 D TD W "&nbsp;"_$$^%W1DICT("EMAIL") D TDE
 ;
 I $$NOMOD(JB) D TD D  D TDE Q
 .I HZM>0,$$CLOSE^W4HZMST(HZM) D SHOWVL($$EMAIL^W4HZMST(HZM)) Q
 .D SHOWVL($$EMAIL^W3HZMST(JB)) Q
 ;
 I $G(CODE)="" D  Q
 .D TD S SPAN=3 D INP("EMAIL","77%",70,$$^%W1DIR,"T") D TDE
 ;
 I $G(CODE),'$$D^W4L(CODE)!($$EMAIL^W4L(CODE)="") D  Q
 .S SPAN=2 D TD D  D TDE
 ..D INP("EMAIL",400,50,$$^%W1DIR,"T")
 ;
 W "<td id=""selmail"" colspan=""2"">"
  W "<table>"
   W "<tr>"
    W "<td>"
     W $$SELMAIL^W4EMAIL(CODE,"EMAIL")
    W "</td>"
  ;
  I '$$^W4CLOSE(HZM),'$$NOMOD(JB) D
  .W "<td>"
  . D ADDMAILBUT^W4EMAIL(CODE)
  .W "</td>"
  .W "<td>"
  . D DELMAILBUT^W4EMAIL(CODE,"EMAIL")
  .W "</td>"
  .W "<td>"
  . D OPENMAIL^W4EMAIL
  .W "</td>"
  ;
   W "</tr>"
  W "</table>",! 
 W "</td>"
 Q
 ;
TDRSRCH ;
 I $$KBVRT Q
 N HZM S HZM=+$$GETP^%W1PRM("HZM") 
 W "<td >"
  W "<table width=""100%"" dir="""_$$^%W1DIR_""">",!
   W "<tr> "
    I $$DELIS^W4PRM D
    .W "<td width=""40%"">"
    . ;;W $$^%W1DICT("KIND")_"&nbsp;"
    . W "<select id=""KINDORD"" onChange=""ChangeFld()"">",!
    .  W "<option value=""C"" >"_$$^%W1DICT("CHOICEORDERKIND")_"</option>",!
    .  W "<option value=""0"" "_$$SELKO(0)_" >"_$$^%W1DICT("BUSINESS")_"</option>",!
    .  W "<option value=""1"" "_$$SELKO(1)_" >"_$$^%W1DICT("PRIVATE")_"</option>",!
    . W "</select>",!
    .W "</td>"
    ;
    I $G(CODE) D
    .W "<td>"
    .N LASTMKR S LASTMKR=$$LASTMKR(CODE)
    .
    . I $$MKRDLV^W4PRM=2 D
    .. W "<select id=""MKR1"" onChange=""ChangeFld()"" >",!
    ..  W "<option value=""C"" >"_$$^%W1DICT("CHOICEMKRDLV")_"</option>",!
    ..  N N S N="" F  S N=$O(@$$GLMKR@(N)) Q:N=""  D
    ..  .N A S A=$G(^(N))
    ..  .W "<option value="""_N_""" "
    ..  . N MKR1 S MKR1=$$MKR1^W3HZMST(JB)
    ..  . I 'MKR1,$G(%ARG("MKR1")) S MKR1=%ARG("MKR1")
    ..  . I 'MKR1,HZM>0 D
    ..  . .S MKR1=$G(@$$^W4ORD@(HZM,"MKRDLV"))
    ..  . .I MKR1>0 S @$$^W4ORD@(HZM,"MKRDLV1")=MKR1
    ..  . I MKR1=N W " selected=""selected"" "
    ...
    ..  .W ">"_$$H2U^%L1FRM(A)_"</option>",!
    .. W "</select>",!
    .
    .W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</td>",!
 Q
 ;
SELKO(VL) ;
 I $$KINDORD^W3HZMST(JB)=VL Q " selected=""selected"" "
 I $G(CODE),$$PRIVATE^W4L(CODE)=VL,'$$PWRLNK Q " selected=""selected"" "
 Q ""
 ;
TDZIP ;
 D TD W "&nbsp;"_$$^%W1DICT("ZIP") D TDE
 D TD D INP("MIKUD",60,6,"LTR") D TDE
 Q
 ;
 ;
DIVBUT ;
 W "<div align=""center"">",!
 ;
 I $$DLVCSR D DLVBUT
 ;
 I '$$DLVCSR D
 .W "<table width=""30%"" dir="""_$$^%W1DIR_""" border=0>",!
 .W " <tr>"
 .W "  <td align=""center"">",!
 .;
 .I $$ONLINE^W4DLVCSR D
 ..D ^W4BUTTON("rbtsubm",$$^%W1DICT("SUBMIT"),"TerminateOrd("_$G(JB)_")",$$BTNPRM(70,"green"))
 .
 .I $$DLVWEB^W4DLVCSR!$$CCWEBR^W4PRM D
 ..D ^W4BUTTON("rbtsubm",$$^%W1DICT("SUBMIT"),"ToOrder()",$$BTNPRM(100,"green"))
 .W "  </td>"
 .
 .
 .I $$DLVWEB^W4DLVCSR!$$CCWEBR^W4PRM,'$$ORDINPROGRESS D
 ..I '$G(CODE),$$^W4MSD($G(LKH)) D
 ... W "<td>"
 ... D ^W4BUTTON("rbtmyord",$$^%W1DICT("SHOWORDERS"),"OrdersList()",$$BTNPRM(100,"brown"))
 ...W "</td>"
 ..
 ..N MKBL S MKBL=$$GETP^%W1PRM("MLZR")
 ..D SETMKBL
 ..
 ..I $G(CODE) D
 ...W "<td>"
 ... D ^W4BUTTON("lastorders",$$^%W1DICT("CUSTLASTORDERS"),"CustLastOrders('"_CODE_"')",$$BTNPRM(100,"BLACK","lightblue"))
 ...W "</td>",!
 ..
 ..W "<td>"
 .. D ^W4BUTTON("rbtcustcard",$$^%W1DICT("FULLCUSTCARD"),"CustCard()",$$BTNPRM(100,"blue"))
 ..W "</td>"
 ..
 ..I $G(CODE)&$$POLYGON^W4PRM,'$$^W4TABLET D
 ...W "<td>"
 ... D ^W4BUTTON("rbtshowmap",$$^%W1DICT("SHOWMAPLOCATION"),"ShowMapLocation()",$$BTNPRM(100,"brown"))
 ...W "</td>"
 ..
 ..I '$$NOMOD(JB) D
 ...W "<td>" 
 ... D ^W4BUTTON("rbtclr",$$^%W1DICT("CLEAR"),"ClearOrder()",$$BTNPRM(100,"black"))
 ...W "</td>"
 .
 .N FS S FS=12
 .W "  <td align=""center"" >",!
 . D ^W4BUTTON("rbtback",$$^%W1DICT("BACK"),"Back2Menu()",$$BTNPRM(100,"red"))
 .W "  </td>"
 .;
 .I $$MUSTREGISTRY^W3PRM D
 ..W "  <td align=""center"" >",!
 .. D ^W4BUTTON("rbtupdate",$$^%W1DICT("UPDATEPROFILE"),"UpdateProfile()","color:blue;font-size:"_$$^W3FSZ(FS))
 ..W "  </td>"
 .;
 .W " </tr>",!
 .
 .I $G(CODE) D
 ..N MKRPZM S MKRPZM=$$MAGIAPIZUIM^W4HZORHD Q:'MKRPZM
 ..W "<tr><td colspan=15>"
 .. D ^W4BUTTON("rbtoizuim",$$^%W1DICT("MAGIAPIZUIM"),"ShowPizuim('"_MKRPZM_"')","color:red;font-size:"_$$^W3FSZ(18)_";width:100%")
 ..W "</td></tr>",!
 .W "</table>",!
 ;---------------------------- END BUTTONS ---
 W "</div>",!
 Q
 ;
 ;
INIT ;
 ;;M ^AA("W3ORDDET","ARG")=%ARG ; ***
 ;;S ^AA("W3ORDDET","MMCC")=$$MMCC^W4PRM
 ;;S ^AA("W3ORDDET","TELEPHONE")=$$TELEPHONE^W4PRM
 ;;S ^AA("W3ORDDET","JB")=JB
 ;
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 I $G(%ARG("DLVCSR")) D PUT^%W1PRM("DLVCSR",%ARG("DLVCSR"))
 ;
 I $$TELEPHONE^W4PRM D
 .D PUT^%W1PRM("DLVCSR",2)
 .D SETMKBL
 .I $G(%ARG("MSDR0")) D PUT^%W1PRM("MSDR0",%ARG("MSDR0")),PUT^%W1PRM("MSD0",%ARG("MSDR0"))
 ;
 I $G(%ARG("MMCC")) D
 .D PUT^%W1PRM("MMCC",%ARG("MMCC"))
 .I $G(%ARG("MSD")) D PUT^%W1PRM("MSDR",%ARG("MSD"))
 ;
 S MSD=$$GETP^%W1PRM("MSD"),CODE=$G(CODE)
 I '$G(MSD),'$$TELEPHONE^W4PRM S MSD=1
 ;
 I $G(%ARG("FIRST"))=1 D
 .K ^[$$^W3MAIN]TMPORDC(JB)
 .D KILL^%W1PRM("ORDDET")
 .D KILL^%W1PRM("CURREST")
 .I $$GETP^%W1PRM("COPYORD")<0,$D(^[$$^W3MAIN]TMPCOPY(JB))#2 D
 ..S @$$^W4TMPORD=^[$$^W3MAIN]TMPCOPY(JB)
 .D KILL^%W1PRM("CUSTLASTORDS")
 .D KILL^%W1PRM("MIMUSHPZM")
 .D KILL^%W1PRM("COORD")
 .D KILL^%W1PRM("MRKTO")
 .D KILL^%W1PRM("AZRPLGN")
 .D KILL^%W1PRM("SBMORD")
 .D KILL^%W1PRM("PWRLNKID")
 ;
 I '$G(%ARG("FIRST")),'$$ORDINPROGRESS D
 .I $G(^[$$^W3MAIN]TMPORDC(JB))'="" D
 ..N TMPORDC S TMPORDC=^(JB)
 ..Q:$P(TMPORDC,"~")'=CODE
 ..S @$$^W4TMPORD=TMPORDC
 ..;;S ^AA("W3ORDDET-TMPORDC")=1
 .K ^[$$^W3MAIN]TMPORDC(JB)
 .D KILL^%W1PRM("CUSTLASTORDS")
 ;
 D KILL^%W1PRM("SRCH")
 D KILL^%W1PRM("STPAR")
 D KILL^%W1PRM("STPAR0")
 D KILL^%W1PRM("SAVEORD")
 D KILL^%W1PRM("SHID")
 D KILL^%W1PRM("MVLN")
 ;
 I $G(%ARG("CALLCENTER"))="",$G(%ARG("DLVCSR"))=2 S %ARG("CALLCENTER")=.5 ; -- 3/4/22
 ;
 I $G(%ARG("CALLCENTER"))!($G(%ARG("CALLCENTER"))=0) D
 .D PUT^%W1PRM("CALLCENTER",%ARG("CALLCENTER"))
 ;
 I $$CALLCENTER^W4PRM&($G(%ARG("FIRST"))=1) D
 .I '$G(%ARG("CODE")) S CODE=""
 .I $$CALLCENTER^W4PRM<2 D INIT^W4HZGMLZ
 ;
 I $$CALLCENTER D
 .D ^W4BGBODY
 ;
 I $$DLVWEB^W4DLVCSR,$G(%ARG("EDIT")) D
 .D INIT^W3MENU
 .S LKH=CODE
 ;
 I $G(%ARG("MSDFROM")) D
 .D PUT^%W1PRM("MSDFROM",%ARG("MSDFROM"))
 .
 .I '$$^W4MM D
 ..S:'$G(%ARG("MSDTO")) %ARG("MSDTO")=1
 ..D PUT^%W1PRM("MSD",%ARG("MSDTO"))
 ..S MSD=%ARG("MSDTO")
 .
 .D SETMKBL
 .D KILL^%W1PRM("MSDFROMSAVED")
 ;
 D PUT^%W3DEB("W3ORDDET","PRM=PRM & CODE=CODE & MSD=MSD")
 ;
 I $$POLYGON^W4PRM D
 .N NMAP S NMAP=$G(%ARG("NMAP")) S:'NMAP NMAP=1
 .I NMAP?1N.E D PUT^%W1PRM("NMAP",NMAP)
 ;
 S PRMENU=1
 S W3ORDDET=""
 ;
 I $$MUSTREGISTRY^W3PRM S %ARG("SHOW")=1
 Q
 ;
 ;
PWRLNK()
 I $G(%ARG("PWRLNKID"))'="" Q 1
 I $$GETP^%W1PRM("PWRLNKID")'="" Q 1
 Q 0
 ;
CODENMB ; --> CODE,NMB
 I CODE["$" S CODE=$TR(CODE,"$","")
 S CODE=$$SPA^%L1FRM(CODE)
 I $L($G(CODE))>3 D PUT^%W1PRM("CODE",CODE)
 I $L($G(CODE))<4 S CODE=$$GETP^%W1PRM("CODE") I CODE["UNDEF" S CODE=""
 ;
 I $L($G(CODE))>3 D PUT^W3HZMST(JB,"CODE",CODE)
 ;
 S NMB="" I $$NMB^W3HZMST(JB) S NMB=$$NMB^W3HZMST(JB)
 ;
 I 'NMB S NMB=$P(CODE,"~")
 ;;W "CODE="_CODE_"  NMB="_NMB,!
 Q
 ;
 ;
KOTDLV ;
 S KOT=$$^%W1DICT("DELIVERYDETAILS")
 N MSDKOT S MSDKOT=MSD
 I $G(%ARG("MSDFROM")),$$TELEPHONE S MSDKOT=%ARG("MSDFROM")
 S KOT=" [ "_$$H2U^%L1FRM($$MYNAME^W4KOTHSB)_" ] "_KOT
 ;
 I $$ORDER D
 .S KOT=KOT_"&nbsp;&nbsp<span style=""font-size:"_$$^W3FSZ(14)_""">"
 .S KOT=KOT_$$^%W1DICT("ORDER")_" "_$$ORDER_"</span>"
 ;
 S KOT=$$KOTTIME^W4HZGMLZ(KOT)
 S KOT("WDT")=$$WDTBL
 I '$$^W4TABLET,'$$ORDINPROGRESS,'$$KBVRT D KOT^W4SHEET(.KOT)
 ;
 W "<a id=""callid""></a>",!
 W "<table align=""center"" width="""_$$WDTBL_"%"" border=""0"" "_PADDING_" dir="""_$$^%W1DIR_""">",!
 W "  <tr>",!
 W "   <td style=""color:darkblue;font-weight:bold"" >&nbsp;&nbsp;"_$$^W4KOTMLZ_"</td>",!
 W "   <td width="""_$S($$1024^W4WDSCR:15,1:10)_"%"" >&nbsp;&nbsp;"_$$^%W1DICT("CODEORTEL")_"</td>",!
 ;
 W "   <td>"
  I $G(LKH)="",$$NMB^W3HZMST(JB),'$G(%ARG("FIRST")) S LKH=$$NMB^W3HZMST(JB)
 ;
  I '$$NOMOD(JB),'$$ORDEREXIST D
  .W "<div style=""display:flex"">",!
  .W "   <input type=""text"" id=""NMB"" name=""NMB"" maxlength=""14"" size=""14"" "
  .W "   tabindex=""0"" "
  .W "   value="""_$G(LKH)_""" onClick=""this.select()"" "
  .W $$INPBGCOLOR
  .W $$ONKEYPRESS
  .W " oninput=""ChangeCd()"" onChange=""TestCust('NMB');FindCust('NMB','NMB','LKH','1')"" >",!
  .I $$^W4TABLET W $$NBSP^%L1FRM(7)
  .W "     &nbsp;<img id=""filter"" src=""w3filter.jpg"" "
  .N SZ S SZ=20 I $$^W4TABLET S SZ=25
  .W " style=""height:"_$$^W4KF(SZ)_"px;width:"_$$^W4KF(SZ)_"px"" "
  .W " onClick=""NoChangeCd();TestCust('NMB');FindCust1('NMB','NMB','LKH','1')"" >",!
   ; 
  I $$NOMOD(JB)!$$ORDEREXIST D SHOWVL($$RKV("NMB"))
  W "</div>",! 
 W "   </td>",!
 ;
 I $$^W4DLVCSR=1 D
 .W "<td width=""15%"" >"
 . D
 . .N HZM S HZM=$$GETP^%W1PRM("HZM")
 . .I $$NOMOD(JB)!$$ORDINPROGRESS D  Q
 . . .I HZM>0 D SHOWVL($$^%W1DICT("ORDER")_" "_HZM) Q
 . . .W "&nbsp;"
 . .D ^W4BUTTON("lastcust",$$^%W1DICT("SHOWLASTCUST"),"ShowLastCust()","color:green;font-size:"_$$^W3FSZ(12))
 .W "</td>"
 ;
 W "</tr></table>",!
 Q
 ;
 ;
ORDER(STAM)
 Q +$$GETP^%W1PRM("HZM")
 ;
 ;
ORDEREXIST(STAM) ;
 I $$TELEPHONE Q $D(@$$^W4TMPORD)=11
 ;
 N HZM S HZM=$$ORDER
 I $D(@$$^W4ORD@(HZM))'=11 Q 0
 I '$$^W4MSL($$NMB^W4HZMST(HZM)) Q 0
 I $$GETP^%W1PRM("COPYORD")<0 Q 0
 Q 1
 ;
BTN(ID,VL,FUNC,STYLE,DOP)
 W "<td align=""center"" id="""_$G(ID)_""" onClick="""_$G(FUNC)_""" "
 W " style="""_$G(STYLE)_""">"
  W VL
 W "</td>",!
 Q
 ;
BTNPRM(WD,CLR,BGCLR)
 N PRM,FSZ
 S FSZ=$$^W3FSZ($S($$1024^W4WDSCR:$S($$^%W1HB:11,1:10),1:12)) ; 14
 I $$^W4TABLET=1,$G(@$$^W4PRM@("TABLET","FSZBTN")) S FSZ=^("FSZBTN")
 S:$G(BGCLR)="" BGCLR="white"
 I $D(W4MSDLST) S FSZ=$$^W3FSZ(12)
 S PRM="width:"_WD_"%;color:"_CLR_";font-size:"_FSZ_";font-weight:bold"
 S PRM=PRM_$S($G(BGCLR)="":"",1:";background-color:"_BGCLR)
 I $D(W4MSDLST) S PRM=PRM_";border:1px solid brown"
 S PRM=PRM_";cursor:pointer"
 Q PRM
 ;
GETDAT(STAM) ;
 N TODAT,DAT S TODAT=+$H
 N A S A=$$^W3TIME($H,$$CITY^W3HZMST(JB))
 I $D(W3TIME("ND")) S TODAT=TODAT+1
 N TOTIME S TOTIME=$$GETTIME
 S DAT=$$DAT^W3HZMST(JB)
 I DAT S TODAT=$$^%L1DC(DAT,3)
 ;;I TODAT=$$^W4DZ,TOTIME<(5*3600),$$GETP^%W1PRM("HZM")'>0 S TODAT=TODAT+1 ; -- 15/11/23 - TO COMMENT
 Q TODAT
 ;
 ;
GETTIME(STAM) ;
 N TOTIME,SHAA,TODAT S TOTIME=$H
 ;
 S TOTIME=$P($$^W3TIME($H,$$CITY^W3HZMST(JB)),",",2) ;;+300
 ;
 I '$$NOMOD(JB),$G(@$$^W4PRM@("DLVIMD")),$$SHAA^W3HZMST(JB)="" D
 .S TOTIME=$P($H,",",2)+300 K W3TIME("ND")
 ;
 I $$NOMOD(JB) D
 .S SHAA=$$SHAA^W3HZMST(JB)
 .I SHAA'?.P,SHAA'=0,SHAA'="&nbsp;" D
 ..S TOTIME=$P(SHAA,":")*3600+($P(SHAA,":",2)*60)
 ;
 Q TOTIME
 ;
 ;
CHECKDAT(DT) ;
 I $D(W3TIME("ND")) Q 1
 I $G(FUTDAT),$$^%L1DC(DT,8)=6,$G(MSD)=1,$$DLVWEB^W4DLVCSR!$$ONLINE^W4DLVCSR Q 0
 ;;W $$^W3VLDDT($$^%L1DC(DT,1)),!
 Q ($$^W3VLDDT($$^%L1DC(DT,1))>0)
 ;
 ;
DAT ;
 N TXTDAT S TXTDAT="",TODAT=""
 I $$DAT^W3HZMST(JB) S TODAT=$$^%L1DC($$DAT^W3HZMST(JB),3)
 D KILL^%W1PRM("FUTDAT")
 ;
 ;;I $$NOMOD(JB)!($D(@$$^W4ORD@(+$$GETP^%W1PRM("HZM"),"CB","ASR"))>9) D  Q  ; -- 25/6/25 --> COMMENT
 I $$NOMOD(JB) D  Q  ; -- 25/6/25
 .D SHOWVL($$DAT^W3HZMST(JB))
 ;
 S FUTDAT=0
 ;
 I '$$NOMOD(JB),'TODAT D  ;
 .S TODAT=$$GETDAT
 .;;S ^AA("W3ORDDET","TODAT0")=TODAT
 .N TOTIME S TOTIME=$$GETTIME
 .;;S ^AA("W3ORDDET","TOTIME0")=TOTIME
 .;;M ^AA("W3ORDDET","W3TIME")=W3TIME
 .I $D(W3TIME("ND")) S TODAT=$H+1 K W3TIME("ND")
 .I $P(TOTIME,":")'?2N1":"2N!(TOTIME="00:00") S TOTIME=$P($H,",",2)
 .N P6 S P6=$$SHAA^W3HZMST(JB)
 .;;S ^AA("W3ORDDET","TOTIME")=TOTIME
 .;;S ^AA("W3ORDDET","P6")=P6
 .
 .I '$$CHECKDAT(TODAT) D
 ..N DT F DT=TODAT+1:1:TODAT+200 Q:$$CHECKDAT(DT)
 ..S TODAT=DT,FUTDAT=TODAT D PUT^%W1PRM("FUTDAT",FUTDAT)
 .;
 .I $$NMB^W3HZMST(JB) D PUT^W3HZMST(JB,"DAT",$$^%L1DC(TODAT,1))
 ;
 I $$NOFUTDAT^W3PRM Q
 ;
 S %W1DAT("CLND")="2;60"
 ;
 I $$DLVCSR D
 .S %W1DAT("CLND")="2;360"
 .S %W1DAT("KEYPRESS")=""
 .S %W1DAT("TABIND")=$$TABIND("DAT")
 ;
 I $$ONLINE S %W1DAT("CLND")="2;60"
 ;
 D ^%W1DAT("DAT",TODAT,TXTDAT)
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
 I '$$NOMOD(JB) W $$INPUT(RKV,$G(WD),$G(SIZE),$G(DIR),$G(PRTX)) Q
 ;
 D SHOWVL($$RKV(RKV))
 Q
 ;
 ;
QUOT(SETINP) ;
 N QUOT S QUOT="'"
 I $G(SETINP)  S QUOT="\'"
 Q QUOT
 ;
 ;
INPUT(RKV,WD,SIZE,DIR,PRTX,SETINP) ;
 N ST,QUOT S QUOT=$$QUOT($G(SETINP))
 S ST="<input type=""text"" "
 I RKV'["COMMENT",$E(RKV,1,2)'="CM" S ST=ST_"maxlength="""_SIZE_""""
 S ST=ST_" style=""width:"_$$^W4KF(WD)_$S(DIR="LTR":";text-align:"_$S($G(PRTX)="T":"left",1:"center"),1:"")_""""
 S ST=ST_" dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""""
 S ST=ST_" onMouseDown=""NoChangeCd()"""
 S ST=ST_" onKeyDown=""NoChangeCd()"""
 N PRM S PRM="" 
 I RKV="STREET" S PRM="STREET"
 S ST=ST_$$INPBGCOLOR(PRM)
 S ST=ST_$$ONKEYPRESS
 ;
 I '$$ELPOS,'$$DLVWEB^W4DLVCSR,$G(CODE),RKV'="STREET" D
 .I '$$POLYGON^W4PRM S ST=ST_" onChange=""CallTfr("_QUOT_CODE_QUOT_")"" "
 ;
 I RKV'="STREET" D
 .S ST=ST_" onClick=""noIfrHide=0;HideStreet("_QUOT_RKV_QUOT_")"
 .I RKV="HOME"!(RKV="FLAT")!(RKV="FLOOR") S ST=ST_";this.select()"
 .S ST=ST_""""
 .;
 .I RKV="HOME" S ST=ST_" onChange=""CheckHome()"""
 .;
 .I RKV="EMAIL" S ST=ST_" onKeyUp=""EnglishOnly(event,"_QUOT_"EMAIL"_QUOT_")"""
 .;
 .N VL S VL=$$RKV(RKV)
 .;;I RKV="COMMENT" S ^AA("W3ORDDET","COMMENT")=VL
 .; 
 .I RKV="NAME",$L($G(CODE)),$$CLOSED^W4L(CODE) D
 ..S VL=VL_" - "_$$^%W1DICT("CUSTCLOSED")
 .;
 .S ST=ST_" value="""_VL_""" "
 .S ST=ST_" tabindex="""_$$TABIND(RKV)_""""
 ;
 ;
 I RKV="STREET" D
 .N VL,VL1 S VL=$$RKV(RKV)
 .
 .I $$POLYGON^W4PRM,$L($G(CODE)) D
 ..N CITY S CITY=$$RKV("CITY")
 ..;;S ^AA("W3ORDDET","STREET")=VL
 ..;;S ^AA("W3ORDDET","CITY")=CITY
 ..S CITY=$$RPL^%L1FRM(CITY,"&nbsp;","")
 ..I CITY'?.P S VL=VL_", "_CITY
 .
 .I $D(SETINP) S VL1=$$RPL^%L1FRM(VL,"'","\'")
 .S VL1=$$RPL^%L1FRM(VL,"""",QUOT_QUOT)
 .I VL'?1N.N S ST=ST_" value="""_VL1_""" " S VL1=0
 .
 .I VL?1N.N S ST=ST_" value="""_VL_"""" S VL1=+VL
 .
 .S ST=ST_" tabindex="""_$$TABIND(RKV)_""""
 .
 .S ST=ST_" onChange=""ChangeStreet()"""
 .
 .I '$$POLYGON^W4PRM D
 ..N CITY S CITY=$$CITY^W3HZMST(JB,$G(GL))
 ..I $D(^[$$^W3MAIN]P1STREET($$COUNTRY^W3PRM))>9 S ST=ST_" oninput=""FindStreet(this)"""
 ;
 S ST=ST_" />"
 ;
 Q ST
 ;
 ;
INPBGCOLOR(SEL) ;
 N ST,QUOT S QUOT=$$QUOT($G(SETINP))
 N FOC S FOC="this.style.backgroundColor="_QUOT_"lightyellow"_QUOT
 I $G(SEL)="STREET",$$POLYGON^W4PRM S FOC=FOC_";this.select()"
 S FOC=FOC_";ifrHide("_QUOT_"MUST"_QUOT_","_QUOT_"ifr"_QUOT_")"
 S ST=" onFocus="""_FOC_""" "
 S ST=ST_" onBlur=""this.style.backgroundColor="_QUOT_$$BGINP^W3CSS($$COLOR^W3CSS)_QUOT_""""
 Q ST
 ;
SPANSTYLE(RKV) ;
 N ST
 S ST="<span"
 I $G(RKV)'="" S ST=ST_" id='"_RKV_"' name='"_RKV_"'"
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
 D PUT^%W3DEB("W3ORDDET","INPCT-RKV=RKV& INPCT-WD=WD& INPCT-SIZE=SIZE& INPCT-DIR=DIR& INPCT-PRRG=PRRG")
 ;
 I '$$NOMOD(JB) D
 .I $$CITIESTABLE=1 D SELCITY(RKV)
 .
 .I $$CITIESTABLE'=1 D
 ..W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_$$^W4KF(WD)_";"
 ..W "text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 ..W " dir="""_$$^%W1DIR_""""
 ..N VL S VL=$$RPL^%L1FRM($$RKV(RKV),"""","''")
 ..W " name="""_RKV_""" id="""_RKV_""" value="""_VL_""""
 ..W " tabindex="""_$$TABIND("CITY")_""""
 ..W " onInput=""GetId('taw').checked=false"" "
 ..W " onChange=""ChangeCity();"_$$LOADBT_""" "
 ..I $$CITIESTABLE'=2 W $$ONKEYPRESS
 ..I $$CITIESTABLE=2 D
 ...I '$$^W4TABLET W " OnKeyPress=""KeyPressCity(event,this)"" "
 ...I $$^W4TABLET W " OnKeyPress=""KeyPressCity(event,this,'',10)"" "
 ...W " onClick=""this.select()"" "
 ..W " onFocus=""clearMenu()"" >",!
 .;
 .I $$TAKEAWAY,'$$^W4SMALL,'$D(W3MSDRG) W $$CHKTAW($$TAW)
 .;
 .I $$TAKEAWAY,$$^W4SMALL,'$D(NOTAKEAWAY),'$D(MSDRG) D
 ..W "<br><br><input type=""button"" id=""taw"" value="""_$$HDTAW_""""
 ..W " style=""color:grey"
 ..I $$^W4SIMUL W ";font-size:"_$$^W3FSZ(12)
 ..W """"
 ..W " onClick=""TakeAway()"" >"
 ;
 I $$NOMOD(JB) D SHOWVL($$RKV("CITY"))
 ;
 Q
 ;
 ;
SHOWVL(VL) I $G(VL)="" S VL="&nbsp;"
 W "<font style=""font-weight:bold"">"_VL_"</font>",!
 Q
 ;
RKV(RKV)
 I $G(RKV)="" Q "&nbsp;"
 N VL S VL=""
 I '$D(GL) S GL="^[$$^W3MAIN]TMPORD"
 ;
 ;;I RKV="CMNTIN" Q $S($G(CODE)="":"",1:$$H2U^%L1FRM($$CMNTIN^W4L(CODE)))
 ;
 I RKV="TELB" D  Q VL
 .I $L($$TELB^W3HZMST(JB))>6 S VL=$$TELB^W3HZMST(JB) Q
 .I $G(CODE),$$TELEPHONE^W4PRM,$$TELB^W3L(CODE) S VL=$$TELB^W3L(CODE) Q
 .I $G(CODE),$$DLVCSR,$$TELB^W4L(CODE) S VL=$$TELB^W4L(CODE) Q
 .I $G(CODE) S VL=CODE
 ;
 I RKV="TELB" S RKV="NMB"
 ;
 S @("VL=$$"_RKV_"^W3HZMST("_JB_","""_GL_""")")
 ;
 D PUT^%W3DEB("W3ORDDET-RKV","RKV=RKV & VL=VL & CODE=CODE")
 ;
 I RKV="HOME",$G(HOMEPRM) S HOME=HOMEPRM
 I RKV="CITY",VL="TAKEAWAY",'$$POLYGON^W4PRM S VL=$$TV^%W1DICT($$^%W1LNG,"TAKEAWAY","")
 I RKV="CITY",VL="TAKEAWAY",$$POLYGON^W4PRM,'$$ORDINPROGRESS S VL=""
 ;
 I VL=""!(VL="-"),$G(CODE),$$DLVCSR,'$$NOMOD(JB),'$$ORDINPROGRESS,'$G(%ARG("MULTYADR")) D
 .I $$GETP^%W1PRM("DLVCSR")=2
 .S VL=$$GETVL(CODE,RKV)
 ;
 I VL'="" Q $$H2U^%L1FRM(VL)
 Q "&nbsp;"
 ;
 ;
GETVL(CODE,RKV) ;
 N VL S VL=""
 I RKV="NAME",'$$NAME2COMP(CODE) S VL=$$LKH^W4L(CODE)
 I RKV="NAME",$$NAME2COMP(CODE) S VL=$$NAME^W3HZMST(JB)
 ;
 I RKV="COMP" D
 .S VL=$$COMP(CODE)
 ;
 I RKV="NMB" S VL=$$TELB^W4L(CODE)
 I RKV="PELE" S VL=$$PELE^W4L(CODE)
 I RKV="CITY" S VL=$$CITY^W4L(CODE)
 I RKV="STREET" S VL=$$KTV^W4L(CODE)
 I RKV="HOME" S VL=$$BAIT^W4L(CODE)
 N HM S HM=($$HOME^W3HZMST(JB)="")
 I RKV="FLAT",'HM S VL=$$DIRA^W4L(CODE)
 I RKV="ENTRANCE",'HM S VL=$$CNISA^W4L(CODE)
 I RKV="FLOOR",'HM S VL=$$KOMA^W4L(CODE)
 I RKV="COMMENT" S VL=$$CMNT^W4L(CODE)
 I RKV="FAX" S VL=$$FAX^W4L(CODE)
 I RKV="EMAIL" S VL=$$EMAIL^W4L(CODE)
 I RKV="MIKUD" S VL=$$MIKUD^W4L(CODE)
 I RKV="TZ" S VL=$$TZ^W4L(CODE)
 Q VL
 ;
 ;
P(I)
 I '$D(GL) S GL="^[$$^W3MAIN]TMPORD"
 I $P($G(@GL@(JB)),"~",I)'="" Q $$H2U^%L1FRM($TR($P(@GL@(JB),"~",I),"?",""))
 Q ""
 ;
GETSNIF(STAM) ;
 Q $$GETSNIF^W3SNIF
 ;
ET W "</table>",!
 I '$G(W3FAXHTM) W "</div>",!
 Q
 ;
FILL(NMB) ;
 I $G(JB),'$G(CODE),$L($G(NMB))>3,$$NMB^W3HZMST(JB)=""!($$NAME^W3HZMST(JB)="") D
 .N EXIST S EXIST=0
 .I $$D^W3L(NMB) D EXIST
 .N NMB1 S NMB1=$TR(NMB,"-","") Q:NMB1=""
 .I EXIST D HOMEPRM(NMB1) Q
 .I $$D^W3L(NMB1) D EXIST D HOMEPRM(NMB1) Q
 .
 .N GL,GLTMP S GL=$$GLA^W3L
 .
 .I '$$D^W3L(NMB1,GL),$G(@$$^W4GL("LKHAT")@(NMB1)) D
 ..S NMB1=@$$^W4GL("LKHAT")@(NMB1)
 ..I NMB1 D PUT^%W1PRM("CODE",NMB1_"!") S NMB=NMB1
 .
 .I '$$D^W3L(NMB1,GL),$$^%W1LNG="H" D
 ..I $E(NMB1,1,2)="02" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="03" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="04" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="08" S NMB1=$E(NMB1,3,12) Q
 ..I $E(NMB1,1,2)="09" S NMB1=$E(NMB1,3,12) Q
 .
 .I $$D^W3L(NMB1) D EXIST D HOMEPRM(NMB1) Q
 .I '$$D^W3L(NMB1,GL) D HOMEPRM(NMB1) Q
 .I $G(HOMEPRM)?1N.N,+$$BAIT^W3L(NMB1,GL)'=+HOMEPRM D HOMEPRM(NMB1) Q
 .
 .D SETLK2ORD(NMB1,GL)
 Q
 ;
 ;
SETLK2ORD(NMB1,GL)
 S GL=$G(GL)
 S $P(@$$^W3TMPORD@(JB),"~",1)=$$TELB^W3L(NMB1,GL)
 S $P(@$$^W3TMPORD@(JB),"~",2)=$$LKH^W3L(NMB1,GL)
 S $P(@$$^W3TMPORD@(JB),"~",3)=$$KTV^W3L(NMB1,GL)
 S $P(@$$^W3TMPORD@(JB),"~",7)=$$CMNT^W3L(NMB1,GL)
 S $P(@$$^W3TMPORD@(JB),"~",13)=$$KOMA^W3L(NMB1,GL)
 S $P(@$$^W3TMPORD@(JB),"~",14)=$$DIRA^W3L(NMB1,GL)
 S $P(@$$^W3TMPORD@(JB),"~",15)=$$BAIT^W3L(NMB1,GL)
 S $P(@$$^W3TMPORD@(JB),"~",16)=$$CNISA^W3L(NMB1,GL)
 S $P(@$$^W3TMPORD@(JB),"~",31)=$$IR^W3L(NMB1,GL)
 S $P(@$$^W3TMPORD@(JB),"~",32)=$$PELE^W3L(NMB1,GL)
 S $P(@$$^W3TMPORD@(JB),"~",47)=$$COMP(NMB1,GL)
 Q
 ;
EXIST ;
 W "<script>",!
 W " MsgA(""PHONEOFMEMBER"")",!
 W "</script>",!
 S EXIST=1 Q
 ;
TODAY(DAT) ;
 I $$^%L1DC(DAT,3)=+$H Q 1
 Q 0
 ;
HOMEPRM(NMB1) ;
 I $G(HOMEPRM) S $P(^[$$^W3MAIN]TMPORD(JB),"~",15)=HOMEPRM
 I $$GETP^%W1PRM("CODE")="",$G(NMB1) D
 .D PUT^%W1PRM("CODE",NMB1_"!") S NMB=NMB1
 Q
 ;
OPTABLE ;
 D PADDING
OPTABLE1 ;
 W "<table border=""0"" "_PADDING
 W " style=""width:"_$$WDTBL_"%;border:solid;border-color:gray;border-width:1px;"
  W " margin:"_$$^W4KF(12)_"px;background-color:white;color:black"
  W ";"_$$GRAD^W3CSM("#EFEFEF","#FFFFFF")
 W """ dir="""_$$^%W1DIR_""""
 I $G(PRM)="IN" W " onClick=""HideStreet('table')"""
 I $G(W3FAXHTM) W " style=""font-size:"_$$^W3FSZ_";"""
 Q
 ;
PADDING ;
 S PADDING="" I $$DLVCSR S PADDING=" class=""compr"""
 Q
RWSTYLE ;
 Q
 ;
NEWORD(JB) ;
 I $D(@$$^W3ORD(JB)@(JB)) Q 0
 I '$D(^[$$^W3MAIN]TMPORD(JB)) Q 1
 I $D(^[$$^W3MAIN]TMPORD(JB))>9 Q 0
 N NEO S NEO=1
 ;;N I F I=1:1:$L(^(JB)) I $P(^[$$^W3MAIN]TMPORD(JB),"~") S NEO=0 Q
 I $P(^(JB),"~",1,3)'?.P S NEO=0
 Q NEO
 ;
SUBMIT ;
 Q
 ;
ZW(STAM) ;
 I $G(PRM)="VW" Q " "
 Q "<span style=""color:red"">*</span>"
 ;
ADDRESS ;
 S:'$D(GL) GL=""
 N KTV
 S KTV=$$H2U^%L1FRM($$KTV^W3HZMST(JB,GL))
 W "<td align='"_$S($$^%W1DIR="RTL":"right",1:"left")_"'"
 I $D(WIDTH) W "width="""_WIDTH_""""
 W "' >&nbsp;&nbsp;"_$$^%W1DICT("ADDR")_" : <span>"_KTV_"</span></td>",!
 K WIDTH Q
 ;
 ;
FILLTM(TODAT) ;
 N TOTIME,SHAA
 S TOTIME=$$GETTIME ; -- 5N
 ;;W "TOTIME0="_TOTIME,!; ***
 D PUT^%W3DEB("W3ORDDET-FILLTM","TOTIME0=TOTIME")
 ;
 I TODAT'?5N S TODAT=$$^%L1DC(TODAT,3)
 I '$G(MSD) S MSD=$$GETP^%W1PRM("MSD")
 I $$DLVWEB^W4DLVCSR,$$GETP^%W1PRM("MRKTO") S MSD=$$GETP^%W1PRM("MRKTO")
 D PUT^%W3DEB("W3ORDDET-FILLTM","TODAT=TODAT")
 ;
 N CHKTIME S CHKTIME=$$^W3VLDTM($ZD(TODAT,"DDMMYY"),$$T^%L1TIME(TOTIME))
 D PUT^%W3DEB("W3ORDDET-FILLTM","CHKTIME=CHKTIME")
 ;
 ;;W "1: MSD="_MSD_"  CHKTIME="_CHKTIME_"  TOTIME="_TOTIME,! ; ***
 I $G(TODAT),$G(MSD),CHKTIME=-2 D  ; VR < NIJ DIAP
 .S TOTIME=$$DP1^W3VLDTM(MSD,$ZD(TODAT,"DD.MM.YY"))
 ;
 N TOSHAA S TOSHAA=$$SHAA^W3HZMST(JB)
 ;
 I '$$NOMOD(JB),$$NMB^W3HZMST(JB),$$SHAA^W3HZMST(JB)=""!($$SHAA^W3HZMST(JB)="00:00") D
 .D PUT^W3HZMST(JB,"SHAA",$$T^%L1TIME(TOTIME))
 ;
 D PUT^%W3DEB("W3ORDDET-FILLTM","TOTIME=TOTIME")
 ;
 I $$NOFUTDAT^W3PRM Q $$T^%L1TIME(TOTIME)
 ;
 N FROMHR,FROMMIN
 S (FROMHR,FROMMIN)=0
 ;
 N SHAAHZ S SHAAHZ=$$SHAA^W3HZMST(JB)
 ;;W "SHAAHZ="_SHAAHZ,!; ***
 I SHAAHZ'?.P,SHAAHZ'="00:00",SHAAHZ'="" D
 .S TOTIME=$$SHAA^W3HZMST(JB)
 ;
 ;;W "TOTIME1="_TOTIME,! ; ***
 I TOTIME[":" D
 .;;W "LV5",! ; ***
 .S FROMHR=$TR($P(TOTIME,":")," ",""),FROMMIN=$P(TOTIME,":",2)
 ;
 I TOTIME?1N.N D
 .;;W "LV6",! ; ***
 .S FROMHR=$P($$T^%L1TIME(TOTIME),":"),FROMMIN=$P($$T^%L1TIME(TOTIME),":",2)
 ;
 ;;W "2: TOTIME2="_TOTIME_"  FROMHR="_FROMHR_"  FROMMIN="_FROMMIN,! ; ***
 ;
 D PUT^%W3DEB("W3ORDDET","TODAT=TODAT & TOTIME=TOTIME & FROMHR=FROMHR & FROMMIN=FROMMIN")
 ;
 ; --------------------------- SELECT HOUERS
 S TDTM="<select style=""background-color:yellow"" "
 S TDTM=TDTM_" name=""SHAAhr"" id=""SHAAhrid"" "
 S TDTM=TDTM_" tabindex="""_$$TABIND("SHAAhrid")_""""
 S TDTM=TDTM_$$ONKEYPRESS
 S TDTM=TDTM_" onChange=""OnChangeHouer('"_$G(CODE)_"')"" >"
 ;
 N MESHAA,ADSHAA
 S MESHAA=$$DP1^W3VLDTM(MSD,$$^%L1DC(TODAT,1))
 S ADSHAA=$$DP2^W3VLDTM(MSD,$$^%L1DC(TODAT,1))
 I ADSHAA<MESHAA S ADSHAA=ADSHAA+24
 ;;W "ADSHAA0="_ADSHAA,! ; ***
 S MEMIN=0
 ;
 ;;W "TOSHAA="_TOSHAA,! ; ***
 I +TODAT=+$H,$$T^%L1TIME($H)>MESHAA S MESHAA=+$$T^%L1TIME($H)
 ;
 I TODAT=($H+1),TOSHAA=""!(TOSHAA=":") D
 .I $$NDTNTM^W4PRM,'$$NOCHNTM D  Q
 ..S FROMHR=-1
 ..S TDTM=TDTM_"<option value="""_FROMHR_""" selected=""selected""></option>"
 .S TOSHAA=MESHAA ;
 ;
 I TODAT-$H>1,TOSHAA=""!(TOSHAA=":") D
 .S FROMHR=-1
 .S TDTM=TDTM_"<option value="""_FROMHR_""" selected=""selected""></option>"
 ;
 N I F I=MESHAA:1:ADSHAA D
 .I $$^W4LIMHR(TODAT,I) Q
 .N I1 S I1=I I I1>23 S I1=I1-24
 .S TDTM=TDTM_"<option value="""_I1_""""
 .;;W "FROMHR="_FROMHR_"  MESHAA="_MESHAA,! ; ***
 .I FROMHR<MESHAA&(FROMHR>5),+I=+MESHAA S TDTM=TDTM_" selected=""selected"" "
 .E  I +I1=+FROMHR!(+I1=0&(FROMHR=24))!(I1=24&(+FROMHR=0)) D
 ..S TDTM=TDTM_" selected=""selected"" "
 .S TDTM=TDTM_" >"_$TR($J(I1,2)," ",0)_"</option>"
 ;
 S TDTM=TDTM_"</select> : "
 ;
 ;------------------------------------- SELECT MINUTES --------------------
 ;;N OST S OST=(FROMMIN#5)
 ;;S FROMMIN=(FROMMIN\5+$S(OST>2:1,1:0))*5
 ;
 S TDTM=TDTM_"<select style=""background-color:yellow"" "
 S TDTM=TDTM_" tabindex="""_$$TABIND("SHAAmnid")_""""
 S TDTM=TDTM_" name=""SHAAmn"" id=""SHAAmnid"" "
 S TDTM=TDTM_$$ONKEYPRESS
 I '$$ELPOS S TDTM=TDTM_" onChange=""CallTfr('"_$G(CODE)_"')"" >"
 I $$ELPOS D
 .S TDTM=TDTM_" onChange=""OnChangeHouer('"_$G(CODE)_"')"" >"
 ;
 I TODAT-$H>1,'$$P(6),'$$NOCHNTM D
 .S FROMMIN=0
 .S TDTM=TDTM_"<option value=""-1"" selected=""selected""></option>"
 ;
 N STEP S STEP=1
 I $G(@$$^W4PRM@("STEPMNT")) S STEP=^("STEPMNT")
 ;
 F I=0:STEP:59 D
 .S TDTM=TDTM_"<option value="""_I_""""
 .I +I=+FROMMIN S TDTM=TDTM_" selected=""selected"""
 .S TDTM=TDTM_" >"_$TR($J(I,2)," ",0)_"</option>"
 ;
 S TDTM=TDTM_"</select>"
 ;
 S ^AA("W3ORDDET","TDTM")=TDTM
 Q TDTM
 ;
 ;
GL ;
 S GL="^[$$^W3MAIN]TMPORD"
 Q
 ;
MUSTSTREET(CITYI) ;
 I $$^W3HZMH(JB) Q 0
 I $$MUSTSTREET^W3PRM Q 1
 I $G(CITYI)="" Q 0
 S CITYI=$$CLR(CITYI)
 I $G(CITYI)="" Q 0
 I $G(@$$^W4GL("W3AZR")@($$COUNTRY^W3AZRIDK,CITYI)) Q 1
 Q 0
 ;
CHKHOME(PRM) ;
 N CITYI S CITYI=$$CLR($P(PRM,":")) I CITYI="" Q 0
 N STREETI S STREETI=$$CLR($P(PRM,":",2))
 N HOME S HOME=$$CLR($P(PRM,":",3))
 N COUNTRY S COUNTRY=$$COUNTRY^W3AZRIDK I COUNTRY="" S COUNTRY="IS"
 N GL S GL=$$^W4GL("W3AZS")_"(COUNTRY,CITYI)"
 N IND S IND=""
 N OK S OK=1
 ;
 F  S IND=$O(@GL@(IND)) Q:IND=""  D  Q:'OK
 .N A S A=IND
 .N STR S STR=$$SPA^%L1FRM($P(A,":"))
 .N MEHOME S MEHOME=$$SPA^%L1FRM($P(A,":",2))
 .N ADHOME S ADHOME=$$SPA^%L1FRM($P(A,":",3))
 .I STREETI=STR,HOME<MEHOME!(HOME>ADHOME) D
 ..S OK="0:"_MEHOME_":"_ADHOME
 ;
 Q OK
 ;
 ;
CLR(TXT) ;
 Q $$SPA^%L1FRM($$CLEAR^%L1FRM($$CNWEB^%L1FRM(TXT)))
 ;
DLVCSR(STAM) ;
 I $G(%ARG("DLVCSR")) Q (%ARG("DLVCSR")=1)
 N HZM S HZM=$$GETP^%W1PRM("HZM") I $$HZM^W4MSL(HZM),$$^W4ELPOS Q 1
 Q ($$GETP^%W1PRM("DLVCSR")=1)
 ;
ONLINE(STAM) ;
 I $$GETP^%W1PRM("DLVCSR")="WEB" Q 1
 Q 0
 ;
NOMOD(JB) ;
 I $G(PRM)="VW" Q 1
 Q $$NOMOD1(JB)
 ;
NOMOD1(JB)
 I $G(%ARG("EDIT")) Q 0
 I $G(%ARG("SHOW")) Q 1
 I $$DLVCSR,$$PSL^W3HZMST(JB) Q 1
 I '$$DLVCSR,$$CLOSE^W3HZMST(JB) Q 1
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 I HZM>0,$$CLOSE^W4HZMST(HZM) Q 1
 I HZM>0,$$WASZ^W4ORDVFN(HZM) Q 1
 I HZM>0,$$DONE^W4ORDVFN(HZM) Q 1
 Q 0
 ;
 ;
SORTCITY ;
 N IR,IRI,TMPIR,A
 S TMPIR=$$^W4MAIN("TMPIR")
 K @TMPIR
 N N,I S N=.9 F I=1:1 S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""
 N SORT S SORT=$$SORTCITY^W3PRM
 I SORT=""!(I>30) S SORT=1
 I 'SORT D  Q
 .N N S N=.1 F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D
 ..S A=$G(^(N)) Q:A=""
 ..S @TMPIR@(N)=A
 ;
 N N S N=.1 F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D
 .S IR=$G(^(N)) Q:IR=""  Q:IR
 .S IRI=$$INVH^%L1FRM(IR)
 .S @TMPIR@(IRI)=IR
 Q
 ;
 ;
NEWMIN(PRM) ;
 D PUT^%W3DEB("W3ORDDET-NEWMIN","PRM=PRM")
 N TODAT,HR
 S TODAT=$P(PRM,";")
 S HR=$P(PRM,";",2)
 S MSD=$$GETP^%W1PRM("MSD") I 'MSD Q "<PUSTO>"
 N DP2 S DP2=$$DP2^W3VLDTM(MSD,TODAT)
 D PUT^%W3DEB("W3ORDDET-NEWMIN","DP2=DP2")
 N LASTMIN,MEMIN
 S LASTMIN=55
 I +HR=+DP2 D
 .S LASTMIN=$P(DP2,":",2)
 ;
 N I,TDTM S TDTM="",MEMIN=0
 ;
 F I=0:1:LASTMIN D
 .S TDTM=TDTM_"<option value="""_I_""""
 .S TDTM=TDTM_" >"_$TR($J(I,2)," ",0)_"</option>"
 Q TDTM
 ;
NEWDAT(PRM) ;
 D PUT^%W3DEB("W3ORDDET-NEWDAT","PRM=PRM")
 N TODAT,HR,DT
 S TODAT=$P(PRM,";")
 S HR=$P(PRM,";",2)
 S DT=$$^%L1DC(TODAT,3)
 I DT=$$^W4DZ,HR!$P(HR,":",2)!(HR?2N1":"2N),HR<$$T^%L1TIME($H) S TODAT=$ZD(DT+1,"DD.MM.YY")
 Q TODAT
 ;
TAKEAWAY(STAM) ;
 I '$$NOTAKEAWAY^W3PRM Q 1
 Q 0
 ;
HDTAW(STAM) ;
 Q $S($$ONLINE^W4DLVCSR:$$^%W1DICT("TAKEAWAY"),1:$$^%W1DICT("TAKEAWAY!"))
 ;
 ;
TAWMSG ;
 W "<tr><td colspan=""4"" "
 W "style=""background-color:white;color:red;text-align:center;font-size:"_$$^W3FSZ(14)_""">"
  W $$^%W1DICT("TAKEYOURHKORDER")
 W "</td></tr>",!
 Q
 ;
TABIND(RKV) ;
 N TI S TI=0
 D
 .I RKV="NAME" S TI=1 Q
 .I RKV="COMP" S TI=2 Q
 .I RKV="TELB" S TI=3 Q
 .I RKV="FAX" S TI=4 Q
 .I RKV="PELE" S TI=5 Q
 .I RKV="CITY" S TI=6 Q
 .;;I RKV="taw" S TI=7 Q
 .I RKV="STREET" S TI=8 Q
 .I RKV="HOME" S TI=9 Q
 .I RKV="FLAT" S TI=10 Q
 .I RKV="ENTRANCE" S TI=11 Q
 .I RKV="FLOOR" S TI=12 Q
 .I RKV="MIKUD" S TI=13 Q
 .I RKV="COMMENT" S TI=14 Q
 .I RKV="SOAD" S TI=15 Q
 .I RKV="TZ" S TI=16 Q
 .I RKV="DAT" S TI=17 Q
 .I RKV="SHAAhrid" S TI=18 Q
 .I RKV="SHAAmnid" S TI=19 Q
 .I RKV="ADSHAAhrid" S TI=20 Q
 .I RKV="ADSHAAmnid" S TI=21 Q
 .I RKV="CMHD" S TI=22 Q
 .I RKV="HZMLAK" S TI=23 Q
 .I RKV="EMAIL" S TI=24 Q
 ;
 Q TI
 ;
ZWEZD(RKV) ;
 Q " "
 ;
SHORT(STAM) ;
 I $G(@$$^W4PRM@("DLVSHORT")) Q 1
 Q 0
 ;
TDSP ;
 W "<td>&nbsp;</td>"
 Q
 ;
ONKEYPRESS(STAM) ;
 N ST S ST=" onKeyPress=""OnKeyPress(event,this)"" "
 ;;I $G(STAM)'=0 S ST=ST_"onFocus=""OnFocus(this)"" "
 Q ST
 ;
SETFLAG(CUST) ;
 S A=$$BUSY^W4KLFL(CUST)
 I A Q "BUSY;"_A
 D SET^W4KLFL(CUST)
 Q 1
 ;
MSDFROM(STAM) ;
 I $G(%ARG("MSDFROM")) Q 1
 I $$GETP^%W1PRM("MSDFROM") Q 1
 Q 0
 ;
KILLCC ;
 D KILL^%W1PRM("MSDFROM")
 I $$CALLCENTER^W4PRM=1 D KILL^%W1PRM("MSD")
 I $$MMCC^W4PRM!$G(%ARG("MMCC")) D IN^W4HZGMLZ
 D KILL^%W1PRM("MSDFROMSAVED")
 N NMB S NMB=$$GETP^%W1PRM("NMB") I NMB D ^W4KLFL(NMB)
 Q
 ;
ORDINPROGRESS(STAM)
 I $D(@$$^W4TMPORD)=1,$D(^[$$^W3MAIN]TMPCOPY(JB))=11 Q 1
 I $D(@$$^W4TMPORD)<11 Q 0
 Q 1
 ;
 ;
OPTBLBUT ;
 S CPAD=10 I $$^W4TABLET=1,$G(@$$^W4PRM@("TABLET","PAD2")) S CPAD=^("PAD2")
 S FSZ=14 I $$1024^W4WDSCR S FSZ=12
 W "<table id=""TblBut"" class=""tblbut"" dir="""_$$^%W1DIR_""" border=""0"" width="""_$$WDTBL_"%"" cellpadding="""_CPAD_""" "
 W " style=""font-size:"_$$^W3FSZ(FSZ)_""" "
 W ">",!
 Q
 ;
 ;
DLVBUT ;
 N CPAD,FSZ
 ;
 D OPTBLBUT
 W " <tr style=""cursor:pointer"" >"
 ;
 I '$$NODLVORD^W4PRM D
 .I $$NOMOD(JB) Q
 .I '$$ORDINPROGRESS S BTNM="NEWORD"
 .I $$ORDINPROGRESS S BTNM="SUBMIT"
 .I '$$VVMSK^W4PRM D BTN("rbtsubm",$$^%W1DICT(BTNM),"ToOrder()",$$BTNPRM(15,"white","green"))
 .I $$HZMHPRM,'$$ORDINPROGRESS,'$$MM^W4PRM D
 ..D BTN("rbthzmh",$$^%W1DICT("HZMH"),"ToPriceOffer()",$$BTNPRM(10,"darkgreen","lightgreen"))
 ;
 I $$NODLVORD^W4PRM,$$HZMHPRM D
 .I $$NOMOD(JB) Q
 .I '$$ORDINPROGRESS S BTNM="ORDERIT"
 .I $$ORDINPROGRESS S BTNM="SUBMIT"
 .D BTN("rbthzmh",$$^%W1DICT(BTNM),"ToPriceOffer()",$$BTNPRM(10,"darkgreen","lightgreen"))
 
 I '$$ORDINPROGRESS D
 .I '$$NOMOD(JB) D
 ..D BTN("rbtclr",$$^%W1DICT("CLEAR"),"ClearOrder()",$$BTNPRM(10,"black"))
 .
 .;;I '$$^W4TABLET D BTN("rbtcustfnd",$$^%W1DICT("FINDCUST"),"FindCustAdv()",$$BTNPRM(10,"blue"))
 .D BTN("rbtcustfnd",$$^%W1DICT("FINDCUST"),"FindCustAdv()",$$BTNPRM(10,"blue"))
 .;
 D BTN("rbtcustcard",$$^%W1DICT("FULLCUSTCARD"),"CustCard()",$$BTNPRM(10,"blue"))
 ;
 I '$$ORDINPROGRESS,'$$DLVWEB^W4DLVCSR,'$$^W4TABLET,'$$KBVRT D
 .D BTN("rbtcustsys",$$^%W1DICT("CUSTOMERSSYSTEM"),"CustSyst()",$$BTNPRM(10,"blue"))
 ;
 I $$^W4TABLET=2 D
 .D BTNSEND 
 .W "</tr></table>",!
 .D OPTBLBUT
 ;
 I '$$ORDINPROGRESS,'$$DLVWEB^W4DLVCSR,$$^W4DLVCSR'=2 D BTNSRV
 ;
 I $$CORR^W4PRM,'$$DLVWEB^W4DLVCSR(JB),$G(%ARG("LKH")) D
 .D BTN("corr",$$^%W1DICT("CORRESPONDENCE"),"Correspondence()",$$BTNPRM(10,"black","orange"))
 ;
 I '$$DLVWEB^W4DLVCSR,'$$NOMOD(JB) D
 .D BTN("rbtmisc",$$^%W1DICT("MISC"),"Misc()",$$BTNPRM(10,"black","orange"))
 ;
 ;
 I $$DLVWEB^W4DLVCSR,'$$ORDINPROGRESS D
 .D BTN("rbtmyord",$$^%W1DICT("SHOWORDERS"),"OrdersList()",$$BTNPRM(10,"brown"))
 ;
 N MKBL S MKBL=$$GETP^%W1PRM("MLZR")
 D SETMKBL
 ;
 ;
 I $$CORR^W4PRM D
 .D BTN("rbtcomm",$$^%W1DICT("REMINDER"),"CallTo()",$$BTNPRM(14,"lightgreen","darkgreen"))
 ;
 I '$$MM^W4PRM,'$$ORDINPROGRESS,$G(MKBL),$$GET1^W4LEVPR(MKBL,"MTIP"),$$^W4DLVCSR=1,'$$MSDFROM D
 .N MYDVN S MYDVN=$$^W4MYDVN
 .I '$$MSDT^W4PRM Q
 .D BTN("rbtmsd",$$^%W1DICT("TOREST"),"ToRest('"_MKBL_"')",$$BTNPRM(10,"black","orange"))
 ;
 D BTNBACK
 ;
 W " </tr>",!
 W "</table>",!
 Q
 ;
 ;
BTNSRV ;
 I $G(CODE),$D(@$$^W4GL("W4LINKI")@(CODE)) D
 .D BTN("lastorders",$$^%W1DICT("CUSTLASTORDERS"),"CustLastOrders('"_CODE_"')",$$BTNPRM(10,"BLACK","lightblue"))
 ;
 D BTN("rbtfind",$$^%W1DICT("FINDORDER"),"FindOrder()",$$BTNPRM(10,"black","lightblue"))
 ;
 D BTN("rbtmyord",$$^%W1DICT("MYORDERS"),"MyOrders('1')",$$BTNPRM(10,"black","lightblue"))
 ;
 D BTN("rbtdayord",$$^%W1DICT("DAYORDERS"),"MyOrders('0')",$$BTNPRM(10,"black","lightblue"))
 ;
 I '$$NOFUTDAT^W3PRM D
 .D BTN("rbtmrord",$$^%W1DICT("TOMORROWORDERS"),"TomorrowOrders()",$$BTNPRM(10,"black","lightblue"))
 ;
 I $$LKWEEK^W4PRM D
 .D BTN("rbttaw",$$^%W1DICT("WEEKORDERS"),"WeekOrders()",$$BTNPRM(15,"black","lightblue"))
 ;
 I '$$^W4TABLET D BTN("rbtcourl",$$^%W1DICT("COURIERSLOCATION"),"CouriersLocation()",$$BTNPRM(10,"black","lightblue"))
 ;
 I $$^W4TABLET'=2 D BTNSEND
 ;
 I $$^W4MM,'$$AUTOFAX^W4PRM D
 .D BTN("rbtmv",$$^%W1DICT("MOVEORDER2REST"),"OrdersList()",$$BTNPRM(12,"blue"))
 ;
 I $$SNDDLVKTC^W4PRM D
 .D BTN("rbttaw",$$^%W1DICT("SENDORDERS2KITCHEN"),"SendOrders2Kitchen()",$$BTNPRM(15,"black","lightgreen"))
 .
 Q
 ;
 ;
BTNSEND ;
 D
 .D BTN("rbtsend",$$^%W1DICT("SENDORDERS"),"SendOrders()",$$BTNPRM(12,"black","yellow"))
 ;
 D BTN("rbttaw",$$^%W1DICT("TAKEAWAYORDERS"),"TakeAwayOrders()",$$BTNPRM(12,"black","yellow"))
 Q
 ;
 ;
BTNBACK ;
 D BTN("rbtback",$$^%W1DICT("BACK"),"Back2Menu()",$$BTNPRM(10,"white","red"))
 Q
 ;
ELPOS(STAM) ;
 Q $$GETP^%W1PRM("ELPOS")
 ;
TELEPHONE(STAM) ;
 I +$G(%ARG("CALLCENTER"))=.5 Q 1
 I $$DLVWEB^W4DLVCSR Q 1
 I $$TELEPHONE^W4PRM Q 1
 Q 0
 ;
CALLCENTER(STAM) ;
 I $G(%ARG("CALLCENTER")) Q %ARG("CALLCENTER")
 I $$GETP^%W1PRM("CALLCENTER") Q $$GETP^%W1PRM("CALLCENTER")
 Q $$CALLCENTER^W4PRM
 ;
 ;
SELCITY(RKV) ;
 N IRSEL S IRSEL=$$CITY^W3HZMST(JB)
 I IRSEL?.P,$G(NMB) S IRSEL=$$IR^W3L(NMB)
 I IRSEL?.P,'$D(FNDDLV) S IRSEL=$$CITYDEF^W3PRM
 S IRSEL=$$SPA^%L1FRM($TR(IRSEL,"-"," "))
 ;
 W "<select"
 W " name="""_RKV_""" id="""_RKV_""""
 W " tabindex="""_$$TABIND("CITY")_""""
 W " onChange=""SetCity(this.value);ChangeCity();"_$$LOADBT_""" "
 W " >",!
 ;
 W " <option>&nbsp;</option>",!
 ;
 I $$TAKEAWAY D
 .W " <option value='TAKEAWAY'"
 .   I $$TAW W " selected=""selected"""
 .W " >"_$$HDTAW_"</option>",!
 ;
 D SORTCITY
 N GLIR S GLIR=$$^W4MAIN("TMPIR")
 I $$CITYDEF^W3PRM'="" S @GLIR@(.7)=$$CITYDEF^W3PRM
 ;
 N N S N=.5 F  S N=$O(@GLIR@(N)) Q:N=""  D
 .N IR S IR=$G(^(N))
 .S IR=$$SPA^%L1FRM($TR(IR,"-"," "))
 .N IRI S IRI=IR I $$^%W1DIR="RTL" S IRI=$$H2U^%L1FRM(IR)
 .W "<option value='"_IRI_"'"
 .D
 ..I $$TAKEAWAY,$$TAW Q
 ..I $$ONLINE D
 ...I '$G(PRRG),$TR($$CITY^W3HZMST(JB,$S($G(PRRG)="R":$$^W3ORD,1:"^[$$^W3MAIN]TMPORD")),"-"," ")=$TR(IR,"-"," ") W " selected=""selected""" Q
 ...I '$D(W3MSDRG) I $G(PRRG),$TR($$IR^W3L(PRRG),"-"," ")=$TR(IR,"-"," ") W " selected=""selected"" " Q
 ...I $D(W3MSDRG) I $G(PRRG),$TR($$IR^W3R(PRRG),"-"," ")=$TR(IR,"-"," ") W " selected=""selected"" " Q
 ..;;S ^AA("IRSEL")=IRSEL
 ..I $$DLVCSR!$$TELEPHONE^W4PRM!$$MM^W4PRM D
 ...N IROK S IROK=0
 ...D
 ....I $L(IRSEL),IRSEL=IR S IROK=1 Q
 ....I $TR(IRSEL,"-"," ")=$TR(IR,"-"," ") S IROK=1 Q
 ....I $TR(IRSEL,"-"," ")["aia` lz",$TR(IR,"-"," ")["aia` lz",IRSEL'["oetv",IRSEL'["mexc",IR'["oetv",IR'["mexc" S IROK=1 Q
 ....I IRSEL="`""z",$TR(IR,"-"," ")["aia` lz" S IROK=1 Q
 ....I IRSEL="v""ly`x",$TR(IR,"-"," ")["oeivl oey`x" S IROK=1 Q
 ...I IROK W " selected=""selected""" 
 .
 .W " >"_IRI_"</option>",!
 ;
 W "</select>",!
 Q
 ;
 ;
LOADBT()
 I $$POLYGON^W4PRM Q "LoadBt('1')"
 Q ""
 ;
TAW(STAM) ;
 I $$TAKEAWAY^W3HZMST(JB) Q 1
 Q 0
 ;
NAME2COMP(CODE) ;
 I $$PWRLNK Q 0
 Q $$COMP^W3PRM
 ;
CUSTHIST(LK) ; 
 N A
 S A="<table dir="""_$$^%W1DIR_""" id=""tblhist""><tr>"
 S A=A_"<td>"_$$^%W1DICT("SHOWHISTORYFROMDATE")_"</td>"
 S A=A_"<td>"_$$^W4SELDAT($$^W4DZ,365,0,"dathist")_"</td>"
 S A=A_"<td>"_$$CUSTHISTSBM_"</td>"
 S A=A_"<td>"_$$CUSTHISTBACK_"</td>"
 S A=A_"</tr></table>"
 Q A
 ;
CUSTHISTSBM(STAM) ;
 N A,TXT,ONCLICK,STYLE,DOP,ID 
 S ID="custhistsbm"
 S TXT=$$^%W1DICT("SUBMIT")
 S ONCLICK="CustHistSbm()"
 S STYLE="color:green"
 S DOP=""
 S A=$$ROUNDTB^%W1JS(ID,$G(TXT),$G(ONCLICK),$G(STYLE),$G(DOP)) ;
 Q A
 ;
CUSTHISTBACK(STAM) ;
 N A,TXT,ONCLICK,STYLE,DOP,ID 
 S ID="custhistbck"
 S TXT=$$^%W1DICT("BACK")
 S ONCLICK="CustHistBack()"
 S STYLE="color:red"
 S DOP=""
 S A=$$ROUNDTB^%W1JS(ID,$G(TXT),$G(ONCLICK),$G(STYLE),$G(DOP)) ;
 Q A
 ;
COMP(CODE,GL) ;
 I $$PWRLNK Q $$ARG("COMP","H")
 I $$NAME2COMP(CODE) Q $$LKH^W4L(CODE,$G(GL))
 Q $$COMP^W4L(CODE)
 ;
HZMHPRM(STAM) ;
 Q $$HZMH^W3PRM
 ;
SHIFTSHAA(TOTIME) ;
 I TOTIME[":" S TOTIME=TOTIME*3600+($P(TOTIME,":",2)*60)
 S TOTIME=TOTIME+($$PLUSTIME^W4PRM*60)
 Q $$T^%L1TIME(TOTIME)
 ;
GLCITY(STAM) ;
 Q $$^W4GL("P1IR")
 ;
CITIESTABLE(STAM) ; 
 N N,I
 S N="" F I=1:1 S N=$O(@$$GLCITY@(N)) Q:N=""
 I $D(@$$GLCITY)>9,I<100 Q 1
 I $D(@$$GLCITY)>9,I>99 Q 2
 Q 0
 ;
TBLCITY ;
 N GL,A,I,N S GL=$$GLCITY,I=0
 W "<br>"
 ;
 W "<table id=""tblcity"" dir="""_$$^%W1DIR_""">",!
  W "<tr><td style=""color:red;cursor:pointer"" onClick=""CloseCity()"" >"
   W $$^%W1DICT("CLOSE")
  W "</td></tr>",!
  ;
  S N="" F  S N=$O(@GL@(N)) Q:N=""  D
  .S A=$G(^(N))
  .S I=I+1
  .W "<tr id=""ctr"_I_""" style=""cursor:pointer"" >"
  . W "<td id=""ct"_I_""" onClick=""ClickTblCity('"_I_"')"" >"
  .  W $$H2U^%L1FRM(A)
  . W "</td>",!
  .W "</tr>",!
 W "</table>",!
 Q
 ;
WDTBL(STAM) ;
 Q 94 
 ;
CHKTAW(TAW) ; 
 N ST
 S ST="&nbsp;&nbsp;"_$$HDTAW
 S ST=ST_"<input type=""checkbox"" id=""taw"" "
 S ST=ST_" tabindex="""_$$TABIND("taw")_""""
 I $G(TAW) S ST=ST_" checked=""checked"" "
 S ST=ST_$$ONKEYPRESS
 S ST=ST_"onClick=""ClickTaw()"" "
 S ST=ST_">"
 Q ST
 ;
SETADR(IND) ; 
 ;;S ^AA("W3ORDDET-SETADR","IND")=IND
 S IND=$$CNWEB^%L1FRM(IND)
 D PRS^%L1FRM(IND,"CITY~STREET~HOME~FLAT~FLOOR~ENTRANCE~MIKUD","~")
 I $G(HOME) S CITY=$TR(CITY,"1234567890","")
 D PUT^W3HZMST(JB,"CITY",CITY)
 ;;S STREET=$$INVH^%L1FRM(STREET)
 ;;S FLOOR=$$INVH^%L1FRM(FLOOR)
 I $G(HOME) S STREET=$TR(STREET,"1234567890","")
 D PUT^W3HZMST(JB,"STREET",STREET)
 D PUT^W3HZMST(JB,"HOME",HOME)
 D PUT^W3HZMST(JB,"FLAT",FLAT)
 D PUT^W3HZMST(JB,"FLOOR",FLOOR)
 D PUT^W3HZMST(JB,"ENTRANCE",ENTRANCE)
 D PUT^W3HZMST(JB,"MIKUD",MIKUD)
 Q 1
 ;
SETMKBL ; 
 N MYDVN S MYDVN=$$^W4MYDVN
 I $G(%ARG("MKBL")) S MKBL=%ARG("MKBL")
 I '$G(MKBL) S MKBL=$$GETP^%W1PRM("MKBL")
 I '$G(MKBL) S MKBL=$G(^[$$^W3MAIN]TMPMKBL(MYDVN))
 I $G(MKBL) D
 .D PUT^%W1PRM("MLZR",MKBL)
 .S ^[$$^W3MAIN]TMPMKBL(MYDVN)=MKBL
 Q 
 ;
NEWCUST(LKH) ; 
 I $G(LKH)="" Q 0
 N MSD S MSD=+$$GETP^%W1PRM("MSD") I 'MSD Q 0
 Q '$$FIRSTORD(LKH)
 ;
FIRSTORD(LKH) ;
 I $G(LKH)="" Q ""
 N MSD S MSD=+$$GETP^%W1PRM("MSD") I 'MSD Q ""
 Q $O(@$$^W4GL("W4LINKI")@(LKH,MSD,""))
 ;
LASTMKR(LKH) ; 
 I $G(LKH)="" Q "C"
 N MKR S MKR="C"
 I '$G(MSD) S MSD=+$$GETP^%W1PRM("MSD") I 'MSD Q "C"
 N N S N="" F  S N=$O(@$$^W4GL("W4LINKI")@(LKH,MSD,N),-1) Q:N=""  D  Q:MKR
 .S MKR=$$MKRDLV1^W4HZMST(N)
 Q MKR
 ;
LASTMKR1(LKH) ; 
 Q $$H2U^%L1FRM($$^W3MKR1($$LASTMKR(LKH)))
 ;
BDNOCH(STAM) ; 
 I $$HUZ Q 1
 I $$GETP^%W1PRM("HZM") Q 1
 I '$G(@$$^W4PRM@("BDNOCH"))!$D(@$$^W4TMPORD@(1)) Q 1 
 N MLZ S MLZ=$$GETP^%W1PRM("MLZR")
 I MLZ,$G(@$$^W4GL("FILE")@(MLZ,"CIO"))'="I" Q 0
 Q 1
 ;
NOCHNTM() ; 
 Q $$NOCHNTM^W4PRM 
 ;
 ;
TBLPHONE ; 
 N PADDING
 D OPTABLE
 ;
 I '$$KBVRT W "<tr><td>&nbsp;</td></tr>",!
 ;
 N WIDTH
 S WIDTH="30%"
 W "<tr>"
   D TDNAME
 W "</tr>",!
 ;
 W "<tr>"
  D TDCOMP
 W "</tr>",!
 ;
 W "<tr>"
  D TDTEL
 W "</tr>" 
 ;
 W "<tr>"
  D TDPELE
 W "</tr>" 
 ;
 I $$GETP^%W1PRM("TAW") G PHONECMNT
 ;
 W "<tr>",!
  D TDCITY
 W "</tr>",!
 ;
 W "<tr>"
  D TDSTREET
 W "</tr>",!
 ;
 
 W "<tr>"
  D TDHOME
 W "</tr>",!
 ;
 W "<tr>"
  D TDFLAT
 W "</tr>",!
 ;
 W "<tr>"
  D TDENTRANCE
 W "</tr>",!
 ;
 W "<tr>" 
  D TD W $$ZW_$$^%W1DICT("FLOOR") D TDE
  W "<td >" D INP("FLOOR",50,6,$$^%W1DIR) D TDE
 W "</tr>",!
 ;
PHONECMNT W "<tr>",!
   D TDCMNT
  W "</tr>",!
  ;
  W "<tr>",!
     D TDCMNTIN
   W "</tr>",!
  ;
  I $$ELPOS,$$MSLSD^W4PRM D
  .W "<tr>"
  . D TDGUEST
  . D TDTZ
  .W "</tr>",!
  ;
  I $$NOFUTDAT^W3PRM,'$$NOMOD(JB) D
  .D DAT ; --- LO MAZIG
  .N A S A=$$FILLTM(TODAT)
  ;
  I '$$NOFUTDAT^W3PRM D
  .W "<tr>"
  . D TDDAT
  .W "</tr>",!
  ;
  W "<tr>" 
   D TDSHAA
  W "</tr>",!
  ;
  I $$ADSHAA^W4PRM D
  . W "<tr>"
  .  D TD W $$^%W1DICT("ADSHAA") D TDE
  .  D TD D ADSHAA D TDE
  . W "</tr>",! 
  ;
  W "<tr>"
   D TDHRA
  W "</tr>",!
  ;
  I $$DLVCSR D
  .W "<tr><td colspan=""2""><hr></td></tr>",!
  .
  .W "<tr>"
  . D TDHZMLAK
  .W "</tr>",! 
  .
  .W "<tr>"
  . D TDISHURIM
  .W "</tr>",!
  .
  .W "<tr>",!
  . D TDEMAIL
  .W "</tr>",!
 ;
 I '$$KBVRT W "<tr><td>&nbsp;</td></tr>",!
 W "</table>",! 
 ; 
 D ORDTOT 
 D DIVBUT 
 Q 
 ;
GLMKR() ;
 I $$MKRDLV^W4PRM=2 Q $$^W4GL("W3MKR1")
 Q $$^W4GL("W3MKR")
 ;
SETLKH ;
 D PUT^%W1PRM("ELPOS",1)
 N COMP S COMP=$$GETPWR("COMP","H")
 N NMB S NMB=$$ARG("NMB")
 I 'NMB,$G(CODE) S NMB=CODE
 I 'NMB,$G(%ARG("LKH")) S NMB=$G(%ARG("LKH"))
 N NAME S NAME=$G(MAZMIN)
 I $G(@$$^W4GL("W3PRM")@("COMP")),COMP'?.P S NAME=COMP
 I 'NMB Q
 I NAME="" Q
 I $G(@$$^W4GL("W3PRM")@("COMP")),COMP?.P,NMB,$$LKH^W4L(NMB)'?.P Q
 ; 
 S PRM="TELB="_NMB_"<>LKH="_NAME_"<>COMP="_COMP_"<>IR="_$$GETPWR(NMB,"CITY","H")_"<>"
 S PRM=PRM_"BAIT="_$$GETPWR(NMB,"HOME")_"<>FLAT="_$$GETPWR(NMB,"FLAT")_"<>KTV="_$$GETPWR(NMB,"STREET","H")_"<>"
 S PRM=PRM_"KOMA="_$$GETPWR(NMB,"FLOOR","H")_"<>EMAIL="_$$GETPWR(NMB,"EMAIL")_"<>"
 S PRM=PRM_"TZ="_$$GETPWR(NMB,"TZ")
 ;;S ^AA("W3ORDDET-SETLKH","PRM")=PRM
 D PUT2^W4L(NMB,PRM)
 Q
 ;
GETPWR(LK,RKV,HB)
 N VL S VL=$$ARG(RKV,$G(HB))
 I VL="" S VL=$$GETVL(LK,RKV)
 Q VL
 ;
ARG(RKV,HB) ;
 S RKV=$G(%ARG(RKV))
 I $G(HB)="H" S RKV=$$HB(RKV)
 Q $$SPA^%L1FRM(RKV)
 ;
HUZ() ;
 Q $$^W4HUZ
 ;
HB(TX) ; 
 Q $$HB^W3SETHD(TX)
 ;
KBVRT() ; 
 Q $$KBVRT^W4PRM
 ;
DIFTIME(PRM) ; 
 I '$$PAPJ^W4PRM,'$G(@$$^W4PRM@("BDMINTIM")) Q 1
 N DAT,SHAA,DATCB,SHAACB
 S DAT=$P(PRM,";") 
 S SHAA=$P(PRM,";",2) 
 ;;S ^AA("W3ORDDET-DIFTIME","DAT")=DAT
 ;;S ^AA("W3ORDDET-DIFTIME","SHAA")=SHAA
 N MIN S MIN=$G(@$$^W4PRM@("TIMEHZ"))
 I $$TAKEAWAY^W3HZMST(JB) Q 1  ;S MIN=MIN-$G(@$$^W4PRM@("TIMETM"))
 S DATCB=$$DATCB^W3HZMST(JB)
 I 'DATCB S DATCB=$ZD($H,"DD.MM.YY  24:60")
 S SHAACB=$P(DATCB,"  ",2) 
 S DATCB=$P(DATCB,"  ") 
 I $$DIF^%L1TIME(DAT_" "_SHAA,DATCB_" "_SHAACB)<(MIN-2) Q "MIN" 
 Q 1
 ;
GGLSTRT() ; 
 Q $G(@$$^W4PRM@("GGLSTRT"))&($$GETP^%W1PRM("HZM")<1) 
 ;
SETPROTTM(PRM) ; 
 N (JB,PRM)
 S HZ=$P(PRM,"~")
 S DATOLD=$P(PRM,"~",2) 
 S DATNEW=$P(PRM,"~",3) 
 S TIMOLD=$P(PRM,"~",4)
 S TIMNEW=$P(PRM,"~",5)
 S WHO=$$INVH^%L1FRM($P(PRM,"~",6))
 D SETPROT^W4CHNTIM(HZ,DATOLD,TIMOLD,DATNEW,TIMNEW,WHO)
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

