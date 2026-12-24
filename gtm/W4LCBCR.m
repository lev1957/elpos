W4LCBCR ; [ 24.11.26 09:54 ] [ 05.11.26 12:30 ] [ 29.01.26 12:43 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S (STRING,LKH)=$$LK^W4LHB($G(%ARG("LKH")))
 ;
 D PUT^%W3DEB("W4LCBCR","ARG=[%ARG")
 ;
 I $$^W4NOBACK S %ARG("SHOW")=1
 ;
 S CODDOC=$$CODDOC($$NOM)
 S NOM=+$$NOM
 I NOM,$L(CODDOC) S (STRING,LKH)=$$LK^W4STRING(CODDOC,NOM)
 ;
 D ^W4MDPPC
 I $G(%ARG("DEL")) D PUT^%W1PRM("MKRYD",NOM_"CB")
 ;
 I NOM,$$HMK(NOM),$G(PRINT),$$PRINT,$G(%ARG("DEL")) D  Q  ; -- BITUL LE MADP KUPA
 .K %ARG("PRINT")
 .D PUT^%W1PRM("MKRYD","DELCB")
 .S A=$$^W4PCCB(NOM)
 ;
 D GLCBHB^W4CBHB
 ;
 D KOTCB(LKH)
 ;
 D DAF1
 ;
 I '$$HMK($$NOM) D
 .W "<br><br>",!
 .I $D(@GLCBHB@(NOM))>9 D
 ..W "<div dir="""_$$^%W1DIR_""" style=""font-weight:bold;"_$$FONTFM^W3CSS_""" >"
 ..W $$^%W1DICT("PAIDINVOICES")_" : "
 ..N N S N="" F  S N=$O(@GLCBHB@(NOM,N)) Q:N=""  D
 ...W N I $O(@GLCBHB@(NOM,N))'="" W " , "
 ..W "</div>",!
 .
 .I $$PRINT D
 ..W "<br><br><br>",!
 ..W "<div id=""divsign"" >"
 ..W "<table dir="""_$$^%W1DIR_""">"
 .. W "<tr>"
 ..  W "<td width=""16%"">&nbsp; </td>",!
 ..  W "<td>"_$$^%W1DICT("SIGNATURE")_"&nbsp;&nbsp;________________</td>",!
 ..  W "<td width=""54%"">&nbsp; </td>",!
 .. W "</tr>",!
 ..W "</table>"
 ..W "</div>",!
 ;
 I NOM,$$PRINT,'$$HMK($$NOM),$D(@GLCBHB@(NOM))>9 D
 .I $G(@$$^W4PRM@("NOPCCBHB")) Q
 .W "<p style=""page-break-before:always"">",!
 .D ^W4CBHB(LKH,NOM,1)
 ;
 W "<br/>"
 ;
 I '$$PRINT D DIVBUT
 ;
 Q
 ;
 ;
KOTCB(LKH) ;
  N DAT I '$$NOM S DAT=$$NEWDAT
  ;
  I $$HMK($$NOM) D  G EKCB
  .W "<br>",!
  .I '$$PRINT,'$$NOM D
  ..N ITRA
  ..W "<div align=""center"">",!
  .. W "<table dir="""_$$^%W1DIR_""" border=""0"" style=""font-size:"_$$^W3FSZ(16)_";font-weight:bold"">",!
  ..  W "<tr>"
  ..   W "<td>"
  ..    W $$^%W1DICT("TOPAY")_" : "_$J($$TOPAY($$NOM),2,2)
  ..   W "</td>",!
  ..   W "<td>&nbsp;</td>"
  ..   W "<td>"
  ..    W $$^%W1DICT("PAID")_" : <span id=""idpaid"">"_$J($$PAID,2,2)_"</span>",!
  ..   W "</td>",!
  ..   W "<td>&nbsp;</td>"
  ..   S ITRA=$J($$TOPAY($$NOM)-$$PAID,2,2)
  ..   I ITRA'<0 D
  ...   W "<td>"
  ...    W $$^%W1DICT("ITRA")_" : <span id=""iditra"" style=""color:red"">"_$J($$TOPAY($$NOM)-$$PAID,2,2)_"</span>",!
  ...   W "</td>",!
  ..   I ITRA<0 D
  ...   W "<td>"
  ...    W $$^%W1DICT("ODEF")_" : <span id=""idodef"" style=""color:red"">"_$J(-ITRA,2,2)_"</span>",!
  ...   W "</td>",!
  ..  W "</tr>",!
  .. W "</table>",!
  ..W "</div>",!
  ..W "<br><br>",!
  ;
  I $$NOM S DAT=$$^%L1DC($$DAT($$NOM),1)
  ;
  D ^W4KOTHSB($$NOM,LKH,DAT,"CB")
EKCB Q
  ;
TD W "<td width=""30%"">"
 Q
 ;
 ;
DAF1 ;
 N (JB,%ARG,LKH,DAT,CMNT,BFTAX,AFTAX,SHUM,LMAM)
 S STRING=LKH
 D TMPCB
 S NOM=$$NOM
 ;
 I '$$PRINT,'NOM D
 .W "<table width=""96%"" id=""divchkdet"" dir="""_$$^%W1DIR_""">",!
 . W "<tr>"
 . W "<td width=""15%"">"
 .  N HOV S HOV=$J($$CBH^W4KLOST(LKH,+$H),2,2)
 .  W $$^%W1DICT("HOVHBC")
 . W "</td>"
 . W "<td dir=""LTR"" "_$$^%W1ALIGN_" style=""font-weight:bold;font-size:"_$$^W3FSZ(12)_$S(HOV<0:";color:red",1:"")_""">"
 .  W HOV
 . W "</td>"
 . W "<td width=""10%"">&nbsp;</td>",!
 . W "<td>"
 . W $$^%W1DICT("MAXCHECKSNUMBER")
 . W " <select id=""colst"" onChange=""ChangeColst()"" >",!
 . N I F I=3:1:36 D
 .. W "  <option "
 .. I I=+$G(%ARG("COLST")) W " selected=""selected"" "
 .. W "  >"_I_"</option>",!
 . W " </select>",!
 . W " </td>"
 . N CHECKED
 . S CHECKED=""
 . I $$CHKDET S CHECKED=" checked=""checked"" "
 . W "<td>&nbsp;</td>"
 . W "<td>"
 .  W $$^%W1DICT("CHECKCHECKDETAILS")_" <input type=""checkbox"" id=""chkdet"" "_CHECKED_" onClick=""ChangeCheckCheck()"" >"
 . W "</td>"
 . W "<td>"
 . N CHKTZ
 . S CHKTZ=""
 . I $$GET^%W1PRM("CHKTZ") S CHKTZ=" checked=""checked"" "
 .  W $$^%W1DICT("CHECKID")_" <input type=""checkbox"" id=""chktz"" "_CHKTZ_" onClick=""ChangeCheckTz()"" >"
 . W "</td>"
 . W "</tr>",!
 .W "</table>",!
 ;
 W "<br>"
 W "<table id=""TblRcpBd"" dir="""_$$^%W1DIR_""" width=""96%"" "
  I '$G(NOM) W "border=""1"" cellspacing=""0"" "
  I $G(NOM) W "border=""1"" cellspacing=""3"" "
  W ">",!
  W "<tr>",!
   W "<th>"_$$^%W1DICT("SUM")_"</th>",!
   W "<th>"_$$^%W1DICT("BANK")_"</th>",!
   W "<th>"_$$^%W1DICT("SNIF")_"</th>",!
   W "<th>"_$$^%W1DICT("TZ")_"</th>",!
   W "<th>"_$$^%W1DICT("ACCOUNT")_"</th>",!
   W "<th>"_$$^%W1DICT("CHECK")_"</th>",!
   W "<th>"_$$^%W1DICT("PRAON")_"</th>",!
  W "</tr>",!
  ;
  D COLST
  S SUMCH=0
  ;
  I '$$NOM D  ;-- NEW
  .F I=1:1:COLST D
  ..S SUMCH=SUMCH+$$SUMT(I)
  ..W "<tr>",!
  ..W "<td dir=""LTR"" "_$$^%W1ALIGN_"><input type=""text"" size=""10"" id=""sum"_I_""" maxlength=""10"" onClick=""SvSt('"_I_"'); FocSel(this)"" onKeyUp=""ChangeSum('"_I_"')"" onChange=""ChangeValue(this)"" value="""_$$SUMT(I)_"""></td>",!
  ..W "<td><input type=""text"" size=""2"" id=""bank"_I_""" maxlength=""2"" onFocus=""ShowAccounts(this,'"_I_"')"" value="""_$$BANKT(I)_"""></td>",!
  ..W "<td><input type=""text"" size=""5"" id=""snif"_I_""" maxlength=""5"" onClick=""FocSel(this)"" value="""_$$SNIFT(I)_"""></td>",!
  ..W "<td><input type=""text"" size=""9"" id=""tz"_I_""" maxlength=""9"" onClick=""SetTz('"_I_"');FocSel(this)"" value="""_$$TZT(I)_"""></td>",!
  ..W "<td><input type=""text"" size=""10"" id=""hesh"_I_""" maxlength=""10"" onClick=""FocSel(this)"" value="""_$$HESHT(I)_"""></td>",!
  ..W "<td><input type=""text"" size=""10"" id=""chk"_I_""" maxlength=""10"" onClick=""FocSel(this)"" value="""_$$CHKT(I)_"""></td>",!
  ..W "<td dir=""LTR"" align=""center"">" S %W1DAT("NODAY")=1 D ^%W1DAT("DATPR"_I,$$DATPRT(I)) W "</td>",!
  ..W "</tr>",!
  ;
  I $$NOM D
  .I $$PRINT S $P(@$$GLCB(NOM),"\",5)=$P($G(@$$GLCB(NOM)),"\",5)+1
  .F I=1:1 Q:'$D(@$$GLCB(NOM)@(I))  D
  ..W "<tr>",!
  ..W " <td "_$$BORDER_" dir=""LTR"" "_$$^%W1ALIGN_" >"_$$RKV($$SUM(NOM,I),"N")_"&nbsp;&nbsp;&nbsp;</td>",! S SUMCH=SUMCH+$$SUM(NOM,I)
  ..W " <td "_$$BORDER_" >"_$$RKV($$BANK(NOM,I))_"</td>",!
  ..W " <td "_$$BORDER_" >"_$$RKV($$SNIF(NOM,I))_"</td>",!
  ..W " <td "_$$BORDER_" >"_$$RKV($$TZ(NOM,I))_"</td>",!
  ..W " <td "_$$BORDER_" >"_$$RKV($$HESH(NOM,I))_"</td>",!
  ..W " <td "_$$BORDER_" >"_$$RKV($$CHK(NOM,I))_"</td>",!
  ..W " <td "_$$BORDER_" align=""center"" >"_$$RKV($$DATPR(NOM,I))_"</td>",!
  ..W "</tr>",!
  .;
  .
  W "<tr><td "_$$BORDER_" "_$$^%W1ALIGN_" >"_$$^%W1DICT("TOTAL")_"&nbsp; "_$$SPANBLACK(SUMCH)_" id=""sumch"">"_$J(SUMCH,2,2)_"</span></td>"
  W "</tr>",!
  ;
  W "</table>",!
  ;
  W "<br />"
  W "<table id=""TblRcpBt"" dir="""_$$^%W1DIR_""" width=""96%"" border=""0"" cellspacing=""0"">",!
   W "<tr>",!
   W " <td>"
    W $$^%W1DICT("PAIDCASH")_" : "
    I '$$NOM W "<input type=""text"" size=""8"" id=""cash"" onClick=""FocSel(this)"" maxlength=""8"" onKeyUp=""ChangeSum('CASH')"" onChange=""ChangeValue(this)"" value="""_$$MZT_""">"
    I $$NOM W $$SPANBLACK($$MZ(NOM))_" id=""summz"" >"_$$VW($J($$MZ(NOM)+$$ODEF(NOM),2,2))_"</span>"
   W " </td>",!
   ;
   W " <td>"
    W $$^%W1DICT("NIKMAS")_" : "
    I '$$NOM W "<input type=""text"" size=""8"" id=""nikmas"" maxlength=""8"" onClick=""FocSel(this)"" onKeyUp=""ChangeSum('NIKMAS')"" onChange=""ChangeValue(this)"" value="""_$$NIKMAST_""">"
    I $$NOM W $$SPANBLACK($$NIKMAS(NOM))_" id=""nikmas""> "_$$VW($$NIKMAS(NOM))_"</span>"
   W " </td>",!
   ;
   I '$$NOM D
   . W "<td>",!
   .  D ROUNDBUT^%W1JS("PayCrCard",$$^%W1DICT("PAYCRCARD"),"PayCrCard()","color:green",",,,180")
   . W "</td>",!
   . I $$CAJ^W4PRM=2 D
   .. W "<td>",!
   ..  D ROUNDBUT^%W1JS("PayCrCard",$$^%W1DICT("PAIDOUT"),"PayCrCardOut()","color:green",",,,220")
   .. W "</td>",!
   .W "</tr>",!
   ;
   S GLCBV=$$GLCBV(NOM)
   ;
   I $$NOM!$D(@GLCBV)!$L($$GETP^%W1PRM("S21")) D
   .I '$$NOM,$L($$GETP^%W1PRM("S21")) D
   ..D SETS21(STRING)
   .
   .W "</tr>",!
   .I $D(@GLCBV)=1 D SHOWCA(NOM)
   .I $D(@GLCBV)>9 N N S N="" F  S N=$O(@GLCBV@(N)) Q:N=""  D SHOWCA(NOM,N)
  ;
  W "<tr>",!
  W " <td style=""font-size:"_$$^W3FSZ(14)_""">"
   N ZN
   W $$^%W1DICT("TOTALPAID")_" : <b>"
   ;
   S ZN=$S($$NOM:$J($$TOT(NOM)+$$ODEF(NOM),2,2),1:$J($$PAID,2,2))
   W $$SPANBLACK(ZN)_" id=""total"">"
   W ZN
   W "</span></b>",!
  W " </td>",!
  ;
  I '$$HMK($$NOM) D
  .W "<td>&nbsp;</td>",!
  ;
  I $$HMK($$NOM) D
  .I '$$NOM D  Q
  ..N ITRA,TOPAY,PAID
  ..S TOPAY=$$TOPAY(0),PAID=$$PAID
  ..S ITRA=TOPAY-PAID
  ..D PUT^%W3DEB("W4LCBCR-HMK","ITRA=ITRA & TOPAY=TOPAY & PAID=PAID")
  ..D
  ...W "<td>"
  ...W $$^%W1DICT("ITRA")_" : "
  ... W "<span id=""iditra1"" style=""color:red;font-weight:bold"">"
  ...  I ITRA'<0 W $J(ITRA,2,2)
  ...  E  W "&nbsp;"
  ... W "</span>",!
  ...W "</td>",!
  ..D
  ...W "<td>"
  ... W $$^%W1DICT("ODEF")_" : <span id=""idodef1"" style=""color:red;font-weight:bold"">"
  ... I ITRA<0 W $J(-ITRA,2,2)
  ... W "&nbsp;"
  ...W "</td>",!
  .
  .I $$NOM,$$ODEF($$NOM) D
  ..W "<td>"
  .. W $$^%W1DICT("ODEF")_" : <span id=""idodef1"" style=""color:red;font-weight:bold"">"_$J($$ODEF($$NOM),2,2)_"</span>",!
  ..W "</td>",!
  ;
  ;
  W "<td>&nbsp;</td>",!
  W "</table>",!
  W "<br />",!
  ;
  D DIVCMNT($$NOM,$$PRINT,$S($$NOM:$$COMMENT(NOM),1:$$COMMENTT),$$PRIVATEINF($$NOM))
 Q
 ;
 ;
RKV(VL,PR) ;
 I $G(VL)="" Q "&nbsp;"
 I $G(PR)="H" Q $$H2U^%L1FRM(VL)
 I $G(PR)="N" Q $S(VL<0:"<span style=""color:red"">",1:"")_$J(VL,2,2)_$S(VL<0:"</span>",1:"")
 Q VL
 ;
VW(VL) ;
 I 'VL Q VL
 Q "<b>"_VL_"</b>"
 ;
BORDER(STAM) ;
 Q " style=""border:1px solid grey"" " 
 ;
DIVBUT ;
 W "<div id=""divbut"">"
 I $$NOM D ^W4EMAIL(LKH,+NOM,"CB")
 ;
 W "<table dir="""_$$^%W1DIR_""" width="""_$S($$CSR:90,1:70)_"%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   ;
   W "<td>"
   I '$$NOM D
   .
   .    I '$$NOBIG D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDPRINT"),"Submit('"_LKH_"','0')","color:green",",,,100")
   .    I $$CSR D
   ..    W "</td><td>"
   ..     D ROUNDBUT^%W1JS("SubmitCSR",$$^%W1DICT("SUBMITANDCSRPRINT"),"Submit('"_LKH_"','1')","color:green",",,,200")
   ..  W "</td>"
   ; 
   I '$$NOBIG D
   .I $$NOM,'$$HMK($$NOM) D
   .. D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print('"_LKH_"','"_$$NOM_"')","color:green",",,,100")
   .I $$NOM,$$HMK($$NOM) D
   .. D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"PrintAndBack()","color:green",",,,100")
   W "</td>",!
   ;
   W "<td>&nbsp;</td>",!
   I $$NOM,$$CSR D
   .  W "<td>"
   .    D ROUNDBUT^%W1JS("CSRPrint",$$^%W1DICT("CSRPRINT"),"CSRPrint('"_$$NOM_"')","color:green",",,,180")
   .  W "</td>"
   W "<td>&nbsp;</td>",!
   ;
   I $$NOM,'$$^W4DELCB($$NOM) D
   . I $G(%ARG("SHOW"))<1 D
   ..  W "<td>"
   ..   D ROUNDBUT^%W1JS("Delete",$$^%W1DICT("CANCEL"),"Delete()","color:black",",,,100")
   ..  W "</td>",!
   .  W "<td>&nbsp;</td>",!
   ;
   I $$NOM,$D(@GLCBHB@(NOM))>9,'$$HMK($$NOM) D
   .  W "<td>"
   .   D ROUNDBUT^%W1JS("ShowInvoices",$$^%W1DICT("SHOWINVOICES"),"ShowInvoices('"_LKH_"','"_$$NOM_"')","color:darkblue",",,,200")
   .  W "</td>",!
   .  W "<td>&nbsp;</td>",!
   ;
   ;;I $$NOM,'$$HMK($$NOM),$G(%ARG("SHOW"))<1 D
   I $$NOM,'$$HMK($$NOM) D
   . N CLINV S CLINV=$$^%W1DICT("CLOSEINVOICES")
   . I '$$ITRACB($$NOM) S CLINV=$$^%W1DICT("RECLOSEINVOICES")
   . W "<td>"
   .  D ROUNDBUT^%W1JS("CloseInvoices",CLINV,"CloseInvoices('"_+$$NOM_"')","color:darkblue",",,,200")
   . W "</td>",!
   ;
  D TMPCB
  I '$D(@TMPCB@("S21")),'$L($$GETP^%W1PRM("S21")) D
  . W "<td>&nbsp;</td>",!
  . W "<td>"
  .  D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
  . W "</td>",!
  ;
  W "</tr>",!
  W "</table>",!
  ;
  W "</div>",!
  Q
  ;
  ;
PUTTMP(PRM) ;
 N (JB,%ARG,PRM)
 D PUT^%W3DEB("W4LCBCR-PUTTMP","PRM=PRM")
 D ^W4IN
 N TMPCB D TMPCB
 ;;K @TMPCB
 S STRING=$P(PRM,";")
 I STRING="" Q "NOCUSTNMB"
 S MZ=$P(PRM,";",2)
 S NIKMAS=$P(PRM,";",3)
 S HRA=$P(PRM,";",4)
 S NOZERO=$P(PRM,";",5)
 S BDIKA=$P(PRM,";",6)
 S PRV=$P(PRM,";",7)
 ;
 S PRM=$P(PRM,";",8,200)
 ;
 S SUMCH=0
 S SUMB=0
 ;
 S ER=""
 S MC="BANK~SNIF~TZ~HESH~CHECK~DATPR"
 S ID="bank~snif~tz~hesh~chk~DATPR"
 ;
 F SH=1:1:$L(PRM,";") D  Q:$L(ER)
 .N ST S ST=$P(PRM,";",SH)
 .S ST=$$CNWEB^%L1FRM(ST)
 .I $P(ST,"~") D  Q:ER
 ..F J=1:1:$L(MC,"~") D  Q:$L(ER)
 ...N VL S VL=$P(ST,"~",J+1),IDJ=$P(ID,"~",J) I BDIKA D
 ....I VL="" S ER="NO"_$P(MC,"~",J)_";"_IDJ_SH_$S(IDJ["DAT":"IDdd",1:"") Q
 ....I $P(MC,"~",J)="TZ",$$CHKTZ,'$$^W4TZ(VL) S ER="IDNUMBERISWRONG"_";"_IDJ_SH Q
 ....I $P(MC,"~",J)="DATPR",$E(VL,1,2)<1!($E(VL,1,2)>31)!($E(VL,1,2)'?2N) S ER="DATERR"_";"_$P(ID,"~",J)_SH_"IDdd" Q
 ....I $P(MC,"~",J)="DATPR",$E(VL,4,5)<1!($E(VL,4,5)>12)!($E(VL,4,5)'?2N) S ER="DATERR"_";"_$P(ID,"~",J)_SH_"IDmm" Q
 ....I $P(MC,"~",J)="DATPR",$E(VL,7,8)'?2N S ER="DATERR"_";"_$P(ID,"~",J)_SH_"IDyy" Q
 ....I $P(MC,"~",J)="DATPR",'$$^%L1DC(VL,3) S ER="DATERR"_";"_$P(ID,"~",J)_SH_"IDdd" Q
 .
 .I '$P(ST,"~"),$P(PRM,";",SH+1),NOZERO S ER="NOSUM;sum"_SH Q
 .
 .I $P(ST,"~",6)["B"!($P(ST,"~",6)["a")!($P(ST,"~",6)="b") D
 ..S $P(ST,"~",6)="BANK"
 ..S SUMB=SUMB+ST
 .
 .S @TMPCB@(SH)=$TR(ST,"~","\")
 .
 .S SUMCH=SUMCH+ST
 ;
 I $L(ER) Q ER
PUTTMP1 ;
 N SUMCA S SUMCA=0
 N S21 S S21=$$GETP^%W1PRM("S21")
 I $L(S21) S SUMCA=$P(S21,"*",7)
 S SUM=SUMCH+MZ+$$SUMCA+SUMCA
 I 'SUM,NOZERO Q "NOSUM;sum1"
 D PUTTMP2
 Q 1
 ;
SUMCA(STAM) ;
 N TMPCB D TMPCB
 I $D(@TMPCB@("S21"))=1 Q $P($G(@TMPCB@("S21",N)),"*",7)
 ;
 N SUMCA S SUMCA=0
 N N S N="" F  S N=$O(@TMPCB@("S21",N)) Q:N=""  D
 .S SUMCA=SUMCA+$P($G(^(N)),"*",7)
 Q SUMCA
 ;
 ;
PUTTMP2 ;
 N TMPCB D TMPCB
 S SUM=SUMCH+MZ+$$SUMCA
 S @TMPCB=$J(SUM,2,2)_"\"_$J(MZ,2,2)
 S $P(@TMPCB,"\",6)=$J(SUMCH,2,2)
 S $P(@TMPCB,"\",8)=$J(SUMB,2,2)
 S $P(@TMPCB,"\",7)=$J(SUMCH-SUMB,2,2)
 S $P(@TMPCB,"\",9)=$J(NIKMAS,2,2)
 S @TMPCB@("HR")=$TR($$INVH^%L1FRM($$CNWEB^%L1FRM(HRA)),"\","/")
 I $G(PRV) S @TMPCB@("HR","PRV")=1
 S @TMPCB@("LKH")=STRING
 I $L($G(%ARG("LKHNAME"))) S @TMPCB@("LKHNAME")=$TR(%ARG("LKHNAME"),"\","/")
 I $L($G(%ARG("RCPNAME"))) S @TMPCB@("FOR")=$TR(%ARG("RCPNAME"),"\","/")
 ;
 ;;D SETS21(STRING)
 Q
 ;
 ;
SETS21(STRING) ;
 N TMPCB D TMPCB
 ;
 I $L($$GETP^%W1PRM("S21")) D
 .N NEWV S NEWV=$O(@TMPCB@("S21",999),-1)+1
 .S @TMPCB@("S21",NEWV)=$$GETP^%W1PRM("S21")
 .D KILL^%W1PRM("S21")
 .I $L($$GETP^%W1PRM("SOUT")) D
 ..S @TMPCB@("S21",NEWV,"SOUT")=$$GETP^%W1PRM("SOUT")
 ..D KILL^%W1PRM("SOUT")
 .I $L($$GETP^%W1PRM("TRAN")) D
 ..S @TMPCB@("S21",NEWV,"TRAN")=$$GETP^%W1PRM("TRAN")
 ..D KILL^%W1PRM("TRAN")
 .I $L($$GETP^%W1PRM("UID")) D
 ..S @TMPCB@("S21",NEWV,"UID")=$$GETP^%W1PRM("UID")
 ..D KILL^%W1PRM("UID")
 .I $D(@$$^W4MAIN("TMPEMV")) D
 ..M @TMPCB@("S21",NEWV,"EMV")=@$$^W4MAIN("TMPEMV")
 ..K @$$^W4MAIN("TMPEMV")
 .N GL D GL^W4L
 .
 .I $G(STRING),$D(@GL@(STRING))=11 D
 ..N S21 S S21=$G(@TMPCB@("S21",NEWV))
 ..N VIZ S VIZ=$P(S21,"*",2)_"^"_$E($P(S21,"*",14),1,2)_"^"_$E($P(S21,"*",14),3,4)_"^"_$P(S21,"*",24)_"^"_$P(S21,"*",23)
 ..D PUT^W4L(STRING,VIZ,"CADFLT")
 Q
 ;
 ;
VLD(STRING) ;
 N TZ S TZ=$P(STRING,";",2)
 D PUT^%W1PRM("TZ",TZ)
 S STRING=$P(STRING,";")
 ;
 I $G(STRING)="" Q "NOCUSTNMB"
 S LK0=STRING
 S STRING=$$LK^W4LHB(LK0)
 ;
 D TMPCB I '$D(@TMPCB)="" Q "NODATA!"
 ;
 Q 1
 ;
 ;
PUT(STRING) ; -- SAVE NEW RECEIPT
 N (JB,%ARG,%REM,STRING)
 ;
 S KLIN=$$^W4KLIN
 D PUT^%W3DEB("W4LCBCR-PUT","STRING=STRING")
 ;
 N TZ S TZ=$P(STRING,";",2)
 S STRING=$P(STRING,";")
 ;
 I $G(STRING)="" Q "NOCUSTNMB"
 S LK0=STRING
 S STRING=$$LK^W4LHB(LK0)
 ;
 D TMPCB I '$D(@TMPCB)="" Q "NODATA!"
 ;
 N N S N="" F  S N=$O(@TMPCB@("S21",N)) Q:N=""  D
 .S S21=$G(^(N))
 .I $E(S21,1,2)'="$V" S S21=""
 .S VZ=$P(S21,"*",7)
 .N SOUT,TRAN
 .S SOUT=$G(@TMPCB@("S21",N,"SOUT"))
 .;;I $L(SOUT)<20 S SOUT=$$GETP^%W1PRM("SOUT") D KILL^%W1PRM("SOUT")
 .S TRAN=$G(@TMPCB@("S21",N,"TRAN"))
 .;;I $L(TRAN)<20 S TRAN=$$GETP^%W1PRM("TRAN") D KILL^%W1PRM("TRAN")
 .;
 .I $L(S21) D ZAPCA(S21,SOUT,TRAN)
 ;
 S CODDOC=$$CODDOC
 S SUM=$$PAID
 I 'SUM Q "NOSUM!"
 ;
 ;;W "SUM="_SUM_"  TOPAY="_$$TOPAY($$NOM)_"  HMK="_$$HMK(0),!
 ;
 S NOM=$$NOM,TOPAY=$$TOPAY(NOM)
 D PUT^%W3DEB("W4LCBCR-PUT","NOM=NOM & TOPAY=TOPAY & SUM=SUM")
 ;
 S RES="",ODEF=0
 ;
 I $$HMK(NOM),$J(SUM,1,1)'=$J(TOPAY,1,1) D  I RES'="" Q RES
 .I 'NOM D  Q:ODEF>0&(TOPAY'<0)!(ODEF<0&(TOPAY<0))
 ..N MZ S MZ=$$MZT
 ..I SUM-TOPAY>0,SUM-TOPAY'>MZ S ODEF=SUM-TOPAY
 .S RES="PAYMENTNOTEQCREDIT"
 ;
 I '$D(@$$^W4GL("P1DZ")) S @$$^W4GL("P1DZ")=+$H
 ;
 D ^W4IN
 ;
 I $$HMK($$NOM)'=2 D
 .L +@KLIN@(CODDOC):1
 .S NUMBER=$O(@KLIN@(CODDOC,9999999),-1)+1
 ;
 I $$HMK($$NOM)=2 D
 .N NMB S NMB=$$PUTHMK^W4DOC ; ----------- !!!! --> MLY
 .S NUMBER=$P(NMB,";",2)
 ;
 L +@$$GLCB(NUMBER):1
 ;
 N GLCBV S GLCBV=$$GLCBV(NUMBER)
 L +@GLCBV:1
 M @GLCBV=@TMPCB@("S21") ; -------------------- !!!!!!!!!!!!!!!!!!
 K @TMPCB@("S21")
 L -@GLCBV
 ;
 M @$$GLCB(NUMBER)=@TMPCB ; <---  SUM,MZ,SUMCH,NIKMAS
 ;
 M @$$GLCBHR(NUMBER)=@TMPCB@("HR")
 ;
 S N=9999 F  S N=$O(@$$GLCB(NUMBER)@(N),-1) Q:N=""  D
 .I '$G(^(N)) D DEL^%L1GSEQ($$GLCB(NUMBER),N)
 ;
 D PUTZAP(STRING,SUM) ; --> KLUP
 ;
 S $P(@$$GLCB(NUMBER),"\")=$J(SUM,2,2)
 S $P(@$$GLCB(NUMBER),"\",3)=$J($$VZ,2,2)
 S $P(@$$GLCB(NUMBER),"\",4)=$$^%L1DC($$NEWDAT,2)
 S $P(@$$GLCB(NUMBER),"\",11)=$TR($$LKH^W4L(STRING),"\","/")
 S $P(@$$GLCB(NUMBER),"\",13)=$H
 ;
 I $$VCARD(STRING) D
 .S @$$GLCB(NUMBER)@("VC")=$$GET^W4TMPANS("VCARD","STR")
 .S @$$GLCB(NUMBER)@("VC","CARD")=$$GET^W4TMPANS("VCARD","CARDNUMBER")
 .S @$$GLCB(NUMBER)@("VC","NAME")=$TR($$GET^W4TMPANS("VCARD","NAME"),"\","/")
 .S @$$GLCB(NUMBER)@("VC","ASM")=$$GET^W4TMPANS("VCARD","ASM")
 ;
 I $G(%ARG("WBCARD")) D
 .S @$$GLCB(NUMBER)@("WB","LKH")=$G(%ARG("BSLKH"))
 .S @$$GLCB(NUMBER)@("WB","CARD")=$G(%ARG("BSCARD"))
 .S @$$GLCB(NUMBER)@("WB","NAME")=$TR($G(%ARG("BSNAME")),"\","/")
 .S @$$GLCB(NUMBER)@("WB","CLUB")=$G(%ARG("BSCLUB"))
 .S @$$GLCB(NUMBER)@("WB","ASM")=$G(%ARG("BSASM"))
 ;
 I $G(%ARG("WMCARD")) D
 .S @$$GLCB(NUMBER)@("MP","CARD")=$G(%ARG("MPCARD"))
 .S @$$GLCB(NUMBER)@("MP","NAME")=$G(%ARG("MPNAME"))
 .S @$$GLCB(NUMBER)@("MP","ASM")=$G(%ARG("MPASM"))
 .S @$$GLCB(NUMBER)@("MP","ARM")=$G(%ARG("MPARM"))
 ;
 I $G(ODEF),ODEF>0&(TOPAY'<0)!(ODEF<0&(TOPAY<0)) D
 .S $P(@$$GLCB(NUMBER),"\",2)=$P($G(@$$GLCB(NUMBER)),"\",2)-ODEF
 .S $P(@$$GLCB(NUMBER),"\",1)=$P($G(@$$GLCB(NUMBER)),"\",1)-ODEF
 .S $P(@$$GLCB(NUMBER),"\",15)=ODEF
 ;
 L  ;
 D ^%S3GLSV($$GLCB(NUMBER),$$^W4FGIB)
 D ^%S3GLSV($$GLCBHR(NUMBER),$$^W4FGIB)
 D ^%S3GLSV($$GLCBV(NUMBER),$$^W4FGIB)
 ;
 N TZOLD S TZOLD=$$TZ^W4L(STRING)
 I 'TZOLD!'$$^W4TZ(TZOLD),TZ D PUT^W4L(STRING,TZ,"TZ")
 ;
 I $$HMK($$NOM)'=2 D  ;--- HMK YAD
 .S NRZD=$S($$CODDOC="HMK":7,1:6)
 .L +@$$^W4GL("KLF"):1
 .I NUMBER>$P($G(@$$^W4GL("KLF")),"\",NRZD) D
 ..S $P(@$$^W4GL("KLF"),"\",NRZD)=NUMBER
 .L +@$$^W4KLIN@(CODDOC):1
 .S @$$^W4KLIN@(CODDOC,NUMBER)=STRING
 L  ;
 ;
 I $$HMK($$NOM)=1 D
 .M @$$GLHB(NUMBER)=@$$TMPHB
 .D ^%S3GLSV($$GLHB(NUMBER),$$^W4FGIB)
 ;
PUTE ;
 D CRACNTN^W4ACNT(STRING,NUMBER,CODDOC)
 ;
 D
 .K @TMPCB
 .K @$$TMPHB
 .D CLEAR^W4PAYKB
 .D CLEAR
 ;
 D PUT^%W1PRM("MKRYD",NUMBER_CODDOC)
 I $$HMK($$NOM)'=2 D
 .;;D PUT^%W1PRM("MKRYD",NUMBER_CODDOC)
 .D ^%S3GLSV($$^W4KLIN_"("""_CODDOC_""","""_NUMBER_""")",$$^W4FGIB)
 ;
 D ^W4SETCH(CODDOC,NUMBER)
 ;
 I $G(ODEF),ODEF>0&($G(TOPAY)'<0)!(ODEF<0&($G(TOPAY)<0)),NUMBER'[";" S NUMBER=NUMBER_";"_ODEF
 Q NUMBER
 ;
 ;
PUTZAP(CUSN,SUM) ;
 N DATE,COD,KLN,P1DZ,KMAM,DLL,DLNH
 D ^W4KLINIT,^W4IN
 S DATE=$$^%L1DC($$NEWDAT,2)
 S CODDOC=$$CODDOC
 S COD="A"
 I '$$HMK(0) S COD=CODPAY
 D PUT^%W3DEB("W4LCBCR-PUTZAP","CUSN=CUSN&DATE=DATE&CODDOC=CODDOC&COD=COD")
 D ^W4KLUP
 Q
 ;
 ;
DELETE(NOMCB) ;
 N (JB,%REM,NOMCB)
 S KLIN=$$^W4KLIN
 S CODDOC=$$CODDOC(NOMCB)
 S STRING=$G(@KLIN@(CODDOC,+NOMCB))
 D PUT^%W3DEB("W4LCBCR-DELETE","NOMCB=NOMCB & KLIN=KLIN & CODDOC=CODDOC")
 S LK0=STRING
 S STRING=$$LK^W4LHB(LK0)
 I STRING="" Q "NOCUSTNMB"
 ;------------- BITIL TASHLUMIM
 N TMPCB
 D TMPCB K @TMPCB
 M @TMPCB=@$$GLCB(NOMCB)
 S A=$G(@TMPCB)
 F J=1,2,3,6,7,8,9,15 S $P(A,"\",J)=-$P(A,"\",J)
 S @TMPCB=A
 F I=1:1 Q:'$D(@TMPCB@(I))  D
 .S $P(^(I),"\")=-$P(^(I),"\")
 ;
 S OK="ERROR"
 N GLBV S GLCBV=$$GLCBV(NOMCB)
 ;
 I $D(@GLCBV)=1 D  I OK'="OK;000" Q OK
 .N S21 S S21=$G(@GLCBV) Q:'$L(S21)
 .S STRIN=$G(@GLCBV@("STRIN"))
 .I STRIN="" S STRIN=$$^W4S212IN(S21)
 .S $P(S21,"*",6)=-$P(S21,"*",6)
 .S $P(S21,"*",7)=-$P(S21,"*",7)
 .S OK=$P($$BIT^W4PAYCBA(STRIN),";",1,2)
 .I OK'="OK;000" S OK=$$ERROR(OK)
 ;
 I $D(@$$GLCBV(NOMCB))>9 D  I OK'="OK;000" Q OK
 .N TM S TM=$P($G(@$$GLCB(NOMCB)),"\",13)
 .N N S N="" F  S N=$O(@GLCBV@(N)) Q:N=""  D
 ..N S21 S S21=$G(^(N)) Q:'$L(S21)
 ..S STRIN=$G(@GLCBV@(N,"STRIN"))
 ..I STRIN="" S STRIN=$$^W4S212IN(S21)
 ..N STOUT S STOUT=$G(@GLCBV@(N,"SOUT"))
 ..D PUT^%W1PRM("STOUTBIT",STOUT)
 ..S UID=$G(@GLCBV@(N,"UID"))
 ..I $$^W4WASSND(TM) S UID=""
 ..S $P(S21,"*",6)=-$P(S21,"*",6)
 ..S $P(S21,"*",7)=-$P(S21,"*",7)
 ..N VID S VID=$E($P(S21,"*"),3)
 ..S OK=$P($$BIT^W4PAYCBA(STRIN,UID),";",1,2) ; ---------- !!!!!!!!!!!!!!!!!!
 ..I OK'="OK;000" S OK=$$ERROR(OK) Q
 ..D SETS21(STRING)
 ;
 ;
 S A=1
 I $$VCARD(STRING) D  I A'=1 Q "ERROR;"_A
 .N CARD,TRID
 .S CARD=$G(@$$GLCB(NOMCB)@("VC","CARD"))
 .S TRID=$G(@$$GLCB(NOMCB)@("VC","ASM"))
 .I CARD=""!(TRID="") Q
 .S A=$$DEL^WVVOID(0,CARD,TRID)
 ;
 S @TMPCB@("HR")=$$TV^%W1DICT($$^%W1LNG,"DELETINGRECEIPT",+NOMCB)
 ;
 I $$HMK(NOMCB)=1 D
 .S @TMPCB@("HR")=$$TV^%W1DICT($$^%W1LNG,"DELETINGINVCRCP",+NOMCB)
 .K @$$TMPHB
 .M @$$TMPHB=@$$GLHB(NOMCB)
 .N A S A=$G(@$$TMPHB)
 .N J F J=1,2,3,10 S $P(A,"\",J)=-$P(A,"\",J)
 .S $P(A,"\",4)=$ZD($H,"DD.MM.YY")
 .S $P(A,"\",7)=$ZD($H,"DD.MM.YY  24:60")
 .S @$$TMPHB=A
 .N I F I=1:1 Q:'$D(@$$TMPHB@(I))  D
 ..S $P(^(I),"\")=-$P(^(I),"\")
 ..S $P(^(I),"\",3)=-$P(^(I),"\",3)
 ;
 I $$HMK(NOMCB)=2 D  ; MEFURAT
 .S @TMPCB@("HR")=$$TV^%W1DICT($$^%W1LNG,"DELETINGINVCRCP",+NOMCB)
 .D DELHB($$GLHB(NOMCB))
 .
 .S DT=+$H,VDOC="HMK"
 ;
 S %ARG("NOM")=NOMCB
 ;
 S NEWCB=$$PUT(STRING) ; -- !!!! --> FOR HMK --> PUTHMK^W4DOC --> MLY
 ;
 I NEWCB>0,'$$HMK(NOMCB) D
 .D GLCBHB^W4CBHB
 .D CLRHB(+NOMCB,"D")
 .K @GLCBHB@(+NOMCB)
 .D ^%S3GLSV(GLCBHB_"(+NOMCB)",$$^W4FGIB,"K")
 .L +@$$GLCBHR(NOMCB):1
 .L +@$$^W4GL("W4DELCB")@(+NOMCB)
 .S @$$^W4GL("W4DELCB")@(+NOMCB)=NEWCB
 .D ^%S3GLSV($$^W4GL("W4DELCB")_"("_+NOMCB_")",$$^W4FGIB)
 .S @$$GLCBHR(+NOMCB)=$$TV^%W1DICT($$^%W1LNG,"DELETEDBYRECEIPT",+NEWCB)
 .S @$$GLCBHR(+NEWCB)=$$TV^%W1DICT($$^%W1LNG,"DELETINGRECEIPT",+NOMCB)
 .L  ;
 ;
 I NEWCB>0,$$HMK(NOMCB) D
 .L +@$$GLCBHR(+NOMCB):1
 .L +@$$^W4GL("W4DELHMK")@(+NOMCB)
 .S @$$^W4GL("W4DELHMK")@(+NOMCB)=+NEWCB
 .D ^%S3GLSV($$^W4GL("W4DELHMK")_"("_+NOMCB_")",$$^W4FGIB)
 .S @$$GLCBHR(+NOMCB)=$$TV^%W1DICT($$^%W1LNG,"DELETEDBYINVCRCP",+NEWCB)
 .S @$$GLCBHR(+NEWCB)=$$TV^%W1DICT($$^%W1LNG,"DELETINGINVCRCP",+NOMCB)
 .L  ;
 .N NOM S NOM=$P(LK0,"W",2) Q:'NOM
 .Q:'$D(@$$^W4GL("W4DOC")@(NOM,"HMK"))
 .S @$$^W4GL("W4DOC")@(NOM,"HMK","DELETED")=$H_"\"_NEWCB
 .N NEWNOM S NEWNOM=$P($G(@$$^W4KLIN@("HMK",+NEWCB)),"W",2)
 .Q:'NEWNOM
 .Q:'$D(@$$^W4GL("W4DOC")@(+NEWNOM,"HMK"))
 .S @$$^W4GL("W4DOC")@(+NEWNOM,"HMK","DELETED")=$H_"\"_NOMCB
 ;
 D ^%S3GLSV($$GLCBHR(NOMCB),$$^W4FGIB)
 ;
 D PUT^%W1PRM("MKRYD",NEWCB_$S($$HMK(NOMCB):"HMK",1:"CB"))
 ;
 ;;I $$HMK(NOMCB),$$DOCCSR^W4LKHCSR D ^W4PCHMK(NEWCB)
 ;
ECB Q NEWCB
 ;
 ;
ERROR(OK) ;
 ;;W "  VID="_VID,! ; ***
 D PUT^%W1PRM("S21","")
 N STA S STA=$P(OK,";",2)
 S OK="ERROR;"_STA_";" I STA S OK=OK_$G(@$$^W4GL("KOD")@(+STA))
 I +STA=3,$G(VID) S OK=OK_";"_$$TELCA^W4OPT(+VID)
 Q OK
 ;
GLCB(NOM) ;
 I $L($G(STRING))<4 S STRING=$$STRING(NOM) S:STRING="" STRING=" "
 I $$HMK(NOM)=1 Q $$^W4GL("KLF")_"("""_STRING_""",""HMK"","_+NOM_",""CB"")"
 I $$HMK(NOM)=2 Q $$^W4GL("W4DOC")_"("_+$$NOMDOC(NOM)_",""HMK"",""CB"")"
 Q $$^W4GL("KLF")_"("""_STRING_""",""CB"","_+NOM_")"
 ;
GLHB(NOM) ;
 I $L($G(STRING))<4 S STRING=$$STRING(NOM)
 I $$HMK(NOM)=1 Q $$^W4GL("KLF")_"("""_STRING_""",""HMK"","_+NOM_",""HB"")"
 S NOM=$$NOMDOC(NOM) Q $$^W4GL("W4DOC")_"("_+NOM_")"
 ;
GLCBHR(NOM) ;
 I $L($G(STRING))<4 S STRING=$$STRING(NOM)
 I $$HMK(NOM)=1 Q $$^W4GL("KLF")_"("""_STRING_""",""HMK"","_+NOM_",""CBP"")"
 I $$HMK(NOM)=2 Q $$^W4GL("W4DOC")_"("_+$$NOMDOC(NOM)_",""HMK"",""CBP"")"
 Q $$^W4GL("KLF")_"(STRING,""CBP"","_+NOM_")"
 ;
GLCBV(NOM) ;
 N TMPCB
 I $L($G(STRING))<4 S STRING=$$STRING(NOM)
 I '$G(NOM) D TMPCB Q $E(TMPCB,1,$L(TMPCB)-1)_",""S21"")"
 ;
 I $$HMK(NOM)=1 Q $$^W4GL("KLF")_"(STRING,""HMK"","_+NOM_",""CBV"")"
 I $$HMK(NOM)=2 Q $$^W4GL("W4DOC")_"("_+$$NOMDOC(NOM)_",""HMK"",""CBV"")"
 Q $$^W4GL("KLF")_"(STRING,""CBV"","_+NOM_")"
 ;
 ;
HOV(DT) ;
 K KLOST,KLOSTP
 I '$G(@$$^W4PRM@("ITRAHZ")) Q $$CBH^W4KLOST(LKH,DT)
 ;
 N DAT0,DAT2,DD,STRING,NN,BUY,PAY
 S DAT=$$^%L1DC($$^%L1DC(DT,1),2)
 S DAT0=DAT,DAT2=$$^%L1DC($$^%L1DC($H,1),2)
 S DD=$E(DAT,5,6)
 S STRING=LKH D ^W4KLOST
 Q ITRA0
 ;
COLST S COLST=$G(%ARG("COLST"))
 N TMPCB,MIN D TMPCB
 S MIN=$O(@TMPCB@(99999),-1)
 I COLST<MIN S COLST=MIN
 I COLST<3 S COLST=3
 Q
 ;
 ;
GETKOT(STRING,NOM) ;
 N A S A=$G(@$$GLCB(NOM))
 S ORGTIME=$ZD($P(A,"\",13),"DD.MM.YY  24:60")
 I ORGTIME="" S ORGTIME=$$^%L1DC($P(A,"\",4),1)
 S LKHNAME=$$LKHNAME^W4CBGET(STRING,NOM)
 I STRING=$$^WVLKH,$$SPA^%L1FRM(LKHNAME)'=$$SPA^%L1FRM($$LKH^W4L(STRING)) D
 .S LKHNAME="[ "_LKHNAME_" ] "_$$SPA^%L1FRM($$LKH^W4L(STRING))
 S LKHFOR=""
 I $L($G(@$$GLCB(NOM)@("FOR"))) S LKHFOR=^("FOR")
 S LKHKTV=$P(A,"\",14)
 I LKHKTV="" S LKHKTV=$$KTVM^W4L(STRING)
 Q
 ;
SUM(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $P($G(@$$GLCB(NOM)@(I)),"\",1)
 ;
BANK(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $P($G(@$$GLCB(NOM)@(I)),"\",2)
 ;
SNIF(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $P($G(@$$GLCB(NOM)@(I)),"\",3)
 ;
TZ(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $P($G(@$$GLCB(NOM)@(I)),"\",4)
 ;
HESH(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $P($G(@$$GLCB(NOM)@(I)),"\",5)
 ;
CHK(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $P($G(@$$GLCB(NOM)@(I)),"\",6)
 ;
DATPR(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $P($G(@$$GLCB(NOM)@(I)),"\",7)
 ;
SUMT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",1)
 ;
BANKT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",2)
 ;
SNIFT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",3)
 ;
TZT(I) ;
 N TZ
 D TMPCB
 S TZ=$P($G(@TMPCB@(I)),"\",4)
 ;;I TZ="",$$SUMT(I),$G(%ARG("LKH")) S TZ=$$TZ^W4L(%ARG("LKH"))
 Q TZ
 ;
HESHT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",5)
 ;
CHKT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",6)
 ;
DATPRT(I) ;
 D TMPCB
 N A
 S A=$P($G(@TMPCB@(I)),"\",7)
 I A="" S A="-"
 Q A
 ;
CA(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 N GLCBV S GLCBV=$$GLCBV(NOM)
 I $D(@GLCBV)=1 Q $J($P($G(@GLCBV),"*",7),2,2)
 I '$G(I) S I=1
 Q $J($P($G(@GLCBV@(I)),"*",7),2,2)
 ;
CANMB(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 N GLCBV S GLCBV=$$GLCBV(NOM)
 I $D(@GLCBV)=1 Q $P($G(@GLCBV),"*",2)
 I '$G(I) S I=1
 Q $P($G(@GLCBV@(I)),"*",2)
 ;
NOMISKA(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 N GLCBV S GLCBV=$$GLCBV(NOM)
 I $D(@GLCBV)=1 Q $P($G(@GLCBV),"*",3)
 I '$G(I) S I=1
 Q $P($G(@GLCBV@(I)),"*",3)
 ;
CASUGI(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 N GLCBV S GLCBV=$$GLCBV(NOM)
 I $D(@GLCBV)=1 Q $P($G(@GLCBV),"*",4)
 I '$G(I) S I=1
 Q $P($G(@GLCBV@(I)),"*",4)
 ;
CASUGI1(NOM,I,NOWEB) ;
 N SI S SI=$$CASUGI(NOM,$G(I)) I 'SI Q $S($G(NOWEB):"",1:"&nbsp;")
 Q $$SUGI1(SI)
 ;
SUGI1(SI)
 I $G(SI)="" Q "?"
 N SI1 S SI1=$G(^[$$^W3MAIN]W4PAYS($$COUNTRY^W3PRM,"SI",SI))
 I $G(NOWEB) Q SI1
 Q $$H2U^%L1FRM(SI1)
 ;
CASUGA(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 N GLCBV S GLCBV=$$GLCBV(NOM)
 I $D(@GLCBV)=1 Q $P($G(@GLCBV),"*",5)
 I '$G(I) S I=1
 Q $P($G(@GLCBV@(I)),"*",5)
 ;
CASUGA1(NOM,I,NOWEB) ;
 N SA S SA=$$CASUGA(NOM,$G(I)) I 'SA Q $S($G(NOWEB):"",1:"&nbsp;")
 Q $$SUGA1(SA)
 ;
SUGA1(SA)
 S SA=+$G(SA)
 N SA1 S SA1=$G(^[$$^W3MAIN]W4PAYS($$COUNTRY^W3PRM,"SA",SA))
 I $G(NOWEB) Q SA1
 Q $$H2U^%L1FRM(SA1)
 ;
CATSN(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 N GLCBV S GLCBV=$$GLCBV(NOM)
 N A S A=""
 I $D(@GLCBV)=1 S A=$P($G(@$$GLCBV(NOM)),"*",9)
 ;
 I $D(@GLCBV)>9 D
 .I '$G(I) S I=1
 .S A=$P($G(@GLCBV@(I)),"*",9)
 ;
 I 'A Q ""
 Q A
 ;
 ;
CATS1(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 N GLCBV S GLCBV=$$GLCBV(NOM)
 N A S A="" I $D(@GLCBV)=1 S A=$P($G(@GLCBV),"*",8)
 I $D(@GLCBV)>9 D
 .I '$G(I) S I=1
 .S A=$P($G(@GLCBV@(I)),"*",8)
 I 'A Q ""
 Q $J(A*.01,2,2)
 ;
CATS2(NOM,I) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 N GLCBV S GLCBV=$$GLCBV(NOM)
 N A S A=""
 I $D(@GLCBV)=1 S A=$P($G(@$$GLCBV(NOM)),"*",10)
 I $D(@GLCBV)>9 D
 .I '$G(I) S I=1
 .S A=$P($G(@GLCBV@(I)),"*",10)
 I 'A Q ""
 Q $J(A*.01,2,2)
 ;
 ;
NEWDAT(STAM) ;
 I '$$^W4LKH D ^W4IN Q $ZD(P1DZ,"DD.MM.YY")
 Q $ZD($H,"DD.MM.YY")
 ;
MZ(NOM) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $J($P($G(@$$GLCB(NOM)),"\",2),2,2)
 ;
ODEF(NOM) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $J($P($G(@$$GLCB(NOM)),"\",15),2,2)
 ;
SUMCH(NOM) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $J($P($G(@$$GLCB(NOM)),"\",6),2,2)
 ;
SUMB(NOM) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $J($P($G(@$$GLCB(NOM)),"\",8),2,2)
 ;
NIKMAS(NOM) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $J($P($G(@$$GLCB(NOM)),"\",9),2,2)
 ;
TOT(NOM) ;
 I '$G(NOM) Q $$PAID
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 D PUT^%W3DEB("W4LCBCR-TOT","STRING=STRING & NOM=NOM")
 Q $J($P($G(@$$GLCB(NOM)),"\",1),2,2)
 ;
DAT(NOM) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $P($G(@$$GLCB(NOM)),"\",4)
 ;
COMMENT(NOM) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $G(@$$GLCBHR(NOM))
 ;
PRIVATEINF(NOM) ;
 I $G(NOM)="" Q ""
 N STRING S STRING=$$STRING(NOM) I STRING="" Q ""
 Q $G(@$$GLCBHR(NOM)@("PRV"))
 ;
 ;
MZT(STAM) ;
 D TMPCB
 Q $J($P($G(@TMPCB),"\",2),2,2)
 ;
NIKMAST(STAM) ;
 D TMPCB
 Q $J($P($G(@TMPCB),"\",9),2,2)
 ;
TOTT(STAM) ;
 D TMPCB
 Q $J($P($G(@TMPCB),"\",1),2,2)
 ;
COMMENTT(STAM) ;
 D TMPCB
 Q $G(@TMPCB@("HR"))
 ;
NOM(STAM) ;
 I $G(%ARG("NOM")) Q %ARG("NOM")
 Q 0
 ;
TMPCB ;
 S TMPCB=$$^W4MAIN("TMPCB")
 Q
 ;
TMPHB(STAM) Q $$^W4MAIN("TMPHBK")
 ;
SPANBLACK(VL) ;
 Q "<span dir=""LTR"" "_$$^%W1ALIGN_" style=""color:"_$S($G(VL)<0:"red",1:"black")_""""
 ;
STRING(NOM) ;
 N LK
 I '$G(NOM) D  Q LK
 .I $G(%ARG("LKH")) S LK=%ARG("LKH") Q
 .D TMPCB
 .S LK=$G(@TMPCB@("LKH"))
 ;
 N CODDOC
 S CODDOC=$$CODDOC(NOM)
 ;
 Q $$LK^W4STRING(CODDOC,+NOM)
 ;
 ;
CLEAR ;
 D KILL^%W1PRM("S21")
 D KILL^%W1PRM("TRAN")
 D KILL^%W1PRM("SOUT")
 D KILL^%W1PRM("CBCRED")
 D KILL^%W1PRM("STRIN")
 D KILL^%W1PRM("CB")
 D KILL^%W1PRM("LKH")
 D KILL^%W1PRM("NOMCB")
 D KILL^%W1PRM("STOUTBIT")
 K @$$^W4MAIN("TMPEMV")
 D KILL^W4TMPPAY
 Q
 ;
ITRACB(NOMCB) ;
 Q $$TOTCB(NOMCB)-$$SUMPAID(NOMCB)
 ;
TOTCB(NOMCB) ;
 D GLCBHB^W4CBHB
 I $D(@GLCBHB@(NOMCB))>9 D
 .S $P(@GLCBHB@(NOMCB),"\",4)=$$SUMPAID(NOMCB)
 Q $P($G(@$$GLCB(NOMCB)),"\")
 ;
 ;
SUMPAID(NOMCB) ;
 D GLCBHB^W4CBHB
 N N,SUMPAID S SUMPAID=0
 S N="" F  S N=$O(@GLCBHB@(NOMCB,N)) Q:N=""  S SUMPAID=SUMPAID+$G(^(N))
 Q SUMPAID
 ;
CLRHB(NOMCB,PR) ;
 I $G(PR)="" S PR="D"
 N W4CB
 D GLCBHB^W4CBHB
 N LK,A,CBO
 ;
 N HB S HB="" F  S HB=$O(@GLCBHB@(NOMCB,HB)) Q:HB=""  D
 .N SUM S SUM=$G(^(HB))
 .S LK=$G(@$$^W4GL("KLIN")@("H",HB)) Q:LK=""
 .
 .I LK["+" D  Q
 ..S LK=$P(LK,"+")
 ..S A=$G(@$$^W4GL("P1LHB")@(LK,HB)) Q:A=""
 ..S @$$^W4GL("P1LHB")@(LK,HB)=$$UPDHB(SUM,A,NOMCB,5,6,PR)
 ..D ^%S3GLSV($$^W4GL("P1LHB")_"("""_LK_""","""_HB_""")",$$^W4FGIB)
 .
 .I $$ARM^W4LHB(LK)=1 D  Q  ; -- YAD
 ..S A=$G(@$$^W4GL("KLF")@(LK,"H",HB)) Q:A=""
 ..S @$$^W4GL("KLF")@(LK,"H",HB)=$$UPDHB(SUM,A,NOMCB,5,6,PR)
 ..D ^%S3GLSV($$^W4GL("KLF")_"("""_LK_""",""H"","""_HB_""")",$$^W4FGIB)
 .
 .I $$ARM^W4LHB(LK)=2 D  Q  ; -- MEFURETET
 ..N NOMDOC S NOMDOC=$P(LK,"W",2)
 ..S LK=$P(LK,"W")
 ..S A=$G(@$$^W4GL("W4DOC")@(NOMDOC)) Q:A=""
 ..S @$$^W4GL("W4DOC")@(NOMDOC)=$$UPDHB(SUM,A,NOMCB,19,20,PR)
 ..D ^%S3GLSV($$^W4GL("W4DOC")_"("""_NOMDOC_""")",$$^W4FGIB)
 Q
 ;
 ;
UPDHB(SUM,A,NOMCB,NDLM1,NDLM2,PR) ;
 I PR="D" D
 .N CBO,SUMO
 .S CBO=$P(A,"\",NDLM2)
 .S SUMO=$P(A,"\",NDLM1)
 .S CBO=","_CBO_","
 .S CBO=$P(CBO,","_NOMCB_",")_","_$P(CBO,","_NOMCB_",",2)
 .S:$E(CBO)="," CBO=$E(CBO,2,120)
 .S:$E(CBO,$L(CBO))="," CBO=$E(CBO,1,$L(CBO)-1)
 .S $P(A,"\",NDLM1)=$J(SUMO-SUM,2,2)
 .S $P(A,"\",NDLM2)=CBO
 ;
 I PR="S" D
 .N CBO,SUMO
 .S CBO=$P(A,"\",NDLM2)
 .S SUMO=$P(A,"\",NDLM1)
 .S CBO=","_CBO_","
 .I CBO'[(","_NOMCB_",") S CBO=CBO_NOMCB
 .S:$E(CBO)="," CBO=$E(CBO,2,120)
 .S:$E(CBO,$L(CBO))="," CBO=$E(CBO,1,$L(CBO)-1)
 .S $P(A,"\",NDLM1)=$J(SUMO+SUM,2,2)
 .S $P(A,"\",NDLM2)=CBO
 ;
 Q A
 ;
CODDOC(STAM) ;
 I $G(STAM)["HMK" Q "HMK"
 I $$HMK($$NOM) Q "HMK"
 Q "CB"
 ;
TOPAY(NOM) ;
 N HMK S HMK=$$HMK(NOM)
 D PUT^%W3DEB("W4LCBCR-TOPAY","NOM=NOM & HMK=HMK")
 I HMK=2 Q $P($G(@$$TMPHB),"\",6)
 Q $P($G(@$$TMPHB),"\",2)
 ;
PAID(STAM) ;
 N A,S21,SUM,TMPCB
 D TMPCB
 S A=$G(@TMPCB)
 S SUM=$P(A,"\",6)+$P(A,"\",2)+$P(A,"\",9)+$$VZ
 Q SUM
 ;
VZ(STAM) N S21,VZ
 S S21=$$GET^%W1PRM("S21")
 I $E(S21,1,2)'="$V" S S21=""
 S VZ=$P(S21,"*",7)
 Q (VZ+$$SUMCA)
 ;
HMK(NOM) ;
 N OK
 I $G(NOM)["HMK" D  Q OK
 .N LK0
 .S LK0=$$^W4STRING("HMK",+NOM)
 .I LK0="" S OK=0 Q
 .I LK0["W" S OK=2 Q
 .S OK=1
 ;
 N LK0
 I '$$HMK^W4LHB Q 0
 I '$G(NOM) Q $$HMK^W4LHB
 I $G(LK0)="" S LK0=$$^W4STRING("HMK",NOM)
 I $G(LK0)["W" Q 2
 Q 1
 ;
NOMDOC(NOM) ;
 N LK0,NOMDOC
 S LK0=""
 S NOMDOC=0
 I NOM S LK0=$G(@$$^W4KLIN@($$CODDOC(NOM),+NOM))
 I $$HMK(NOM)=2 S NOMDOC=$P(LK0,"W",2)
 Q NOMDOC
 ;
INIT ;
 D CLEAR
 D CLEAR^W4PAYKB
 D TMPCB
 K:+$$HMK^W4LHB=0 @TMPCB
 D PUT^%W1PRM("CHKDET",1)
 D PUT^%W1PRM("CHKTZ",1)
 I $G(%ARG("NOMHB")) D PUT^%W1PRM("NOMHB",%ARG("NOMHB"))
 I $G(%ARG("SUMHB")) D PUT^%W1PRM("SUMHB",%ARG("SUMHB"))
 Q
 ;
CHKDET(STAM) ;
 Q $$GETP^%W1PRM("CHKDET")
 ;
CHKTZ(STAM) ;
 Q $$GETP^%W1PRM("CHKTZ")
 ;
CSRPRINT(NOMCB) ;
 Q $$^W4PCCB(NOMCB)
 ;
CSR(STAM) ;
 I '$$^W4LKH Q 1
 I $$^W4LKHCSR Q 1
 Q 0
 ;
DIVCMNT(NOM,PRINT,COMMENT,PRV,SHOW) ;
  W "<table dir="""_$$^%W1DIR_""" width=""96%"" border=""0"" cellspacing=""0"">",!
  I $G(PRV),PRINT G ETB
  W " <tr>",!
  W "<td width=""10%"">"_$$^%W1DICT("COMMENT")_" :</td>",!
  I '$G(NOM) S SHOW=0
  I $G(NOM),'$$INP^W4DOC,'$D(EDITCMNT) S SHOW=1
  I '$G(SHOW) D
  .W "  <td width=""60%"">"
  .;;W "   <input type=""text"" size=""75"" maxlength=""75"" id=""comment"" value="""_$$H2U^%L1FRM(COMMENT)_""">",!
  .W "   <textarea cols=""75"" rows=""2"" id=""comment"" >"_$$H2U^%L1FRM(COMMENT)_"</textarea>",!
  .W "  </td>",!
  .W "  <td "_$$^%W1ALIGN_" ><input type=""checkbox"" id=""chkprv"" >"_$$^%W1DICT("PRIVATEINF")_"</td>"
  I $G(SHOW) D
  .W "  <td id=""tdcmnt"" style=""color:black;font-weight:bold"">"_$$H2U^%L1FRM(COMMENT)_"</td>",!
  .I PRV W "<td id=""tdprv"">["_$$^%W1DICT("PRIVATEINF")_"]</td>"
  W " </tr>",!
ETB ;
  W "</table>",!
 Q
 ;
PRINT(STAM) ;
 Q $G(%ARG("PRINT"))!$G(%ARG("MAIL"))
 ;
DELHB(GLHB) ;
 N TMPHB
 S TMPHB=$$TMPHB
 K @TMPHB
 ;
 S @TMPHB=$G(@GLHB)
 ;
 N I F I=1:1 Q:'$D(@GLHB@(I))  S @TMPHB@(I)=$G(@GLHB@(I))
 N A S A=$G(@TMPHB)
 N J F J=6,7,10,13,14 S $P(A,"\",J)=-$P(A,"\",J)
 S $P(A,"\",4)=$ZD($H,"DD.MM.YY")
 S $P(A,"\",8)=$ZD($H,"DD.MM.YY  24:60")
 S @TMPHB=A
 F I=1:1 Q:'$D(@TMPHB@(I))  D
 .F J=4 D
 ..S $P(^(I),"\",J)=-$P(^(I),"\",J)
 Q
 ;
SETPAID(NOMCB)
 D CLRHB(NOMCB,"S")
 Q
 ;
CADFLT(PRM) ;
 N ITRA,CRCARD
 S ITRA=$P(PRM,";")
 N LK S LK=$P(PRM,";",2)
 D PUT^%W1PRM("CBCRED",1)
 D CLEAR^W4PAYKB
 D PUT^W4TMPPAY(3,"SUM",ITRA)
 ;
 I '$$EMV^W4PRM,LK,$$CADFLT^W4L(LK) D
 .D PUT^W4TMPPAY(3,"CREDITCARDNUMBER",$$CADFLT^W4L(LK))
 .D PUT^W4TMPPAY(3,"MM",$$MMCA^W4L(LK))
 .D PUT^W4TMPPAY(3,"YY",$$YYCA^W4L(LK))
 .D PUT^W4TMPPAY(3,"IDNUMBER",$$TZCA^W4L(LK))
 .D PUT^W4TMPPAY(3,"CVV",$$CVV^W4L(LK))
 Q 1
 ;
 ;
VCARD(STRING) ;
 I $$^WVLKH,STRING=$$^WVLKH,$G(@$$^W4PRM@("VCARD")) Q 1
 Q 0
 ;
ZAPCA(S21,SOUT,TRAN) ; 
 D DOS1^W4TRAN(SOUT,TRAN)
 Q 
 ;
NOBIG(STAM) ; 
 Q $$NOBIGMDP^W4PRM 
 ;
SHOWCA(NOM,I) ;
  S I=+$G(I)
  W "<tr>",!
  W " <td>",!
   W $$^%W1DICT("PAIDCRCARD")_" : "
   W $$SPANBLACK($$CA(NOM,I))_" id=""sumca""> "_$$VW($$CA(NOM,I))_"</span>"
   W " </td>",!
   W " <td colspan=""2"">",!
    W $$^%W1DICT("CRCARDNUMBER")_" : "
    N CANMB S CANMB=$$CANMB(NOM,I)
    D
    .I CANMB?5N.N S CANMB="... "_$E(CANMB,$L(CANMB-3),$L(CANMB)) Q
    .I CANMB?1N S CANMB=$$H2U^%L1FRM($$V^W3SHOWTS(CANMB))
    ;
    W $$SPANBLACK_" > <b>"_CANMB_"</b></span>"
   W " </td>",!
   W "</tr>",!
   W "<tr>",!
   W " <td>",!
    W $$^%W1DICT("NOMISKA")_" : "
    W $$SPANBLACK_" > "_$$NOMISKA(NOM,I)_"</span>"
   W " </td>",!
   W " <td>",!
    W $$^%W1DICT("SUGISKA")_" : "
    W $$SPANBLACK_" > "_$$CASUGI1(NOM,I)_"</span>"
   W " </td>",!
   W " <td>",!
    W $$^%W1DICT("SUGASR")_" : "
    W $$SPANBLACK_" > "_$$CASUGA1(NOM,I)_"</span>"
   W " </td>",!
  W "</tr>",!
  W "<tr>",!
   W " <td>",!
    W $$^%W1DICT("QNPAY")_" : "
    N CATSN S TACSN=$$CATSN(NOM,I) I TACSN S TACSN=TACSN+1
    W $$SPANBLACK_" > "_TACSN_"</span>"
   W " </td>",!
   W " <td>",!
    W $$^%W1DICT("FIRSTPAY")_" : "
    W $$SPANBLACK_" > "_$$CATS1(NOM,I)_"</span>",!
   W " </td>",!
   W " <td>",!
    W $$^%W1DICT("NEXTPAY")_" : "
    W $$SPANBLACK_" > "_$$CATS2(NOM)_"</span>"
   W " </td>",!
   W "</tr>",!
   W "<tr><td colspan=""8""><hr></td></tr>",!
  Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


