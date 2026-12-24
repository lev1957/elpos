W4SPPY ; [ 04.02.24 15:44 ] [ 03.07.23 15:38 ] [ 24.06.22 04:34 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 S NOM=$$NOM
 I 'NOM S (STRING,SPK)=$$LK^W4LHB($G(%ARG("SPK")))
 I NOM S (STRING,SPK)=$$SPK^W4PY(NOM)
 ;
 I SPK="" D  Q
 .W "<script>",!
 . W "MsgA('SUPPLNUMBERISWRONG')",!
 . W "Back()",!
 .W "</script>",!
 ;
 I NOM,$G(%ARG("EDIT"))=2 D
 .K @$$TMPY
 .M @$$TMPY=@$$GLPY(NOM)
 ;
 D PUT^%W3DEB("W4SPPY","ARG=[%ARG")
 ;
 I $G(%ARG("ADV"))=1 D PAYMADV Q  ; -- TASHLUM MIROSH
 ;
 I $G(%ARG("SUMADV")) D SUMADV(%ARG("SUMADV"))
 ;
 I $G(%ARG("COLPM")),NOM,$$COLPM^W4PY(NOM)>%ARG("COLPM") D  Q
 .W "<script>",!
 . W "MsgA('PAYMENTSNUMBERISWRONG')",!
 . W "Back()",!
 .W "</script>",!
 ;
 I $G(%ARG("COLPM")) D
 .S $P(@$$TMPY,"\",11)=%ARG("COLPM")
 .I $D(%ARG("FIRSTNUM")) S $P(@$$TMPY@("C",1),"\",4)=%ARG("FIRSTNUM")
 .I $D(%ARG("FIRSTDAT")) S $P(@$$TMPY@("C",1),"\",5)=%ARG("FIRSTDAT")
 .I $D(%ARG("NH")) S $P(@$$TMPY,"\",4)=%ARG("NH")
 .I $D(%ARG("SUGT")) S $P(@$$TMPY,"\",10)=%ARG("SUGT")
 .I $D(%ARG("DATT")) S $P(@$$TMPY,"\",2)=%ARG("DATT")
 .I $D(%ARG("MZ")) S $P(@$$TMPY,"\",9)=%ARG("MZ")
 ;
 ;
 S CODDOC=$$CODDOC
 ;
 D KOTPY(SPK)
 ;
 D DAF1
 ;
 I $$SHOW,$D(@$$GLPY(NOM)@("H"))>9 D
 .D ^W4HBPY(SPK,NOM,1)
 ;
 ;;W "<br/>"
 ;
 I '$$PRINT D
 .W "<div id=""divbut"">"
 .W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"" align=""center"" >",!
 . W "<tr>"
 .  W "<td>"
 .  I '$$SHOW D
 ..    D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit('"_SPK_"')","color:green",",,,100")
 .  I $$SHOW D
 ..    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print('"_SPK_"','"_$$NOM_"')","color:green",",,,100")
 .  W "</td>",!
 .  W "<td>&nbsp;</td>",!
 .
 . I $$SHOW,'$G(%ARG("VIEWONLY")) D
 ..  W "<td>"
 ..   D ROUNDBUT^%W1JS("Delete",$$^%W1DICT("CANCEL"),"Delete('"_$$NOM_"')","color:black",",,,100")
 ..  W "</td>",!
 ..  W "<td>&nbsp;</td>",!
 ..
 ..  I $$NOM,$$ADV($$NOM) D
 ...  W "<td>"
 ...   D ROUNDBUT^%W1JS("Asc",$$^%W1DICT("ASCHB2TSHL"),"AscHb2Tshl('"_$$NOM_"')","color:darkblue",",,,100")
 ...  W "</td>",!
 ...  W "<td>&nbsp;</td>",!
 ..
 ..  I $$PRINTCHK($$NOM)'="" D
 ...  W "<td>"
 ...   D ROUNDBUT^%W1JS("Update",$$^%W1DICT("UPDATE"),"Update('"_$$NOM_"')","color:darkblue",",,,100")
 ...  W "</td>",!
 ...  W "<td>&nbsp;</td>",!
 ...  W "<td>"
 ...   D ROUNDBUT^%W1JS("PrintChk",$$^%W1DICT("PRINTCHK"),"PrnChk('"_$$NOM_"')","color:blue",",,,100")
 ...  W "</td>",!
 .
 . W "<td>&nbsp;</td>",!
 . W "<td>"
 .  D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
 . W "</td>",!
 . W "</tr>",!
 .W "</table>",!
 .W "</div>",!
 ;
 Q
 ;
 ;
KOTPY(SPK) ;
  N (SPK,JB,%ARG,%REM)
  N DAT S NOM=$$NOM
  ;
  I '$$SHOW D
  .S DAT=$$NEWDAT
  .W "<br />",!
  .W "<span style=""font-size:"_$$^W3FSZ(16)_""">"
  . W $$^%W1DICT("TOPAYMENT")_" "_$$RKVB($$TOPAY($S($$SHOW:NOM,1:0)),"N")
  .W "</span>"
  .W "<br /><br />",!
  .
  .W "<table dir="""_$$^%W1DIR_""" width=""80%"" >",!
  .
  .I NOM W " <tr><td colspan=""4"" style=""font-size:"_$$^W3FSZ(16)_""">"_$$^%W1DICT("PAYMENT")_" "_NOM_"</td><tr>"
  .N N,A,BANK,SNIF,HESBON
  .W " <tr>",!
  . W "<td>"
  .  W $$^%W1DICT("PAYMENTFROM")
  . W "</td>"
  . W "<td>",!
  .  W " <select id=""NH"" >",!
  .   ;;W "<option value=""0"" >"_$$^%W1DICT("ACCOUNTNOTDEFINED")_"</option>",!
  .   S N="" F  S N=$O(@$$^W4GL("W4ACNT")@(N)) Q:N=""  D
  .   . S A=$G(^(N))
  .   . S BANK=$P(A,"\")
  .   . S SNIF=$P(A,"\",3)
  .   . S HESBON=$P(A,"\",4)
  .   . W " <option value="""_N_""""
  .   .  I N=$$NH(NOM) W " selected=""selected"" "
  .   . W " >"
  .   .  W $$^%W1DICT("BANK")_BANK_" "_$$^%W1DICT("SNIF")_" "_SNIF_" "_$$^%W1DICT("ACCOUNT")_" "_HESBON
  .   . W " </option>",!
  .  W " </select>",!
  . W "</td>",!
  . W "<td>",!
  .  W $$^%W1DICT("PAYMENTDAT")
  . W "</td>",!
  .
  . W "<td>",!
  .  S TODATE=$S($$PAYMDAT(NOM):$$PAYMDAT(NOM),1:$ZD($H,"DD.MM.YY"))
  .  W $$^W4SELDAT(TODATE,30,15,"paymdate") ;
  . W "</td>",!
  .W " </tr>",!
  .D LINE
  .D SUPPLDET(SPK)
  .D LINE
  .W "<tr><td colspan=""6"" style=""font-size:"_$$^W3FSZ(14)_";text-align:center"">"_$$^%W1DICT("CHOICEIFNOTCASH")_"</td></tr>",!
  .W "<tr>",!
  . W " <td>"
  .  W $$^%W1DICT("KINDOFPAYMENT")
  . W " </td>"
  . W " <td>"
  .  D SELSUGT(NOM)
  . W " </td>"
  . W " <td>"
  .  W $$^%W1DICT("COLPM")
  . W " </td>"
  . W " <td>"
  .  N COLPM S COLPM=$$COLPM(NOM) I 'COLPM S COLPM=1
  .  W " <input type=""text"" id=""colpm"" size=""2"" maxlength=""2"" value="""_COLPM_""" onKeyUp=""ColPm()"" onClick=""this.select()"" />"
  . W " </td>"
  .W "</tr>",!
  .;;N VIS S VIS="hidden" I $$COLPM(NOM) S VIS="visible"
  .N VIS S VIS="visible"
  .W "<tr id=""firstdetails"" style=""visibility:"_VIS_""">"
  . W " <td id=""firstnm"">"
  . W $$SUGT1($G(%ARG("SUGT")))
  . W " </td>"
  . W " <td>"
  .  W " <input type=""text"" id=""first"" size=""10"" maxlength=""10"" value="""_$$FIRST(NOM)_""" />"
  . W " </td>"
  . W " <td>"
  .  W $$^%W1DICT("FIRSTPAYMENTDATE")
  . W " </td>"
  . N FIRSTDAT
  . S FIRSTDAT=$$FIRSTDAT(NOM)
  . W " <td>"
  .  W $$^W4SELDAT(FIRSTDAT,60,120,"firstdate")
  . W " </td>"
  . W " <td>"
  .  D ROUNDBUT^%W1JS("DoPaym",$$^%W1DICT("DO"),"DoPayments()","color:yellow;background-color:red",",,,60")
  . W " </td>"
  .W "</tr>"
  .W "</table>",!
  .W "<br />",!
  ;
  ;
  I $$SHOW D
  .S DAT=$$PAYMDAT(NOM)
  .D ^W4KOTHSB(NOM,SPK,DAT,"IPY")
  .W "<br />",!
  .W "<span style=""font-size:"_$$^W3FSZ(16)_""">"
  . W $$^%W1DICT("TOPAYMENT")_" "_$$RKVB($$TOPAY($S($$SHOW:NOM,1:0)),"N")
  .W "</span>"
  .W "<br /><br />",!
  .W "<table dir="""_$$^%W1DIR_""" width=""80%"" border=""0"">",!
  .W "<tr>"
  . W "<td width=""15%"" >"
  .  W $$^%W1DICT("PAYMENTDAT")
  . W "</td>"
  . W "<td>"
  .  W $$PAYMDAT(NOM)
  . W "</td>"
  . W "<td>"
  .  W $$^%W1DICT("BANK")_" : "_$$RKVB($$BANK^W4PY(NOM))_" "_$$RKVB($$BANK1^W4PY(NOM),"H")
  . W "</td>"
  . W "<td>"
  .  W $$^%W1DICT("SNIF")_" : "_$$RKVB($$SNIF^W4PY(NOM))
  . W "</td>"
  . W "<td>"
  .  W $$^%W1DICT("ACCOUNT")_" : "_$$RKVB($$HSBB^W4PY(NOM))
  . W "</td>"
  .W "</tr>",!
  .D SUPPLDET(SPK)
  .W "<tr>"
  . W "<td>"
  .  W $$^%W1DICT("AUTHNO")_$$NBSP^%L1FRM(3)_$$RKVB($$ASM^W4PY(NOM))
  . W "</td>"
  . W "<td>"
  . W "</td>"
  .W "</tr>",!
  .W "</table>",!
EKPY Q
  ;
TD W "<td width=""30%"">"
 Q
 ;
LINE ;
 W "<tr><td>&nbsp;</td></tr>"
 Q
 ;
SUPPLDET(SPK) ;
 I '$$SHOW D
 .W "<tr>"
 . W " <td>"
 .  W $$^%W1DICT("SPKNUMBER")
 . W " </td>"
 . W "<td>"
 .  W $$RKVB(SPK)
 . W " </td>"
 . W "<td>"
 .  W $$^%W1DICT("SPKNAME")
 . W " </td>"
 . W " <td>"
 .  W $$RKVB($$NAME^W4SPK(SPK),"H")
 . W " </td>"
 . W "<td>"
 .  W $$^%W1DICT("BUSINESSID")
 . W " </td>"
 . W " <td>"
 .  W $$TZ^W4SPK(SPK)
 . W " </td>"
 .W "</tr>",!
 ;
 W "<tr>"
  W " <td>"
   W $$^%W1DICT("AHNIKMAS")
  W " </td>"
  W " <td id=""ahnik"">"
   W $$RKVB($$AHNIKMAS^W4SPK(SPK),"N")
  W " </td>"
  W " <td>"
   W $$^%W1DICT("NIKMASAD")
  W " </td>"
  W " <td>"
   W $$RKVB($$NIKMASAD^W4SPK(SPK))
  W " </td>"
  W " <td width=""15%"">"
   W $$^%W1DICT("SHOTEF")
  W " </td>"
  W " <td>"
   W $$RKVB($$SHOTEF^W4SPK(SPK))
  W " </td>"
 W "<tr>"
 Q
 ;
TDLEFT ;
 W "<td "_$$INV^%W1ALIGN
 W ">&nbsp;"
 Q
 ;
SELSUGT(NOM) ;
 N SELECTED
 S SELECTED=" selected=""selected"" "
 W "<select id=""sugt"" onChange='SetSugt1()' >",!
  W "<option value=""1"" "_$S($$SUGT(NOM)=1:SELECTED,1:"")_">"_$$^%W1DICT("CHECK")_"</option>",!
  W "<option value=""2"" "_$S($$SUGT(NOM)=2:SELECTED,1:"")_">"_$$^%W1DICT("CREDITCARD")_"</option>",!
  W "<option value=""3"" "_$S($$SUGT(NOM)=3:SELECTED,1:"")_">"_$$^%W1DICT("BANKMOVING")_"</option>",!
  W "<option value=""4"" "_$S($$SUGT(NOM)=4:SELECTED,1:"")_">"_$$^%W1DICT("CASH")_"</option>",!
 W "</select>",!
 Q
 ;
DAF1 ;
  N (JB,%ARG,SPK,DAT,CMNT,BFTAX,AFTAX,SHUM,LMAM)
  S STRING=SPK
  ;
  S NOM=$$NOM
  S COLST=$G(%ARG("COLPM"))
  I COLST<1 S COLST=$$COLPM(NOM)
  ;
  I $G(%ARG("SUGT"))=4 S COLST=0
  D DIVPYM(COLST)
  ;
  W "<br />"
  W "<table id=""TblPymBt"" dir="""_$$^%W1DIR_""" width=""80%"" border=""0"" cellspacing=""0"">",!
   W "<tr>",!
   W " <td>"
    W $$^%W1DICT("PAIDCASH")_" : "
    I '$$SHOW D
    .W "<input type=""text"" size=""8"" id=""cash"" "
    .W "onClick=""FocSel(this)"" maxlength=""8"" "
    .W "onKeyUp=""ChangeSum('CASH');VisBut()"" onChange=""ChangeValue(this)"" "
    .N MZ S MZ=$$MZ(NOM)
    .W "value="""_MZ_""">"
    ;
    I $$SHOW W $$RKVB($$MZ(NOM))
   W " </td>",!
   ;
  D LINE
  W "<tr>",!
  N PAID
  W " <td style=""font-size:"_$$^W3FSZ(14)_""">"
   W $$^%W1DICT("TOTAL")_" : "
   S PAID=$$TOTPAID(NOM)
   I '$$SHOW,$G(%ARG("COLPM")) D
   .S PAID=$G(SSUM)+$G(%ARG("MZ"))
   W "<span id=""total"">"_$$RKVB(PAID,"N")_"</span>"
  W " </td>",!
  ;
  W " <td style=""font-size:"_$$^W3FSZ(14)_""">"
   W $$^%W1DICT("ITRA2PAY")_" : "
   W "<span id=""iditra"">"
   W $$RKVB($$TOPAY($S($$SHOW:NOM,1:0))-PAID,"N")
   W "</span>",!
  W " </td>"
  ;
  W "</table>",!
  W "<br />",!
  ;
 Q
 ;
 ;
DIVPYM(COLST) ;
 W "<div id=""TblPymDiv"" >",!
  I '$$SHOW D
  .W "<div id=""divchkdet"" dir="""_$$^%W1DIR_""">",!
  . N CHECKED
  . S CHECKED=""
  . I '$G(%ARG("NOCHECKED")) S CHECKED=" checked=""checked"" "
  . W $$^%W1DICT("CHECKFIELDSFILLING")_" <input type=""checkbox"" id=""chkdet"" "_CHECKED_" >"
  .W "</div>",!
 ;
 W "<br>"
 W "<table id=""TblPymBd"" dir="""_$$^%W1DIR_""" width=""70%"" border=""1"" cellspacing=""0"">",!
  ;
  W $$TRTH
  ;
  S NOM=$$NOM
  ;
  I '$$SHOW D
  .S SSUM=0
  .S SNIC=0
  .S SNET=0
  .S SUMCH=0
  .F I=1:1:COLST D
  ..W "<tr align=""center"" >"_$$STPY(I)_"</tr>",!
  ..S SSUM=SSUM+$$SUM($$NOM,I)
  ..S SNIC=SNIC+$$NICUY($$NOM,I)
  ..S SNET=SNET+$$NETTO($$NOM,I)
  .;---------------------------- TOTALS
  .W "<tr>"
  . W " <td "_$$^%W1ALIGN_" id=""sumch"" >"_$$^%W1DICT("TOTAL")_"&nbsp; "_$$RKVB(SSUM,"N")_"</td>"
  . W " <td "_$$^%W1ALIGN_" id=""sumnic"" >"_$$RKVB(SNIC,"N")_"</td>"
  . W " <td "_$$^%W1ALIGN_" id=""sumnetto"" >"_$$RKVB(SSUM-SNIC,"N")_"</td>"
  .W "</tr>",!
  ;
  I $$SHOW D
  .S SUMCH=0
  .F I=1:1 Q:'$D(@$$GLPY(NOM)@("C",I))  W $$TRVW(NOM,I)
  .
  .N SUMCH S SUMCH=$$SUMTS(NOM) ;
  .W "<tr>"
  . W " <td "_$$^%W1ALIGN_" id=""sumch"" >"_$$^%W1DICT("TOTAL")_"&nbsp; "_$$RKVB(SUMCH,"N")_"</td>"
  . W " <td "_$$^%W1ALIGN_" id=""sumnic"" >"_$$RKVB($$NIKMAS(NOM),"N")_"</td>"
  . W " <td "_$$^%W1ALIGN_" id=""sumnetto"" >"_$$RKVB(SUMCH-$$NIKMAS(NOM),"N")_"</td>"
  .W "</tr>",!
  ;
  W "</table>",!
  W "</div>",! ; ----------- END PAYMTBLDIV
  Q
  ;
  ;
TRTH(STAM) ;
  N ST
  S ST="<tr>"
  S ST=ST_"<th>"_$$^%W1DICT("SUM")_"</th>"
  S ST=ST_"<th>"_$$^%W1DICT("NIKMAS")_"</th>"
  S ST=ST_"<th>"_$$^%W1DICT("NETTO")_"</th>"
  S ST=ST_"<th id=""sugt1"">"_$$SUGT1($$SUGT(NOM),1)_"</th>"
  ;
  S ST=ST_"</th>"
  S ST=ST_"<th>"_$$^%W1DICT("TODATE")_"</th>"
  S ST=ST_"</tr>"
 Q ST
 ;
TRVW(NOM,I) ;
 N ST
 S ST="<tr>"
 S ST=ST_" <td dir=""LTR"" "_$$^%W1ALIGN_" >"_$$RKV($$SUM(NOM,I),"N")_"&nbsp;&nbsp;&nbsp;</td>" S SUMCH=SUMCH+$$SUM(NOM,I)
 S ST=ST_" <td>"_$$RKV($$NICUY(NOM,I))_"</td>"
 S ST=ST_" <td>"_$$RKV($$NETTO(NOM,I))_"</td>"
 S ST=ST_" <td>"_$$RKV($$CHECK(NOM,I))_"</td>"
 S ST=ST_" <td align=""center"" >"_$$RKV($$DATPR(NOM,I))_"</td>"
 S ST=ST_"</tr>"
 Q ST
 ;
STPY(I) ;
 I $$NOM,$D(@$$^W4GL("W4TSHL")@($$NOM,"C",I,"PC")) Q $$TRVW($$NOM,I)
 ;
 S ST="<td ><input type=""text"" size=""9"" id=""sum"_I_""" maxlength=""10"" onClick=""FocSel(this)"" onKeyUp=""ChangeSum('"_I_"')"" onChange=""ChangeValue('"_I_"','1')"" value="""_$$SUM($$NOM,I)_"""></td>"
 S ST=ST_"<td ><input type=""text"" size=""8"" id=""nicuy"_I_""" maxlength=""8"" readonly=""readonly"" value="""_$$NICUY($$NOM,I)_"""></td>"
 S ST=ST_"<td ><input type=""text"" size=""9"" id=""netto"_I_""" maxlength=""9"" readonly=""readonly"" value="""_$$NETTO($$NOM,I)_"""></td>"
 N READONLY S READONLY=""
 I $$SUGT($$NOM)>1 S READONLY=" readonly=""readonly"" "
 S ST=ST_"<td ><input type=""text"" "_READONLY_" size=""10"" id=""check"_I_""" maxlength=""9"" onChange=""ChangeValue('"_I_"','4')"" onClick=""FocSel(this)"" value="""_$$CHECK($$NOM,I)_"""></td>"
 ;;S %W1DAT("CHANGE")=" ChangeValue('"_I_"','5') "
 S ST=ST_"<td dir=""LTR"" onClick=""ChangeValue('"_I_"','5')"" >"_$$STDT^%W1DAT("DATPR"_I,"",$$DATPR($$NOM,I))_"</td>"
 Q ST
 ;
RKVB(VL,PR)
 Q "<span style=""font-weight:bold"">"_$$RKV($G(VL),$G(PR))_"</span>"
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
PUTC(PRM) ;
 N (JB,PRM,%ARG,%REM)
 S SH=$P(PRM,";") I 'SH Q 0
 S ST=$P(PRM,";",2)
 S @$$TMPY@("C",SH)=$TR(ST,"~","\")
 Q 1
 ;
 ;
PUTTMP(PRM) ;
 N (JB,%ARG,PRM)
 I '$D(@$$TMPY) Q "NOSPKNMB"
 ;
 S COLPM=$P(PRM,";",2)
 S FIRSTDAT=$P(PRM,";",3)
 S FIRSTNUM=$P(PRM,";",4)
 S NH=$P(PRM,";",5) I 'NH Q "NONH;NH"
 S PAYMDAT=$P(PRM,";",6) I PAYMDAT="" Q "NOPAYMDAT;paymdate"
 S SUGT=$P(PRM,";",7)
 S MZ=$P(PRM,";",8)
 S BDIKA=$P(PRM,";",9)
 ;
 S SUMCH=0
 S SUMB=0
 ;
 S ER=""
 S MC="SUM~NIKMAS~NETTO~CHECK~DATPR"
 S ID="sum~nicuy~netto~check~DATPR"
 ;
 K CHK
 F SH=1:1 Q:'$D(@$$TMPY@("C",SH))  D  Q:$L(ER)
 .N ST S ST=$G(^(SH))
 .S ST=$$CNWEB^%L1FRM(ST)
 .F J=1:1:$L(MC,"~") D  Q:$L(ER)
 ..N VL S VL=$P(ST,"\",J),IDJ=$P(ID,"~",J)
 ..S @$P(MC,"~",J)=VL
 ..I BDIKA D
 ...I VL="",J'=2 S ER="NO"_$P(MC,"~",J)_";"_IDJ_SH_$S(IDJ["DAT":"IDdd",1:"") Q
 ...I $P(MC,"~",J)="DATPR",$E(VL,1,2)<1!($E(VL,1,2)>31)!($E(VL,1,2)'?2N) S ER="DATERR"_";"_$P(ID,"~",J)_SH_"IDdd" Q
 ...I $P(MC,"~",J)="DATPR",$E(VL,4,5)<1!($E(VL,4,5)>12)!($E(VL,4,5)'?2N) S ER="DATERR"_";"_$P(ID,"~",J)_SH_"IDmm" Q
 ...I $P(MC,"~",J)="DATPR",$E(VL,7,8)'?2N S ER="DATERR"_";"_$P(ID,"~",J)_SH_"IDyy" Q
 ...I $P(MC,"~",J)="CHECK",VL,$D(CHK(VL)),SUGT=1 S ER="SAMECHECK;"_$P(ID,"~",J)_SH Q
 ...N OLDT I SUGT=1 S OLDT=$$CHECKINUSE(SH) I OLDT,+OLDT'=$$NOM D  Q
 ....N NT,CH S NT=+OLDT,CH=$P(OLDT,",",2)
 ....S ER="CHECKINUSE;"_CH_"<>"_NT_";"_$P(ID,"~",J)_SH
 ...I $P(MC,"~",J)="CHECK",VL S CHK(VL)=""
 .
 .I 'SUM,$G(CHECK)!$G(DATPR) S ER="NOSUM;sum"_SH Q
 ;
 I SUGT=4 D
 .I 'MZ S ER="NOSUM;cash" Q
 .S ER=""
 ;
 S SUMTS=$$SUMTS(0)
 ;;I SUMTS-.1>$$TOPAY(0) S ER="PAIDTOOMUCH" ; -->23/06/22
 ;
 I $L(ER) Q ER
 ;
 S COLST=SH-1
 ;
 D PUT^%W3DEB("W4SPPY-PUTTMP","PRM=PRM")
 ;
 I NH D
 .N AC S AC=$G(@$$^W4GL("W4ACNT")@(NH))
 .S BANK=$P(AC,"\",1)
 .S BANK1=$P(AC,"\",2)
 .S SNIF=$P(AC,"\",3)
 .S HESB=$P(PRM,"\",4)
 .S $P(@$$TMPY,"\",21)=BANK
 .S $P(@$$TMPY,"\",22)=BANK1
 .S $P(@$$TMPY,"\",23)=SNIF
 .S $P(@$$TMPY,"\",24)=HESB
 ;
 S $P(@$$TMPY,"\",2)=PAYMDAT
 S $P(@$$TMPY,"\",4)=NH
 S $P(@$$TMPY,"\",9)=MZ
 ;
 S $P(@$$TMPY,"\",8)=$$SUMPAID(0)
 ;
 I SUGT=1 S $P(@$$TMPY,"\",12)=SUMTS ; - CHECK
 I SUGT=2 S $P(@$$TMPY,"\",13)=SUMTS ; - CA
 I SUGT=3 S $P(@$$TMPY,"\",14)=SUMTS ; - HAAV BANK
 I SUGT=4 S $P(@$$TMPY,"\",15)=SUMTS ; - KEVA
 ;
 S $P(@$$TMPY,"\",16)=$$SUMNIC(0)
 ;
 L  ;
 ;
PUTTMPE ;
 Q 1
 ;
 ;
PUT(NUMBER) ;
 N (JB,%ARG,NUMBER)
 N FRST S FRST="" S SUGT=""
 ;
 I NUMBER[";" D
 .S FRST=$P(NUMBER,";",2)
 .S SUGT=$P(NUMBER,";",3)
 .S NUMBER=$P(NUMBER,";",1)
 ;
 N SPK,SPK1,SPK,SPK10
 I $G(NUMBER) D CLR(NUMBER) D
 .S SPK0=$$SPK^W4PY(NUMBER)
 .S SPK10="" I SPK S SPK1=$$NAME^W4SPK(SPK)
 ;
 I '$G(NUMBER) S NUMBER=$O(@$$GLPY(999999),-1)+1
 ;
 K @$$GLPY(NUMBER)
 M @$$GLPY(NUMBER)=@$$TMPY
 ;
 I '$D(@$$GLPY(NUMBER)@("H")) S @$$GLPY(NUMBER)@("ADV")=$H
 I SUGT=3 S @$$GLPY(NUMBER)@("ASM")=FRST
 ;
 S SPK=$$SPK^W4PY(NUMBER)
 S SPK1="" I SPK S SPK1=$$NAME^W4SPK(SPK)
 I SPK="",SPK0'="" S SPK=SPK0,SPK1=SPK10
 ;
 I '$P($G(@$$GLPY(NUMBER)),"\") D
 .S $P(@$$GLPY(NUMBER),"\")=SPK
 .S $P(@$$GLPY(NUMBER),"\",3)=SPK1
 ;
 N N S N="" F  S N=$O(@$$GLPY(NUMBER)@("C",N))  Q:N=""  D
 .N A S A=$G(^(N))
 .S CHK=$P(A,"\")
 ;
 I 1; ???
 D ^%S3GLSV($$GLPY(NUMBER),$$^W4FGIB)
 ;
 N PAID S PAID=$$TOTPAID^W4PY(NUMBER)
 N HBPAY,HBPAID
 ;
 N N S N="" F  S N=$O(@$$GLPY(NUMBER)@("H",N))  Q:N=""  D  Q:PAID'>0
 .S HBPAY=+$G(^(N))-$P(^(N),"\",3)
 .S HBPAID=$S(PAID'<HBPAY:HBPAY,1:PAID)
 .S $P(^(N),"\",2)=HBPAID
 .N CODDOC S CODDOC="IHB"
 .N HB S HB=N
 .I N<0 S CODDOC="IHBZ",HB=-N
 .I '$D(@$$^W4GL("W4INP")@(SPK,CODDOC,HB)) Q
 .N A S A=$G(^(HB)) Q:$P(A,"\",1,5)?.P
 .
 .S $P(@$$^W4GL("W4INP")@(SPK,CODDOC,HB),"\",19)=$P($G(@$$^W4GL("W4INP")@(SPK,CODDOC,HB)),"\",19)+HBPAID
 .N NPY S NPY=$P($G(@$$^W4GL("W4INP")@(SPK,CODDOC,HB)),"\",20)
 .S $P(@$$^W4GL("W4INP")@(SPK,CODDOC,HB),"\",20)=$S($L(NPY):NPY_",",1:"")_HBPAID_":"_NUMBER
 .D ^%S3GLSV($$^W4GL("W4INP")_"("""_SPK_""","""_CODDOC_""","""_HB_""")",$$^W4FGIB)
 .S PAID=PAID-HBPAID
 ;
 Q NUMBER
 ;
 ;
CLR(NUMBER) ;
 N PAID S PAID=$$TOTPAID^W4PY(NUMBER)
 N SPK S SPK=$$SPK^W4PY(NUMBER)
 N HBPAY,HBPAID
 N N S N="" F  S N=$O(@$$GLPY(NUMBER)@("H",N))  Q:N=""  D
 .N CODDOC S CODDOC="IHB"
 .S HBPAID=$P(^(N),"\",2)
 .N HB S HB=N
 .I N<0 S CODDOC="IHBZ",HB=-N
 .
 .I $D(@$$^W4GL("W4INP")@(SPK,CODDOC,HB)) D
 ..S $P(@$$^W4GL("W4INP")@(SPK,CODDOC,HB),"\",19)=$P($G(@$$^W4GL("W4INP")@(SPK,CODDOC,HB)),"\",19)-HBPAID
 ..N ST,TS S ST=$P($G(@$$^W4GL("W4INP")@(SPK,CODDOC,HB)),"\",20)
 ..N OK S OK=0
 ..N J F J=1:1:$L(ST,",")  S TS=$P(ST,",",J) I $P(TS,":",2)=NUMBER S OK=J
 ..I OK D
 ...N ST1,ST2
 ...S ST1=$P(ST,",",1,OK-1)
 ...S ST2=$P(ST,",",OK+1,255)
 ...S ST=ST1_$S($L(ST1)&$L(ST2):",",1:"")_ST2
 ..S $P(@$$^W4GL("W4INP")@(SPK,CODDOC,HB),"\",20)=ST
 .
 .S $P(@$$GLPY(NUMBER)@("H",N),"\",2)=0
 Q
 ;
 ;
DELETE(NUMBER) ;
 N (JB,%REM,NUMBER)
 I '$G(NUMBER) Q "NONUMBER"
 D CLR(NUMBER)
 M @$$^W4GL("W4TSHLD")@(NUMBER)=@$$GLPY(NUMBER)
 D ^%S3GLSV($$^W4GL("W4TSHLD")_"("""_NUMBER_""")",$$^W4FGIB)
 K @$$GLPY(NUMBER)
 D ^%S3GLSV($$GLPY(NUMBER),$$^W4FGIB,"K")
 Q 1
 ;
 ;
GLHB(NOM) ;
 Q $$^W4GLS_"(SPK,""IHB"",NOM)"
 ;
 ;
 ;
GETKOT(STRING,NOM) ;
 N A S A=$G(@$$GLPY(NOM))
 S ORGTIME=$ZD($P(A,"\",13),"DD.MM.YY  24:60")
 I ORGTIME="" S ORGTIME=$$^%L1DC($P(A,"\",4),1)
 S SPKNAME=$P(A,"\",3)
 I SPKNAME="" S SPKNAME=$$NAME^W4SPK(STRING)
 S SPKKTV=$$KTVM^W4SPK(STRING)
 Q
 ;
NH(NOM) ;
 I $$SHOW Q $$NH^W4PY(NOM)
 N NH 
 I '$G(%ARG("NH")) D  Q NH
 .S NH=$P($G(@$$TMPY),"\",4)
 .I 'NH,$G(NOM) S NH=$$NH^W4PY(NOM)
 Q %ARG("NH")
 ;
SUGT(NOM) ;
 I $$SHOW Q $$SUGT^W4PY(NOM)
 N SUGT
 I '$G(%ARG("SUGT")) D  Q SUGT
 .S SUGT=$P($G(@$$TMPY),"\",10)
 .I $G(NOM),'SUGT S SUGT=$$SUGT^W4PY(NOM)
 Q %ARG("SUGT")
 ;
SUGT1(SUGT,PR) ;
 I SUGT=2 Q $$^%W1DICT("ASH4")
 I SUGT=3 Q $$^%W1DICT("BANKMOVING")
 I '$G(PR) Q $$^%W1DICT("FIRSTCHECKNUMBER")
 I $G(PR) Q $$^%W1DICT("CHECKNUMBER")
 ;
COLPM(NOM) ;
 I $$SHOW Q $$COLPM^W4PY(NOM)
 I $G(%ARG("COLPM")) Q %ARG("COLPM")
 N COLPM S COLPM=$P($G(@$$TMPY),"\",11)
 I 'COLPM,$G(NOM) S COLPM=$$COLPM^W4PY(NOM)
 Q COLPM
 ;
FIRST(NOM) ;
 N FIRST
 I $$SHOW Q $$FIRST^W4PY(NOM)
 I '$G(%ARG("FIRSTNUM")) D  Q FIRST
 .S FIRST=$P($G(@$$TMPY@("C",1)),"\",4)
 .I 'FIRST,$$SUGT(+$G(NOM))<2 S FIRST=$G(@$$^W4GL("W4TSHL"))+1
 Q %ARG("FIRSTNUM")
 ;
FIRSTDAT(NOM) ;
 I $$SHOW Q $$FIRSTDAT^W4PY(NOM)
 I $G(%ARG("FIRSTDAT")) Q %ARG("FIRSTDAT")
 N FDAT S FDAT=$P($G(@$$TMPY@("C",1)),"\",5)
 I FDAT Q FDAT
 S FDAT=$S($$PAYMDAT(NOM):$$PAYMDAT(NOM),1:$ZD($H,"DD.MM.YY"))
 Q $$^%L1DC($$^%L1DC(FDAT,3)+$$SHOTEF^W4SPK(SPK),1)
 ;
 ;
BANK(NOM) ;
 I $$SHOW Q $$BANK^W4PY(NOM)
 Q $P($G(@$$TMPY),"\",21)
 ;
BANK1(NOM) ;
 I $$SHOW Q $$BANK1^W4PY(NOM)
 Q $P($G(@$$TMPY),"\",22)
 ;
SNIF(NOM) ;
 I $$SHOW Q $$SNIF^W4PY(NOM)
 Q $P($G(@$$TMPY),"\",23)
 ;
HSBB(NOM) ;
 I $$SHOW Q $$HSBB^W4PY(NOM)
 Q $P($G(@$$TMPY),"\",24)
 ;
NEWDAT(STAM) ;
 Q $ZD($H,"DD.MM.YY")
 ;
MZ(NOM) ;
 I $$SHOW Q $$MZ^W4PY(NOM)
 I $G(%ARG("MZ"))="" Q $J($P($G(@$$TMPY),"\",9),2,2)
 Q %ARG("MZ")
 ;
SUMCH(NOM) ;
 I $$SHOW Q $$SUMCH^W4PY(NOM)
 I $$SUGT(NOM)=1 Q $$SUMTS(0)
 Q 0
 ;
SUMCA(NOM) ;
 I $$SHOW Q $$SUMCA^W4PY(NOM)
 I $$SUGT(NOM)=2 Q $$SUMTS(0)
 Q 0
 ;
SUMB(NOM) ;
 I $$SHOW Q $$SUMB^W4PY(NOM)
 I $$SUGT(NOM)=3 Q $$SUMTS(0)
 Q 0
 ;
SUMKEVA(NOM) ;
 I $$SHOW Q $$SUMKEVA^W4PY(NOM)
 I $$SUGT(NOM)=4 Q $$SUMTS(0)
 Q 0
 ;
NIKMAS(NOM) ;
 I $$SHOW Q $$NIKMAS^W4PY(NOM)
 Q $$SUMNIC(0)
 ;
PAYMDAT(NOM) ;
 I $$SHOW Q $$PAYMDAT^W4PY(NOM)
 I '$G(%ARG("DATT")) Q $P($G(@$$TMPY),"\",2)
 Q %ARG("DATT")
 ;
 ;
NOM(STAM) ;
 I $G(%ARG("NOM")) Q %ARG("NOM")
 Q 0
 ;
EDIT(STAM) ;
 I $G(%ARG("EDIT")) Q %ARG("EDIT")
 Q 0
 ;
PRINT(STAM) ;
 I $G(%ARG("PRINT")) Q %ARG("PRINT")
 Q 0
 ;
SHOW(STAM)
 I '$$NOM!$$EDIT Q 0
 Q 1
 ;
TMPY(STAM) ;
 Q $$^W4MAIN("TMPY")
 ;
SPANBLACK(VL) ;
 Q "<span dir=""LTR"" "_$$^%W1ALIGN_" style=""color:"_$S($G(VL)<0:"red",1:"black")_""""
 ;
TOPAY(NOMPY) ;
 I '$G(NOMPY)!$$EDIT Q $P($G(@$$TMPY),"\",7)
 Q $P($G(@$$GLPY(NOMPY)),"\",7)
 ;
 ;
ITRAPY(NOMPY) ;
 Q $$TOPAY(NOMPY)-$$SUMPAID(NOMPY)
 ;
TOTPAID(NOMPY) ;
 I '$G(NOMPY) Q $$SUMPAID(NOMPY)
 Q $P($G(@$$GLPY(NOMPY)),"\",8)
 ;
SUMPAID(NOMPY) ;
 Q $$SUMTS(NOMPY)+$$MZ(NOMPY)
 ;
SUMTS(NOMPY) ;
 N SSUM,I,N S SSUM=0
 D
 .I '$G(NOMPY)!$$EDIT D  Q
 ..F I=1:1 Q:'$D(@$$TMPY@("C",I))  S SSUM=SSUM+$G(^(I))
 .S N="" F  S N=$O(@$$GLPY(NOMPY)@("C",N)) Q:N=""  D
 ..S SSUM=SSUM+$G(^(N))
 Q SSUM
 ;
SUMNIC(NOMPY) ;
 N SSUM,I,N S SSUM=0
 D
 .I '$G(NOMPY)!$$EDIT D  Q
 ..F I=1:1 Q:'$D(@$$TMPY@("C",I))  S SSUM=SSUM+$$NICUY(0,I)
 .S N="" F  S N=$O(@$$GLPY(NOMPY)@("C",N)) Q:N=""  D
 ..S SSUM=SSUM+$$NICUY(NOMPAY,I)
 Q SSUM
 ;
UPDHB(A,NOMPY,NDLM1,NDLM2) ;
 N PYO,SUMO
 S PYO=$P(A,"\",NDLM2)
 S SUMO=$P(A,"\",NDLM1)
 S PYO=","_PYO_","
 S PYO=$P(PYO,","_NOMPY_",")_","_$P(PYO,","_NOMPY_",",2)
 S:$E(PYO)="," PYO=$E(PYO,2,120)
 S:$E(PYO,$L(PYO))="," PYO=$E(PYO,1,$L(PYO)-1)
 S $P(A,"\",NDLM1)=$J(SUMO-SUM,2,2)
 S $P(A,"\",NDLM2)=PYO
 Q A
 ;
CODDOC(STAM) ;
 Q "IPY"
 ;
SUM(NOM,I) ;
 N COLPM,SUM,SUMCH S COLPM=$G(%ARG("COLPM"))
 S SUM=$P($G(@$$GLPY(NOM)@("C",I)),"\",1)
 I $$SHOW Q $J(SUM,2,2)
 I $G(NOM),SUM Q SUM
 I $G(NOM) D  Q SUM
 .S SUM=$J($$TOPAY(0)-$$MZ(0)-$$SUMCH^W4PY(NOM)/(COLPM-$$COLPM^W4PY(NOM)),2,2)
 .I SUM<0 S SUM=""
 .S $P(@$$TMPY@("C",I),"\",1)=SUM
 ;
 I 'COLPM Q $P($G(@$$TMPY@("C",I)),"\",1)
 ;
 S SUMCH=$$TOPAY(0)-$$MZ(0)
 S SUM=$J(SUMCH/COLPM,2,2)
 N SUMP S SUMP=$J(SUMCH/COLPM,2,2)*(COLPM-1)
 I I=COLPM S SUM=$J(SUMCH-SUMP,2,2)
 S $P(@$$TMPY@("C",I),"\",1)=SUM
 Q SUM
 ;
NICUY(NOM,I) ;
 N NIC S NIC=$P($G(@$$GLPY(NOM)@("C",I)),"\",2)
 I $$SHOW Q NIC
 I $G(NOM),NIC Q NIC
 N AHNIK S AHNIK=$G(%ARG("AHNIK"))
 I AHNIK="" Q NIC
 S NIC=$J($$SUM(NOM,I)*AHNIK/(100+AHNIK),2,2)
 S $P(@$$TMPY@("C",I),"\",2)=NIC
 Q NIC
 ;
NETTO(NOM,I) ;
 N NETTO S NETTO=$P($G(@$$GLPY(NOM)@("C",I)),"\",3)
 I $$SHOW Q NETTO
 I $G(NOM),NETTO Q NETTO
 S NETTO=$$SUM(NOM,I)-$$NICUY(NOM,I)
 S $P(@$$TMPY@("C",I),"\",3)=NETTO
 Q NETTO
 ;
CHECK(NOM,I) ;
 N NUM S NUM=$P($G(@$$GLPY(NOM)@("C",I)),"\",4)
 I $$SHOW Q NUM
 I $G(NOM),NUM Q NUM
 I $G(%ARG("SUGT"))=3 S NUM="BANK" G CHECKE
 I $G(%ARG("FIRSTNUM"))="" S NUM=$P($G(@$$TMPY@("C",I)),"\",4) G CHECKE
 I $G(%ARG("SUGT"))=1 S NUM=%ARG("FIRSTNUM")+I-1 G CHECKE
 I $G(%ARG("SUGT"))=2 S NUM=%ARG("FIRSTNUM") G CHECKE
 Q ""
CHECKE S $P(@$$TMPY@("C",I),"\",4)=NUM Q NUM
 ;
DATPR(NOM,I) ;
 N DAT,DD,MM,YY,DD1,MM1,YY1,DTPR
 S DTPR=$P($G(@$$GLPY(NOM)@("C",I)),"\",5)
 I $$SHOW Q DTPR
 I $G(NUM),DTPR Q DTPR
 ;
 I '$G(%ARG("FIRSTDAT")) Q DTPR
 S DAT=%ARG("FIRSTDAT")
 S DD=$E(DAT,1,2)
 S MM=$E(DAT,4,5)
 S YY=$E(DAT,7,8)
 S MM1=$S(MM+I-1<13:$TR($J(MM+I-1,2)," ",0),1:$TR($J(MM+I-1.1#12+.1,2)," ",0))
 S YY1=$S(MM+I-1<13:YY,1:YY+((MM+I-1.1)\12))
 S DD1=DD
 I DD=29,+MM1=2 S DD1=28
 N DTPR S DTPR=DD1_"."_MM1_"."_YY1
 S $P(@$$TMPY@("C",I),"\",5)=DTPR
 Q DTPR
 ;
GLPY(NUMBER) ;
 Q $$^W4GL("W4TSHL")_"("""_NUMBER_""")"
 ;
PAYMADV ; 
 W "<br><br><br>",!
 W "<div dir="""_$$^%W1DIR_""">",!
 W " <span style=""font-size:"_$$^W3FSZ_""">"
  W $$^%W1DICT("TOPAY")
 W " </span>",!
 W " &nbsp;&nbsp;"
 W "<input type=""text"" id=""topay"" size=""8"" style=""font-size:"_$$^W3FSZ_""" onFocus=""this.select()"" >",!
 W " &nbsp;&nbsp;"
 D ^W4BUTTON("sbm","SUBMIT","SubmSum()","color:green")
 W $$NBSP^%L1FRM(4)
 D ^W4BUTTON("back","BACK","Back()","color:red")
 W "</div>",!
 Q 
 ;
SUMADV(SUM) ;
 N TMPY S TMPY=$$TMPY
 N SPK 
 S SPK=$S($G(%ARG("EDIT")):$$SPK^W4SPY($$NOM),1:$G(%ARG("SPK")))
 S $P(@TMPY,"\")=SPK
 N NAME S NAME=$$NAME^W4SPK(SPK)
 S $P(@TMPY,"\",3)=NAME
 S $P(@TMPY,"\",7)=SUM
 N AHNIK S AHNIK=$$AHNIKMAS^W4SPK(SPK)
 S $P(@TMPY,"\",17)=AHNIK
 N TOKNIK S TOKNIK=$$NIKMASAD^W4SPK(SPK)
 S $P(@TMPY,"\",18)=TOKNIK
 N YA S YA=$$SHOTEF^W4SPK(SPK)
 S $P(@TMPY,"\",19)=YA
 Q
 ;
TIKPY ; 
 N N S N="" F  S N=$O(@$$GLPY(N)) Q:N=""  D TIKPY1(N) ;
 Q
 ;
 ;
TIKPY1(N) ;
 N W4INP S W4INP=$$^W4GL("W4INP")
 N GLPY S GLPY=$$GLPY(N)
 N A,SPK,HB,HDHB
 S SPK=$P($G(@GLPY),"\") Q:'SPK
 ;
 S HB="" F  S HB=$O(@GLPY@("H",HB)) Q:HB=""  D 
 .S A=$G(^(HB)) Q:'A
 .S IND="IHB"
 .S HB1=HB I HB<0 S IND="IHBZ",HB1=-HB
 .S HDHB=$G(@W4INP@(SPK,IND,HB1)) Q:HDHB=""
 .I '$P(HDHB,"\",19),'$P(HDHB,"\",20) D
 ..S $P(@W4INP@(SPK,IND,HB1),"\",19)=$P(@W4INP@(SPK,IND,HB1),"\",19)+A
 ..S $P(@W4INP@(SPK,IND,HB1),"\",20)=+A_":"_N
 Q 
 ;
PRINTCHK(NOM) ; 
 N (JB,%ARG,%REM,NOM)
 I '$$PRINTCHK^W4PRM Q ""
 S GL=$$^W4GL("W4TSHL")
 S OU="",A=""
 S TS=$G(@GL@(NOM))
 S SPK=$P(TS,"\",1)
 S AHN=$P(TS,"\",17)
 S N="" F  S N=$O(@GL@(NOM,"C",N)) Q:N=""  D  I A'="" S OU=NOM_"\"_N_"\"_A Q
 .S A=$G(^(N))
 .I $D(^(N,"PC")) S A="" Q
 .I $P(TS,"\",10)'=1 S A="" Q  ; SUGT
 .S $P(A,"\",6)=AHN
 .S $P(A,"\",7)=SPK
 I $E(OU,$L(OU))=";" S OU=$E(OU,1,$L(OU)-1)
 Q $TR(OU,"\","^")
 ;
CHECKINUSE(SH) ; 
 N (JB,%ARG,SH)
 S NOMCHK=$P($G(@$$TMPY@("C",SH)),"\",4)
 S GL=$$^W4GL("W4TSHL")
 S NT=0
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D  Q:NT
 .S N1="" F  S N1=$O(@GL@(N,"C",N1)) Q:N1=""  D  Q:NT
 ..S B=$$SPA^%L1FRM($G(^(N1)))
 ..I NOMCHK=$P(B,"\",4) S NT=N Q
 Q NT_","_NOMCHK
 ;
CHNSUM(PRM) ; 
 N (JB,PRM)
 D PRS^%L1FRM(PRM,"SH;SUM;NIK;NET",";") 
 I '$G(SH) Q 0
 S $P(@$$TMPY@("C",SH),"\",1)=SUM
 S $P(@$$TMPY@("C",SH),"\",2)=NIK
 S $P(@$$TMPY@("C",SH),"\",3)=NET
 Q 1 
 ;
ADV(NOM) ; 
 I '$D(@$$GLPY(NOM)@("H")) Q 1
 I $D(@$$GLPY(NOM)@("ADV")) Q 1
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
