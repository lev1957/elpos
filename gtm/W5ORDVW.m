W5ORDVW(PC) ; [ 06.10.18 11:51 ] [ 30.09.18 19:07 ] [ 28.09.18 12:04 ] 
 ; PC = 1 - SHOW FROM CUSTOMER ORDER
 ; PC = 1.5 - SHOW FROM CUSTOMER ORDER (COMPRESS VIEW)
 ;----------------------------------------------------------------------------
 N (%ARG,JB,PC,%REM,COMPRVIEW)
 K @$$^W3TMPORD@(JB,"BACK")
 S JB0=JB
 S PR800=$$GET^%W1PRM("PR800")
 D KILL^%W3DEB("W5ORDVW")
 D PUT^%W3DEB("W5ORDVW","PC=PC & ARG=[%ARG")
 ;
 S MSD=$$GET^%W1PRM("MSD")
 ;
 S CODE=$$GET^%W1PRM("CODE")
 I CODE["!" S CODE=$P(CODE,"!")
 I 'CODE S CODE=""
 ;
 D PUT^%W3DEB("W5ORDVW","MSD=MSD")
 I 'MSD Q
 D GL
 S (MEDAT,ADDAT,ORD)=""
 ;
 D PUT^%W3DEB("W5ORDVW","CODE=CODE")
 ;
 ;;I '$$CLOSE^W3HZMST(JB),'$$MKR^W3HZMST(JB) D
 .I '$$^W3HZMH(JB) D
 ..S $P(@$$^W3TMPORD@(JB),"~",38)=$$AHUZ^W3HZTFR
 ..S $P(@$$^W3TMPORD@(JB),"~",8)=$J($$AHUZ^W3HZMST(JB)*$$TOTORD("D")*.01,2,2)
 ..S $P(@$$^W3TMPORD@(JB),"~",11)=$$TSHL^W3HZMST(JB)
 .S $P(@$$^W3TMPORD@(JB),"~",51)=14
 .Q
 ;
 S WDTB="90%"
 ;
 D W("<div align=""center"" >")
 ;
 W "<br />",!
  D HDMSD(MSD)
 W "<br />",!
 ;
 I 'PC D
 .D TOPAY
 .D W("<br />")
 .D BTNSHOWORD1
 .D BTNSHOWORD2
 ;
 I PC D SHOWORD
 ;
 D PAYMENTS
 ;
 D W("<br />")
 D BUTTONS
 ;
 Q
 ;
 ;
TOPAY ;
 D W("<table dir="""_$$^%W1DIR_""" width="""_WDTB_""" class=""tbround"">")
  D W("<tr>")
   D W("<td>")
     D W($$^%W1DICT("TOTORD"))
   D W("</td>")
   D W("<td style=""color:green"">")
    D W($J($$TOTORD^W3HZMST(JB),2,2))
   D W("</td>")
  D W("</tr>")
  ;
  D W("<tr>")
   D W("<td >")
     D W($$^%W1DICT("DISC",$$AHUZ^W3HZMST(JB)))
   D W("</td>")
   D W("<td style=""color:red"">")
    D W($J($$HNH^W3HZMST(JB),2,2))
   D W("</td>")
  D W("</tr>")
  ;
  D W("<tr>")
   D W("<td>")
     D W($$^%W1DICT("DLVPAY"))
   D W("</td>")
   D W("<td style=""color:green"">")
    D W($J($$DMSHMSD^W3HZMST(JB),2,2))
   D W("</td>")
  D W("</tr>")
  ;
  D W("<tr>")
   N FSZ S FSZ=24 I $$^W4SIMUL S FSZ=16
   D W("<td style=""font-size:"_$$^W3FSZ(FSZ)_""" >")
    D W($$^%W1DICT("TOPAY"))
   D W("</td>")
   D W("<td style=""color:darkblue;font-weight:bold"">")
    D W($J($$TSHL^W3HZMST(JB),2,2))
   D W("</td>")
  D W("</tr>")
  ;
 D W("</table>")
 Q
 ;
 ;
BTNSHOWORD1 ;
 Q
 ;
BTNSHOWORD2
 Q
 ;
SHOWORD ;
 D VWHD
 D W("<br>")
 ;
 S HZMH=$$^W3HZMH(+$$HZ)
 ;
 D W("<div align=""center"">")
 ;
 D W("<br>")
 ;
 D VWORD
 Q
 ;
 ;
BUTTONS
 D W("<div id=""divbut"" align=""center"" >")
 D W("<table dir="""_$$^%W1DIR_""">")
 D W(" <tr>")
  D W(" <td>")
  D W("  <input type=""button"" name=""update"" id=""updid"" ")
  D W("   onClick=""Back2Ord()"" style=""color:red"" ")
  D W("   value="""_$$^%W1DICT("BACK")_""" ")
  D W("  />")
  D W(" </td>")
  D W(" <td width=""10%"">&nbsp;</td>")
  D W(" <td>")
  D W("  <input type=""button"" name=""subm"" id=""submid"" ")
  D W("    style=""color:green"" ")
  D W("    value="""_$$^%W1DICT("SUBMIT")_"""")
         D W($$CLICKPC1_" />")
  D W(" </td>")
 D W(" </tr>")
 D W("</table>")
 D W("</div>")
 Q
 ;
CLICKPC1(STAM) ;
 Q " onClick=""SaveOrd('TblOrdVw','"_$S($D(@GL@(JB,"NOCODE")):"",1:$G(CODE))_"')"""
 ;
CDA(A) ;
 Q $$CDA^W3ORDVW($G(A))
 ;
CDC(A) ;
 Q $$CDC^W3ORDVW($G(A))
 ;
CDH(A) ;
 Q $$CDH^W3ORDVW($G(A))
 ;
CD(A) ;
 Q $$CD^W3ORDVW($G(A))
 ;
NAM(A) ;
 Q $$NAM^W3ORDVW($G(A))
 ;
MH(A) ;
 Q $$MH^W3ORDVW($G(A))
 ;
QN(A) ;
 Q $$QN^W3ORDVW($G(A))
 ;
QNR(A) ;
 Q $$QNR^W3ORDVW($G(A))
 ;
QNPIZZA(A) ;
 Q $$QNR^W3ORDVW($G(A))
 ;
SUM(A) Q $$SUM^W3ORDVW($G(A))
 ;
TOT(STAM) ;
 Q $$TOT^W3ORDVW
 ;
TOTORD(PRM) ;
 Q $$TOTORD^W4GETSUM(JB,$G(PRM))
 ;
FIRSTNAME(STAM) ;
 Q $$FIRSTNAME^W3ORDVW
 ;
LASTNAME(STAM) ;
 Q $$LASTNAME^W3ORDVW
 ;
NMTD(SH) ;
 Q "QN"_SH
 ;
NMTDI(SH) ;
 Q "QNID"_SH
 ;
SHOWTS(HZ,GL) ;
 I '$D(GL) D GL
 N JB S JB=HZ
 I $$^W3HZMH(HZ) Q $$^%W1DICT("HZMH")
 Q $$^W3SHOWTS($$CODTS^W3HZMST(HZ,GL))
 ;
 ;
TERM ;
 D TERM^W3ORDVW
 Q
 ;
TDHR ;
 D W("<tr>")
 N J F J=1:1:CC D W("<td><hr></td>")
 D W("</tr>")
 Q
 ;
CMTD ;
 D W("   <td id=""cmtd"_I_""" class=""hdgr"" style=""font-size:"_$$^W3FSZ_";text-align:center"" >&nbsp;")
    I PC<2,'$G(W3FAXHTM) D
       .D W("<input type=""text"" value="""_$$H2U^%L1FRM($$CMST^W3HZMST(JB,I,GL))_"""")
       .D W(" id=""CM"_I_""" name=""CM"_I_""" class=""vwcmnt"" size=""32"" maxlength=""36"" >&nbsp;")
       .S ^[$$^W3MAIN]TMPORD(JB,I,"CM")=""
    I PC>1.9!$G(W3FAXHTM) D
       .W $$H2U^%L1FRM($$CMST^W3HZMST(JB,I,GL))
 D W("   </td>")
 Q
 ;
HDMSD(MSD) ;
 I '$D(WDTB) S WDTB="90%"
 D W("<table width="""_WDTB_""" id=""TblHeadMsd"" name=""TblHeadMsd"" class=""hdmsd"" dir="""_$$^%W1DIR_""">")
 D W("<tr>")
   D W("<td >"_$$NAME^W3MSD(MSD)_"</td>")
 D W("</tr>")
 D W("</table>")
 Q
 ;
TRPM(VT,ID,NM)
 D W(" <tr>")
 ;;D W("   <td id="""_ID_"id"" class=""bgbtn1"" >")
 D W("   <td id="""_ID_"id"" >")
 D W("    <label id=""lbnm"_ID_""" for="""_ID_""" style=""cursor:pointer"">"_$$^%W1DICT(NM)_"</label>")
 D W("   </td>")
 D RADIOPM(VT,ID)
 D W(" </tr>")
 Q
 ;
CHECKED(VT) ;
 Q $S($$CODTS^W3HZMST(JB)=VT:" checked=""checked""",1:"")
 ;
RADIOPM(VT,ID)
 D W("   <td align=""center"" valign=""center"" >")
 D W("     <input type=""radio"" class=""radiovw"" id="""_ID_""" ")
    D W(" name=""payment"" ")
    D W($$CHECKED(VT)_" onClick=""SubmPay('"_ID_"')"" />")
    ;
    D W(" <label id=""lb"_ID_""" for="""_ID_""" class=""bgradio"" style=""cursor:pointer""></label>")
 D W("   </td>")
 Q
 ;
PAYMENTS ;
 S HZMH=$$^W3HZMH(+$$HZ)
 ;
 D W("<div align=""center"">")
 ;
 N MAXSPAN S MAXSPAN=2
 ;
 D W("<table name=""TblVw"" class=""tbround"" cellspacing="""_$$KF^W3CSM(20)_""" style=""padding:"_$$KF^W3CSM(30)_"px"" dir="""_$$^%W1DIR_""" width="""_WDTB_""" border=""0"" >")
 D W(" <tr>")
  D W("  <td ")
   D W(" colspan="_MAXSPAN)
   D W(" style=""font-size:"_$$^W3FSZ(14)_";text-align:center;color:brown"">")
    D W($$^%W1DICT("CHOICEPAYMENT"))
    D W("   <br><span style=""color:"_$$FGENCR^W3CSS_";font-size:"_$$^W3FSZ(11)_";"_$$FONTFM^W3CSS_""">")
           D W($$^%W1DICT("ALLPAYDATAENCRYPTED"))
    D W("       </span>")
  D W("  </td>")
 D W("</tr>")
 ;
 I '$$NOCASH D TRPM(1,"cash","CASH")
 ;
 I '$$NOCHECK D TRPM(2,"check","CHECK")
 ;
 D TRPM(3,"crcard","CRCARD")
 ;
 ;;I $$CIBUS D TRPM(5,"cibus","CIBUS")
 ;
 ;;I $$COUPONPHONE D TRPM(6,"couponphone","COUPONPHONE")
 ;
 ;;I $$TENBIS D TRPM(7,"tenbis","TENBIS")
 ;
 I '$$NOASR^W3PRM,$$ISCR^W3L(CODE)!$$ISCR^W3L(CODE,$$GLL^W3L),'$$MKRZAR D
 .D TRPM(4,"credit","CREDIT")
 ;
 D TRPM(9,"picul","PICUL")
 ;
 D W(" <tr><td colspan="""_MAXSPAN_""" id=""paymcomment""></td></tr>")
 D W(" <tr><td colspan="""_MAXSPAN_""" ></td></tr>")
 ;
 D W(" <tr id=""divca"" ")
 D W("  <td colspan="""_MAXSPAN_""" >")
  ;W "<br>",!
  D W("<table class=""tbround"" width="""_WDTB_""" border=""0"" dir="""_$$^%W1DIR_""" >")
   D LINE
   ;
   D W("<tr>")
   D W(" <td >&nbsp;<span id=""caidhd"" style=""color:lightgrey"">"_$$^%W1DICT("CREDITCARDNUMBER")_" : </span></td>")
    D W("<td><input type=""text"" id=""caid"" disabled=""disabled"" size=""22"" maxlength=""19"" />&nbsp;")
   D W(" </td>")
   D W("</tr>")
   ;
   D W("<tr>")
   D W(" <td >&nbsp;<span id=""cacvvhd"" style=""color:lightgrey"">"_$$^%W1DICT("CVV")_" : </span></td>")
    D W("<td><input type=""text"" id=""cacvv"" disabled=""disabled"" size=""3"" maxlength=""3"" />&nbsp;")
   D W(" </td>")
   D W("</tr>")
   ;
   D W("<tr>")
   D W(" <td>&nbsp;<span id=""catzhd"" style=""color:lightgrey"">"_$$^%W1DICT("IDNUMBER")_" : </span></td>")
   D W(" <td><input type=""text"" id=""catz"" disabled=""disabled"" size=""12"" maxlength=""9"" />&nbsp;")
   D W(" </td>")
   D W("</tr>")
   ;
   D W("<tr>")
   D W(" <td>&nbsp;<span id=""mmyyhd"" style=""color:lightgrey"">"_$$^%W1DICT("UNTILMMYY")_" : </span></td><td>")
    D SELMMYY
   D W(" </td>")
   D W("</tr>")
   ;
   D LINE
  D W("</table>")
  D W("</td>")
  D W("</tr>")
 ;
 ;;I $$CIBUS D
 .D W(" <tr id=""divcib"" style=""visibility:collapse"">")
 .D W("  <td colspan="""_MAXSPAN_""" >")
 .D W("   <table dir=""RTL"" class=""tbround"" ><tr>")
 . D W("   <td>"_$$^%W1DICT("COMPANYNUMBER")_" : ")
 .  D W("   <input type=""text"" id=""cibcompany"" size=""5"" maxlength=""5"" />")
 .    D W("&nbsp;")
 .  D W("  </td>")
 .  D W("  <td>&nbsp;"_$$^%W1DICT("CARDNUMBER")_" : ")
 .  D W("   <input type=""text"" size=""16"" maxlength=""16"" id=""cibcard"" /> ")
 .  D W("  </td>")
 . D W("  </tr>")
 . D LINE
  D W("</table>")
 .D W("  </td>")
 .D W(" </tr>")
 ;
 D LINE
 D W("</table>")
 D W("</div>")
 Q
 ;
TEL(MSD) ;
 Q $$TEL^W3ORDVW($G(MSD))
 ;
SETPAYM(PARM) ;
 D SETPAYM^W3ORDVW($G(PARM))
 Q
 ;
PUTCODTS(SUGT) ;
 I $$CLOSE^W3HZMST(JB) Q
 S $P(^[$$^W3MAIN]TMPORD(JB),"~",21)=SUGT
 Q
 ;
SETCIBUS(PRMCIB) ;
 D SETCIBUS^W3ORDVW($G(PRMCIB))
 Q
 ;
SETTENBIS(PRMTNB) ;
 D SETTENBIS^W3ORDVW($G(PRMTNB))
 Q
 ;
SETCREDIT(PRMCRED) ;
 D SETCREDIT^W3ORDVW($G(PRMCRED))
 Q
 ;
W(TXT)
 W TXT,!
 Q
 ;
CIBUS(STAM) ;
 Q $$CIBUS^W3ORDVW
 ;
CIBDETAILS(HZ) ;
 Q $$CIBDETAILS^W3ORDVW($G(HZ))
 ;
COUPONPHONE(STAM) ;
 Q $$COUPONPHONE^W3ORDVW
 ;
TENBIS(STAM) ;
 Q $$TENBIS^W3ORDVW
 ;
TNBDETAILS(HZ) ;
 Q $$TNBDETAILS^W3ORDVW($G(HZ))
 ;
CREDDETAILS(HZ) ;
 Q $$CREDDETAILS^W3ORDVW($G(HZ))
 ;
REM(STAM) S REM=$$GET^%W1PRM("REM")
 I REM["UNDEF" S REM="UNKNOWN"
 Q REM
GL ;
 S GL="^[$$^W3MAIN]TMPORD"
 Q
 ;
SELMMYY ;
 N W5ORDVW S W5ORDVW=""
 D SELMMYY^W3ORDVW
 Q
 ;
HZ(STAM) ;
 I $G(W3ORDLS) Q +W3ORDLS
 Q +JB
 ;
MKRZAR(STAM) ;
 Q $$MKRZAR^W3ORDVW
 ;
NOCASH(STAM) ;
 Q $$NOCASH^W3ORDVW
 ;
NOCHECK(STAM) ;
 Q $$NOCHECK^W3ORDVW
 ;
PIC(CD) ;
 S W3GETPIC("MSD")=MSD
 D W("<td align=""center""><img src="""_$$PICTURE^W3HZPRTN(CD,"pic")_""" width=""100"" height=""67"" onMouseOver=""openPic1('"_CD_"','"_MSD_"')"" onMouseOut=""closePic1()"" >")
 Q
 ;
 ;
VWHD ;
 N PRM S PRM="VW"
 W "<div align=""center"" >",!
 ;
 D OPTABLE
 W " id=""tbordhd"" "
 W " >",!
 S W3ORDHD("SPANSTYLE")="color:darkblue"
 W "<tr>",!
 D
 .N WIDTH S WIDTH="50%"
 .D CODE^W3ORDHD
 D NMB^W3ORDHD
 W "</tr>",!
 ;
 W "<tr>",!
 D PELE^W3ORDHD
 D NAME^W3ORDHD
 W "</tr>",!
 ;
 W "<tr>",!
  D COMPANY^W3ORDHD
 W "</tr>",!
 ;
 W "</table>"
 W "<br />",!
 ;
 ;
 D OPTABLE
 W " >",!
 W "<tr>"
 D ADDRESS^W3ORDHD
 W "</tr>",!
 ;
 W "<tr>"
 D ENTRANCE^W3ORDHD
 D FLOOR^W3ORDHD
 W "</tr>",!
 ;
 W "<tr>",!
  D
  .N SPAN S SPAN=2
  .D COMMENT^W3ORDHD
 W "</tr>",!
 W "</table>",!
 ;
 W "<br />",!
 D OPTABLE
 W " >",!
 W "<tr>"
  S %W1DAT("ALIGN")=$S($$^%W1DIR="LTR":"left",1:"right")
  S %W1DAT("TXT")=$$^%W1DICT("ORDEREDTO")
  D DAT^W3ORDHD
  D
  .N ALIGN S ALIGN=$S($$^%W1DIR="LTR":"left",1:"right")
  .D SHAA^W3ORDHD
 W "</tr>",!
 ;
 W "<tr>",!
  W "<td>&nbsp;</td>",!
 W "</tr>",!
 ;
 ;;D W("<tr>")
 ;;D W("   <td colspan=""2"">")
 ;;  D W("    "_$$^%W1DICT("COMPRESSVIEW")_"&nbsp;")
 ;; D
   .N V S V=" "
   .I PC=1.5 S V="V"
   .D W("<input type=""checkbox"" name=""comprview"" id=""comprview"" ")
   .D W("onClick=""ComprView("_JB0_",this)"" ")
   .D W($S(PC=1.5:"checked=""checked""",1:"")_" />")
   .D W("&nbsp;&nbsp;<span class=""lbtxt"">"_V_"</span>")
 ;;D W("   </td>")
 ;;D W("  </tr>")
 D LINE
 W "</table>",!
 W "</div>",!
 Q
 ;
OPTABLE ;
 W "<table width="""_WDTB_""" border=""0"" dir="""_$$^%W1DIR_""""
 W " class=""tbround"" "
 Q
 ;
VWORD ;
 D W("<table width="""_WDTB_""" cellspacing=""0"" class=""vw"" border=""1"" rules=""cols"" dir="""_$$^%W1DIR_""" id=""TblOrdVw"" name=""TblOrdVw"" >")
 D W(" <tr class=""hdvw"" style=""font-size:"_$$^W3FSZ(12)_""">")
 S CC=0
 ;
 S CC=CC+1 D W("  <th style=""width:50%"">"_$$^%W1DICT("ITEMNAME")_"</th>")
 S CC=CC+1 D W("  <th>"_$$^%W1DICT("PRICE")_"</th>")
 S CC=CC+1 D W("  <th>"_$$^%W1DICT("QUANT")_"</th>")
 S CC=CC+1 D W("  <th>"_$$^%W1DICT("SUM")_"</th>")
 D W(" </tr>")
 D TDHR
 ;
 W ! N PRTR S PRTR=0,PR0=1,CD0=""
 N I F I=1:1 Q:'$D(@$$^W3TMPORD@(JB,I))  D
 .N A S A=$G(^(I))
 .I $P(A,"~")=0 D  S PR0=1 ; ---------------------- PRITIM
 ..I PRTR D TDHR
 ..S PRTR=1
 ..
 ..S CD0=$$CD(A)
 ..I CD0=$$HZMH^W3PRM!(CD0=$$HZMH2^W3PRM) D
 ...D W("<tr id=""LV0"_I_""" name=""LV0"_I_""" style=""background-color:96ce98;color:black"" >")
 ..I CD0'=$$HZMH^W3PRM,CD0'=$$HZMH2^W3PRM D
 ...D W("<tr id=""LV0"_I_""" name=""LV0"_I_""" class=""vw0"">")
 ..N NAM
 ..S NAM=$$NAM(A)
 ..D W("   <td style='font-size:"_$$^W3FSZ_"'>&nbsp;"_NAM_"</td>")
 ..
 ..N MH S MH=$$MH(A)
 ..D W("   <td align=""center"">&nbsp;"_MH_"</td>")
 ..
 ..D W("   <td align=""center"">&nbsp;"_$$QN(A)_"</td>")
 ..
 ..D W("   <td align=""center"">&nbsp;"_$$SUM(A)_"</td>")
 ..
 ..D W("</tr>")
 .
 .I $P(A,"~")=1 D  ; --------------------------- TOSAFOT
 ..I $$CDA(A) Q  ; !$$CDC(A)!$$CDH(A) Q
 ..
 ..I PC=1.5,'$G(W3FAXHTM),'$$^W3HZMH($$HZ) D  S PR0=0 Q  ; -- COMPRESS ADDONS
 ...Q:'PR0
 ...N MHADD,A1 S MHADD=0
 ...N I1 F I1=I:1 Q:'$D(@$$^W3TMPORD@(JB,I1))  S A1=$G(^(I1)) Q:'$P(A1,"~")  D
 ....S MHADD=MHADD+($P(A1,"~",4)*$P(A1,"~",5))
 ...Q:'MHADD
 ...D W("  <tr class=""vw1"" id=""ADD"_I_""" name=""ADD"_I_""" >")
 ...D W("   <td>"_$$^%W1DICT("ADDITIONS")_"</td>")
 ...N ST S ST="   <td dir=""LTR"" align=""center"""
 ...I MHADD S ST=ST_" style=""color:black"""
 ...S ST=ST_">&nbsp;&nbsp;"_$J(MHADD,5,2)_"&nbsp;</td>"
 ...D W(ST)
 ...D W("   <td>&nbsp;</td>")
 ...N ST S ST="   <td dir=""LTR"" align=""center"""
 ...I MHADD S ST=ST_" style=""color:black"""
 ...S ST=ST_">&nbsp;&nbsp;"_$J(MHADD,5,2)_"&nbsp;</td>"
 ...D W(ST)
 ..
 ..; ----------------------------- FULL VIEW ----------
 ..I '$$MH(A),$$^W3HZMH($$HZ),$G(COMPRVIEW) Q
 ..
 ..D W("  <tr class=""vw1"" id=""LV1"_I_""" name=""LV1"_I_""" >")
 ..D W("   <td")
 .. I $$CDC(A) D W(" class=""hdgr"" style=""font-size:"_$$^W3FSZ(12)_""" ")
 ..D W(">")
 ..D W("&nbsp;&nbsp;&nbsp;&nbsp;"_$$NAM(A)_"</td>")
 ..
 ..N ST S ST="   <td dir=""LTR"" style=""text-align:center"
 ..N MH S MH=$$MH(A)
 ..I MH S ST=ST_";color:black"
 ..S ST=ST_""""
 ..S ST=ST_">&nbsp;"_$S($$CDC(A)!$$CDH(A):"&nbsp;",1:MH)_"</td>"
 ..D W(ST)
 ..
 ..S ST="   <td dir=""LTR"" style=""text-align:center"">&nbsp;"
 ..S ST=ST_$S($$CDC(A)!$$CDH(A):"&nbsp;",$$QN(A)["+":$$QNPIZZA(A),1:$$QN(A))
 ..S ST=ST_"</td>"
 ..D W(ST)
 ..
 ..S ST="   <td dir=""LTR"" style=""text-align:center"">&nbsp;"
 ..N SUM S SUM=$$SUM(A)
 ..N ST1 S ST1=SUM
 ..I SUM S ST1="<span color=""black"">"_SUM_"</span>"
 ..S ST=ST_$S($$CDC(A)!$$CDH(A):"&nbsp;",1:ST1)_"</td>"
 ..D W(ST)
 ..D W("  </tr>")
 W !
 I PRTR D TDHR
 ;
 D W("<tr>")
  N AHUZ S AHUZ=$$AHUZ^W3HZTFR
  D W(" <td><span style='font-size:"_$$^W3FSZ_"'>&nbsp;"_$$^%W1DICT("DLVPAY")_"</span></td>")
  D W(" <td>&nbsp;</td><td>&nbsp;</td><td align=""center""><span>"_$J($$DMSH^W3HZMST(JB),2,2)_"</span></td>")
 D W("</tr>")
 ;
 D W("<tr>")
  I AHUZ D
  .D W(" <td><span style='font-size:"_$$^W3FSZ_";color:red'>&nbsp;"_$$^%W1DICT("DISCOUNT",+AHUZ)_"</span></td>")
  .D W(" <td>&nbsp;</td><td>&nbsp;</td><td style=""color:red;text-align:center"" dir=""LTR"">"_$J(-$$TOTORD("D")*AHUZ*.01,4,2)_"</td>")
  ;
  I 'AHUZ,$$HNH^W3HZMST(JB) D
  .D W(" <td><span style='font-size:"_$$^W3FSZ_";color:red'>&nbsp;"_$$^%W1DICT("DISCOUNT")_"</span></td>")
  .D W(" <td>&nbsp;</td><td>&nbsp;</td><td style=""color:red;text-align:center"" dir=""LTR"">"_$J($$HNH^W3HZMST(JB),2,2)_"</td>")
  ;
 D W("</tr>")
 ;
 I PRTR D TDHR
 ;
 D W("<tr>")
  D W("<td>&nbsp;</td>")
  D W("<td>&nbsp;</td>")
  D W("<td>&nbsp;</td>")
  D W("<td style=""font-size:"_$$^W3FSZ_";text-align:center;color:darkblue;font-weight:bold"">"_$$TOT_"</td>")
 D W("</tr>")
 ;
 D W("</table>")
 Q
 ;
LINE ;
 D W("<tr>")
 D W(" <td></td>")
 D W("<tr>")
 Q
 ;
CMHD ;
 D W("<table class=""tbround"" width="""_WDTB_""" id=""TbCmHd"" dir="""_$$^%W1DIR_""" >")
 D W(" <tr>")
 D W("  <td>"_$$^%W1DICT("COMMENT2ORDER")_":")
  D W("  <input type=""text"" value="""_$$H2U^%L1FRM($$CMHD^W3HZMST(+$$HZ))_"""")
  D W("  id=""CMHD"" name=""CMHD"" size=""26"" />")
 D W("  </td>")
 D W("  </tr>")
 D LINE
 D W("</table>")
 D W("<br />")
 Q
 ;
INIT ;
 D ^%W1ARG,^W3CSS D KILL^%W1PRM("W5ORDDT")
 N VL S VL=$$TOTORD^W4GETSUM(JB)
 S VL=VL+$$DMSHMSD^W3HZMST(JB)-$$HNH^W3HZMST(JB)
 ;
 D PUT^W3HZMST(JB,"TSHL",VL)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
