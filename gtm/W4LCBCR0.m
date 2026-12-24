W4LCBCR ; [ 12.12.09 09:31 ] [ 28.09.09 09:44 ] [ 27.09.09 20:23 ]
 N (JB,%ARG,%REM)
 S (STRING,LKH)=$G(%ARG("LKH"))
 D PUT^%W3DEB("W4LCBCR","ARG=[%ARG")
 ;
 D KOTCB(LKH)
 ;
 D DAF1
 ;
 D GLCBHB^W4CBHB
 ;
 I $$NOM,$G(%ARG("PRINT")),$D(@GLCBHB@($$NOM))>9 D
 .W "<p style=""page-break-before:always"">",!
 .D ^W4CBHB(LKH,$$NOM,1)
 ;
 W "<br/>"
 ;
 I '$G(%ARG("PRINT")) D
 .W "<div id=""divbut"">"
 .W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
 . W "<tr>"
 .  W "<td>"
 .  I '$$NOM D
 ..    D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDPRINT"),"Submit('"_LKH_"')","color:green",",,,100")
 .  I $$NOM D
 ..    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print('"_LKH_"','"_$$NOM_"')","color:green",",,,100")
 .  W "</td>",!
 .  W "<td>&nbsp;</td>",!
 .
 . I $$NOM,'$$^W4DELCB($$NOM) D
 .. I '$G(%ARG("SHOW")) D
 ...  W "<td>"
 ...   D ROUNDBUT^%W1JS("Delete",$$^%W1DICT("CANCEL"),"Delete()","color:black",",,,100")
 ...  W "</td>",!
 ..  W "<td>&nbsp;</td>",!
 .
 . I $D(@GLCBHB@($$NOM))>9 D
 ..  W "<td>"
 ..   D ROUNDBUT^%W1JS("ShowInvoices",$$^%W1DICT("SHOWINVOICES"),"ShowInvoices('"_LKH_"','"_$$NOM_"')","color:darkblue",",,,200")
 ..  W "</td>",!
 ..  W "<td>&nbsp;</td>",!
 .
 . I $$ITRACB($$NOM) D
 . . W "<td>"
 . .  D ROUNDBUT^%W1JS("CloseInvoices",$$^%W1DICT("CLOSEINVOICES"),"CloseInvoices('"_$$NOM_"')","color:darkblue",",,,200")
 . . W "</td>",!
 .  W "<td>&nbsp;</td>",!
 .  W "<td>"
 .   D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
 .  W "</td>",!
 . W "</tr>",!
 .W "</table>",!
 .W "</div>",!
 Q
 ;
 ;
KOTCB(LKH) ;
  N DAT
  I '$G(%ARG("W4LKH")) D ^W4IN S DAT=$ZD(P1DZ,"DD.MM.YY")
  I $G(%ARG("W4LKH")) S DAT=$ZD($H,"DD.MM.YY")
  D ^W4KOTHSB(LKH,DAT,"CB")
  Q
  ;
  N STRING S STRING=LKH
  D ^W4IN
  N DAT S DAT=$ZD(P1DZ,"DD.MM.YY")
  D GLCB,KOT
  W "<div align=""center"">",!
  W "<table border=""0"" width=""60%"" dir="""_$$^%W1DIR_""">",!
  D LINE
  W "<tr>"
     W "<td colspan=""4"" align=""center"" style="""_$$STYLERKV()_""">"_$$H2U^%L1FRM(MYKTV)_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
     W "<td width=""15%"">" W $$^%W1DICT("TEL")_"</td>"
     W "<td style="""_$$STYLERKV_""">"_MYTEL_"</td>"
     W "<td>"_$$^%W1DICT("MYESEK")_"</td>",!
     W "<td align=""right"" style="""_$$STYLERKV()_""">"_MYESEK_"</td>"
  W "</tr>",!
  ;
  W "<tr><td colspan=""3"" style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""" id=""receiptnumber"">"_$$^%W1DICT("RECEIPTNMB")_" "_$G(%ARG("NOM"))_"</td>",!
  W "<td id=""makor"" style=""color:gray;font-size:"_$$^W3FSZ(18)_""">"_$S($G(%ARG("MAKOR"))!'$$NOM:$$^%W1DICT("ORIGINAL"),1:$$^%W1DICT("THECOPY"))_"</td>"
  W "</tr>",!
  ;
  S LKHNAME=$$LKH^W4L(LKH)
  S LKHKTV=$$KTVM^W4L(LKH)
  S LKHTEL=$$TEL^W4L(LKH)
  I LKHTEL="",$L(LKH)>6 S LKHTEL=$$TEL^W4LHB(LKH)
  ;
  I $$NOM,'$G(%ARG("MAKOR")) D
  .W "<tr>"
  .W " <td>&nbsp;</td><td>&nbsp;</td>"
  .N ORGTIME
  .N NOM S NOM=$$NOM
  .D GETKOT(LKH,NOM)
  .W " <td colspan=""2"">"_$$^%W1DICT("ORIGINALTIME")_" "_ORGTIME_"</td>"
  .W "</tr>",!
  ;
  W "<tr>"
  W " <td>&nbsp;</td><td>&nbsp;</td>"
  W " <td colspan=""2"">"_$$^%W1DICT("ISSUETIME")_" "_$ZD($H,"DD.MM.YY  24:60")_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
     W "<td width=""20%"">" W $$^%W1DICT("CUSTOMNUMBER")_"</td>"
     W "<td style="""_$$STYLERKV_""">"_LKH_"</td>"
     W "<td>"_$$^%W1DICT("NAME")_"</td>"
     W "<td align=""right"" style="""_$$STYLERKV()_""">"_$$H2U^%L1FRM(LKHNAME)_"</td>"
  W "</tr>",!
  ;
  W "<tr>",!
     W "<td>" W $$^%W1DICT("ADDR")_" </td>"
     W "<td colspan=""2"">"_$$H2U^%L1FRM(LKHKTV)_"</td>"
     W "<td>"_$$^%W1DICT("TEL")_" "_$$TEL^W4LHB(LKHTEL)_"</td>"
  W "</tr>",!
  ;
  W "<tr>",!
    W "<td>" W $$^%W1DICT("TODATE")_" </td>"
    W "<td id=""todate"" dir=""LTR"" "_$$^%W1ALIGN_" style="""_$$STYLERKV_""">"_DAT_"</td>"
    W "<td colspan=""2"">&nbsp;</td>"
 W "</tr>",!
 ;
 W "<tr><td colspan=""2"">&nbsp;</td></tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;
 Q
 ;
TD W "<td width=""30%"">"
 Q
 ;
 ;
DAF1 ;
 N (JB,%ARG,LKH,DAT,CMNT,BFTAX,AFTAX,SHUM,LMAM)
 S STRING=LKH
 W "<table id=""TblRcpBd"" dir="""_$$^%W1DIR_""" width=""70%"" border=""1"" cellspacing=""0"">",!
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
  ..W "<td dir=""LTR"" "_$$^%W1ALIGN_"><input type=""text"" size=""10"" id=""sum"_I_""" maxlength=""10"" onClick=""FocSel(this)"" onKeyUp=""ChangeSum('"_I_"')"" onChange=""ChangeValue(this)"" value="""_$$SUMT(I)_"""></td>",!
  ..W "<td><input type=""text"" size=""2"" id=""bank"_I_""" maxlength=""2"" onClick=""FocSel(this)"" value="""_$$BANKT(I)_"""></td>",!
  ..W "<td><input type=""text"" size=""3"" id=""snif"_I_""" maxlength=""3"" onClick=""FocSel(this)"" value="""_$$SNIFT(I)_"""></td>",!
  ..W "<td><input type=""text"" size=""9"" id=""tz"_I_""" maxlength=""9"" onClick=""FocSel(this)"" value="""_$$TZT(I)_"""></td>",!
  ..W "<td><input type=""text"" size=""10"" id=""hesh"_I_""" maxlength=""10"" onClick=""FocSel(this)"" value="""_$$HESHT(I)_"""></td>",!
  ..W "<td><input type=""text"" size=""10"" id=""chk"_I_""" maxlength=""10"" onClick=""FocSel(this)"" value="""_$$CHKT(I)_"""></td>",!
  ..W "<td dir=""LTR"" align=""center"">" S %W1DAT("NODAY")=1 D ^%W1DAT("DATPR"_I,$$DATPRT(I)) W "</td>",!
  ..W "</tr>",!
  ;
  I $$NOM S NOM=$$NOM
  ;
  I $$NOM D
  .D GLCB
  .F I=1:1 Q:'$D(@GLCB@(NOM,I))  D
  ..W "<tr>",!
  ..W " <td dir=""LTR"" "_$$^%W1ALIGN_" >"_$$RKV($$SUM(NOM,I),"N")_"&nbsp;&nbsp;&nbsp;</td>",! S SUMCH=SUMCH+$$SUM(NOM,I)
  ..W " <td>"_$$RKV($$BANK(NOM,I))_"</td>",!
  ..W " <td>"_$$RKV($$SNIF(NOM,I))_"</td>",!
  ..W " <td>"_$$RKV($$TZ(NOM,I))_"</td>",!
  ..W " <td>"_$$RKV($$HESH(NOM,I))_"</td>",!
  ..W " <td>"_$$RKV($$CHK(NOM,I))_"</td>",!
  ..W " <td align=""center"" >"_$$RKV($$DATPR(NOM,I))_"</td>",!
  ..W "</tr>",!
  .;
  .
  W "<tr><td "_$$^%W1ALIGN_" >"_$$^%W1DICT("TOTAL")_"&nbsp; "_$$SPANBLACK(SUMCH)_" id=""sumch"">"_$J(SUMCH,2,2)_"</span></td>"
  W "</tr>",!
  ;
  W "</table>",!
  ;
  W "<br />"
  W "<table id=""TblRcpBt"" dir="""_$$^%W1DIR_""" width=""70%"" border=""0"" cellspacing=""0"">",!
   W "<tr>",!
   W " <td>"
    W $$^%W1DICT("PAIDCASH")_" : "
    I '$$NOM W "<input type=""text"" size=""8"" id=""cash"" maxlength=""8"" onKeyUp=""ChangeSum('CASH')"" onChange=""ChangeValue(this)"" value="""_$$MZT_""">"
    I $$NOM W $$SPANBLACK($$MZ(NOM))_" >"_$$MZ(NOM)_"</span>"
   W " </td>",!
   ;
   W " <td>"
    W $$^%W1DICT("NIKMAS")_" : "
    I '$$NOM W "<input type=""text"" size=""8"" id=""nikmas"" maxlength=""8"" onKeyUp=""ChangeSum('NIKMAS')"" onChange=""ChangeValue(this)"" value="""_$$NIKMAST_""">"
    I $$NOM W $$SPANBLACK($$NIKMAS(NOM))_" > "_$$NIKMAS(NOM)_"</span>"
   W " </td>",!
   ;
   I '$$NOM D
   . W "<td>",!
   .  D ROUNDBUT^%W1JS("PayCrCard",$$^%W1DICT("PAYCRCARD"),"PayCrCard()","color:green",",,,180")
   . W "</td>",!
   .W "</tr>",!
   ;
   I $$NOM D
   .W "</tr>",!
   .W "<tr>",!
   .W " <td>",!
   . W $$^%W1DICT("PAIDCRCARD")_" : "
   . W $$SPANBLACK($$CA(NOM))_" > "_$$CA(NOM)_"</span>"
   .W " </td>",!
   .W " <td colspan=""2"">",!
   . W $$^%W1DICT("CRCARDNUMBER")_" : "
   . W $$SPANBLACK_" > "_$$CANMB(NOM)_"</span>"
   .W " </td>",!
   .W "</tr>",!
   .W "<tr>",!
   .W " <td>",!
   . W $$^%W1DICT("NOMISKA")_" : "
   . W $$SPANBLACK_" > "_$$NOMISKA(NOM)_"</span>"
   .W " </td>",!
   .W " <td>",!
   . W $$^%W1DICT("SUGISKA")_" : "
   . W $$SPANBLACK_" > "_$$CASUGI1(NOM)_"</span>"
   .W " </td>",!
   .W " <td>",!
   . W $$^%W1DICT("SUGASR")_" : "
   . W $$SPANBLACK_" > "_$$CASUGA1(NOM)_"</span>"
   .W " </td>",!
  .W "</tr>",!
  .W "<tr>",!
  . W " <td>",!
  .  W $$^%W1DICT("QNPAY")_" : "
  .  W $$SPANBLACK_" > "_$$CATSN(NOM)_"</span>"
  . W " </td>",!
  . W " <td>",!
  .  W $$^%W1DICT("FIRSTPAY")_" : "
  .  W $$SPANBLACK_" > "_$$CATS1(NOM)_"</span>",!
  . W " </td>",!
  . W " <td>",!
  .  W $$^%W1DICT("NEXTPAY")_" : "
  .  W $$SPANBLACK_" > "_$$CATS2(NOM)_"</span>"
  . W " </td>",!
  . W "</tr>",!
  ;
  W "<tr>",!
  W " <td>"
   W $$^%W1DICT("TOTAL")_" : <b>"
   N ZN S ZN=$S($$NOM:$$TOT(NOM),1:$J(SUMCH+$$MZT+$$NIKMAST,2,2))
   W $$SPANBLACK(ZN)_" id=""total"">"
   W ZN
   W "</span></b>",!
  W " </td>",!
  W "<td>&nbsp;</td>",!
  W "<td>&nbsp;</td>",!
  W "</table>",!
  W "<br />",!
  ;
  W "<table dir="""_$$^%W1DIR_""" width=""70%"" border=""0"" cellspacing=""0"">",!
  W " <tr>",!
  W "<td width=""10%"">"_$$^%W1DICT("COMMENT")_" :</td>",!
  I '$$NOM D
  .W "  <td><input type=""text"" size=""75"" maxlength=""75"" id=""comment"" value="""_$$H2U^%L1FRM($$COMMENTT)_"""></td>",!
  I $$NOM D
  .W "  <td style=""color:black;font-weight:bold"">"_$$H2U^%L1FRM($$COMMENT(NOM))_"</td>",!
  W " </tr>",!
  W "</table>",!
 Q
 ;
LINE ;
 W "<tr><td></td><td></td></tr>"
 Q
 ;
STYLERKV() ;
 Q "color:black;font-weight:bold;font-size="_$$^W3FSZ(12)
 ;
RKV(VL,PR) ;
 I $G(VL)="" Q "&nbsp;"
 I $G(PR)="H" Q $$H2U^%L1FRM(VL)
 I $G(PR)="N" Q $S(VL<0:"<span style=""color:red"">",1:"")_$J(VL,2,2)_$S(VL<0:"</span>",1:"")
 Q VL
 ;
PUTTMP(PRM) ;
 N (JB,PRM)
 D PUT^%W3DEB("W4LCBCR-PUTTMP","PRM=PRM")
 D COLST,^W4IN
 N TMPCB D TMPCB
 K @TMPCB
 S STRING=$P(PRM,";")
 I STRING="" Q "NOCUSTNMB"
 S MZ=$P(PRM,";",2)
 S NIKMAS=$P(PRM,";",3)
 S HRA=$P(PRM,";",4)
 S PRM=$P(PRM,";",8,8+COLST-1)
 ;
 S SUMCH=0
 ;
 S ER=""
 S MC="BANK~SNIF~TZ~HESH~CHECK~DATPR"
 S ID="bank~snif~tz~hesh~chk~DATPR"
 F SH=1:1:$L(PRM,";")-1 D  Q:$L(ER)
 .N ST S ST=$P(PRM,";",SH)
 .I $P(ST,"~") D  Q:ER
 ..F J=1:1:$L(MC,"~") D  Q:$L(ER)
 ...N VL S VL=$P(ST,"~",J+1),IDJ=$P(ID,"~",J)
 ...I VL="" S ER="NO"_$P(MC,"~",J)_";"_IDJ_SH_$S(IDJ["DAT":"IDdd",1:"") Q
 ...I $P(MC,"~",J)="TZ",'$$^W4TZ(VL) S ER="IDNUMBERISWRONG"_";"_IDJ_SH Q
 ...I $P(MC,"~",J)="DATPR",$E(VL,1,2)<1!($E(VL,1,2)>31)!($E(VL,1,2)'?2N) S ER="DATERR"_";"_$P(ID,"~",J)_SH_"IDdd" Q
 ...I $P(MC,"~",J)="DATPR",$E(VL,4,5)<1!($E(VL,4,5)>12)!($E(VL,4,5)'?2N) S ER="DATERR"_";"_$P(ID,"~",J)_SH_"IDmm" Q
 ...I $P(MC,"~",J)="DATPR",$E(VL,7,8)'?2N S ER="DATERR"_";"_$P(ID,"~",J)_SH_"IDyy" Q
 .
 .I '$P(ST,"~"),$P(PRM,";",SH+1) S ER="NOSUM;sum"_SH Q
 .
 .S @TMPCB@(SH)=$TR(ST,"~","\")
 .S SUMCH=SUMCH+ST
 ;
 I $L(ER) Q ER
 ;
 S SUM=SUMCH+MZ
 S @TMPCB=$J(SUM,2,2)_"\"_$J(MZ,2,2)
 S $P(@TMPCB,"\",6)=$J(SUMCH,2,2)
 S $P(@TMPCB,"\",9)=$J(NIKMAS,2,2)
 S @TMPCB@("HR")=$$INVH^%L1FRM($$CNWEB^%L1FRM(HRA))
 S @TMPCB@("LKH")=STRING
 Q 1
 ;
PUT(STRING) ; -- SAVE NEW RECEIPT
 N (JB,%REM,STRING)
 ;
 S KLIN=$$^W4KLIN
 D PUT^%W3DEB("W4LCBCR-PUT","STRING=STRING")
 ;
 S S21=$$GET^%W1PRM("S21")
 I $E(S21,1,2)'="$V" S S21=""
 S VZ=$P(S21,"*",7)
 ;
 I $G(STRING)="" Q "NOCUSTNMB"
 D TMPCB I '$D(@TMPCB)="" Q "NODATA!"
 ;
 S CODDOC="CB"
 D GLCB,GLCBV,GLCBHR,COLST
 D ^W4IN
 ;
 S NUMBER=$O(@KLIN@(CODDOC,9999999),-1)+1
 ;
 M @GLCB@(NUMBER)=@TMPCB
 ;
 S N=9999 F  S N=$O(@GLCB@(NUMBER,N),-1) Q:N=""  D
 .I '$G(^(N)) D DEL^%L1GSEQ($E(GLCB,1,$L(GLCB)-1)_","_NUMBER_")",N)
 ;
 S A=$G(@TMPCB)
 S SUM=$P(A,"\",6)+$P(A,"\",2)+$P(A,"\",9)+VZ
 ;
 D PUTZAP(STRING,SUM) ; --> KLUP
 ;
 S $P(@GLCB@(NUMBER),"\")=$J(SUM,2,2)
 S $P(@GLCB@(NUMBER),"\",3)=$J(VZ,2,2)
 S $P(@GLCB@(NUMBER),"\",4)=$ZD(P1DZ,"YYMMDD")
 S $P(@GLCB@(NUMBER),"\",11)=$$LKH^W4L(STRING)
 S $P(@GLCB@(NUMBER),"\",13)=$H
 ;
 S @GLCBHR@(NUMBER)=$G(@TMPCB@("HR"))
 ;
 I S21'="" S @GLCBV@(NUMBER)=S21 D
 .N STRIN S STRIN=$$GET^%W1PRM("STRIN") Q:STRIN["UNDEF"
 .S @GLCBV@(NUMBER,"STRIN")=STRIN
 ;
 D ^%S2GLSV($$^W4GL("KLF")_"("""_STRING_""","""_CODDOC_""","""_NUMBER_""")",$$^W4FGIB)
 D ^%S2GLSV($$^W4GL("KLF")_"("""_STRING_""","""_CODDOC_"P"","""_NUMBER_""")",$$^W4FGIB)
 D ^%S2GLSV($$^W4GL("KLF")_"("""_STRING_""","""_CODDOC_"V"","""_NUMBER_""")",$$^W4FGIB)
 ;
 S NRZD=6
 I NUMBER>$P($G(@$$^W4GL("KLF")),"\",NRZD) D
 .S $P(@$$^W4GL("KLF"),"\",NRZD)=NUMBER
 S @$$^W4KLIN@(CODDOC,NUMBER)=STRING
 ;
 D ^%S2GLSV($$^W4KLIN_"("""_CODDOC_""","""_NUMBER_""")",$$^W4FGIB)
PUTE ;
 K @TMPCB
 D CLEAR^W4PAYKB
 D CLEAR
 ;
 Q NUMBER
 ;
 ;
PUTZAP(CUSN,SUM) ;
 N DATE,COD,KLN,P1DZ
 D ^W4KLINIT,^W4IN
 S DATE=$ZD(P1DZ,"YYMMDD"),COD=CODPAY
 D ^W4KLUP
 Q
 ;
DELETE(NOMCB) ;
 N (JB,NOMCB)
 S KLIN=$$^W4KLIN
 S STRING=$G(@KLIN@("CB",NOMCB))
 I STRING="" Q "NOCUSTNMB"
 N TMPCB,GLCB
 D TMPCB K @TMPCB
 D GLCB
 M @TMPCB=@GLCB@(NOMCB)
 S A=$G(@TMPCB)
 F J=1,2,3,6,7,8,9 S $P(A,"\",J)=-$P(A,"\",J)
 S @TMPCB=A
 F I=1:1 Q:'$D(@TMPCB@(I))  D
 .S $P(^(I),"\")=-$P(^(I),"\")
 ;
 N GLCBV D GLCBV
 I $L($G(@GLCBV@(NOMCB))) D
 .N S21 S S21=$G(@GLCBV@(NOMCB)) Q:'$L(S21)
 .S $P(S21,"*",6)=-$P(S21,"*",6)
 .S $P(S21,"*",7)=-$P(S21,"*",7)
 .S STRIN=$G(@GLCBV@(NOMCB,"STRIN"))
 .S OK=$$BIT^W4PAYCBA(STRIN)
 .I OK'="OK;000" S S21="" D PUT^%W1PRM("S21","")
 ;
 S @TMPCB@("HR")=$$^%W1DICT("DELETINGRECEIPT",NOMCB)
 ;
 S NEWCB=$$PUT(STRING) ; -- !!
 ;
 I NEWCB>0 D
 .D GLCBHR
 .D GLCBHB^W4CBHB
 .K @GLCBHB@(NOMCB)
 .S @$$^W4GL("W4DELCB")@(NOMCB)=NEWCB
 .S @GLCBHR@(NOMCB)=$$^%W1DICT("DELETEDBYRECEIPT",NEWCB)
 ;
 Q NEWCB
 ;
 ;
GLCB ;
 S GLCB=$$^W4GL("KLF")_"(STRING,""CB"")"
 Q
 ;
GLCBHR ;
 S GLCBHR=$$^W4GL("KLF")_"(STRING,""CBP"")"
 Q
 ;
GLCBV ;
 S GLCBV=$$^W4GL("KLF")_"(STRING,""CBV"")"
 Q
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
COLST S COLST=10
 Q
 ;
KOT ;
 I $G(@$$^W4GL("PLUK"))'["MLY" G KOT1
 N MRK S MRK=$G(@$$^W4GLM("STAT(""MLY"",""EM"",""MRKZ"")"))
 S MYNAME=$$MYNAME
 I $G(@$$^W4PL@("LOGO")) S MYLOGO=@$$^W4PL@("LOGO"),MYNAME=""
 S MYKTV=$P($G(@$$^W4GLM("YZRN")@(MRK,10)),"*")
 S MYTEL=$P($G(@$$^W4GLM("YZRN")@(MRK,10)),"*",5)
 S MYESEK=$P($G(@$$^W4GLM("YZRN")@(MRK,10)),"*",12)
 Q
KOT1 ;
 S MYNAME=$$MYNAME
 I $G(@$$^W4PL@("LOGO")) S MYLOGO=@$$^W4PL@("LOGO"),MYNAME=""
 S MYKTV=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",2))),"#",""),"_")
 S MYTEL=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",3))),"#",""),"_")
 S MYESEK=$P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",4))),"#",""),"_")
 Q
MYNAME(STAM) ;
 I $G(@$$^W4GL("PLUK"))'["MLY" Q $P($TR($$SPA^%L1FRM($G(@$$^W4PL@("ESEK",1))),"#",""),"_")
 Q $G(@$$^W4GLM("YZRN")@(MRK))
 ;
GETKOT(STRING,NOM) ;
 D GLCB
 N A S A=$G(@GLCB@(NOM))
 S ORGTIME=$ZD($P(A,"\",13),"DD.MM.YY  24:60")
 I ORGTIME="" S ORGTIME=$$^%L1DC($P(A,"\",4),1)
 S LKHNAME=$P(A,"\",11)
 I LKHNAME="" S LKHNAME=$$LKH^W4L(STRING)
 S LKHKTV=$P(A,"\",14)
 I LKHKTV="" S LKHKTV=$$KTVM^W4L(STRING)
 Q
SUM(NOM,I) ;
 D GLCB
 Q $P($G(@GLCB@(NOM,I)),"\",1)
BANK(NOM,I) ;
 D GLCB
 Q $P($G(@GLCB@(NOM,I)),"\",2)
SNIF(NOM,I) ;
 D GLCB
 Q $P($G(@GLCB@(NOM,I)),"\",3)
TZ(NOM,I) ;
 D GLCB
 Q $P($G(@GLCB@(NOM,I)),"\",4)
HESH(NOM,I) ;
 D GLCB
 Q $P($G(@GLCB@(NOM,I)),"\",5)
CHK(NOM,I) ;
 D GLCB
 Q $P($G(@GLCB@(NOM,I)),"\",6)
DATPR(NOM,I) ;
 D GLCB
 Q $P($G(@GLCB@(NOM,I)),"\",7)
 ;
SUMT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",1)
BANKT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",2)
SNIFT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",3)
TZT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",4)
HESHT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",5)
CHKT(I) ;
 D TMPCB
 Q $P($G(@TMPCB@(I)),"\",6)
DATPRT(I) ;
 D TMPCB
 N A
 S A=$P($G(@TMPCB@(I)),"\",7)
 I A="" S A="-"
 Q A
 ;
CA(NOM) ;
 D GLCBV
 Q $J($P($G(@GLCBV@(NOM)),"*",7),2,2)
 ;
CANMB(NOM) ;
 D GLCBV
 Q $P($G(@GLCBV@(NOM)),"*",2)
 ;
NOMISKA(NOM) ;
 D GLCBV
 Q $P($G(@GLCBV@(NOM)),"*",3)
 ;
CASUGI(NOM) ;
 D GLCBV
 Q $P($G(@GLCBV@(NOM)),"*",4)
 ;
CASUGI1(NOM) ;
 N SI S SI=$$CASUGI(NOM) I 'SI Q "&nbsp;"
 Q $$H2U^%L1FRM($G(^[$$^W3MAIN]W4PAYS($$COUNTRY^W3PRM,"SI",SI)))
 ;
CASUGA(NOM) ;
 D GLCBV
 Q $P($G(@GLCBV@(NOM)),"*",5)
 ;
CASUGA1(NOM) ;
 N SA S SA=$$CASUGA(NOM) I 'SA Q "&nbsp;"
 Q $$H2U^%L1FRM($G(^[$$^W3MAIN]W4PAYS($$COUNTRY^W3PRM,"SA",SA)))
 ;
CATSN(NOM) ;
 D GLCBV
 N A S A=$P($G(@GLCBV@(NOM)),"*",9)
 I 'A Q ""
 Q A
 ;
CATS1(NOM) ;
 D GLCBV
 N A S A=$P($G(@GLCBV@(NOM)),"*",8)
 I 'A Q ""
 Q $J(A*.01,2,2)
 ;
CATS2(NOM) ;
 D GLCBV
 N A S A=$P($G(@GLCBV@(NOM)),"*",10)
 I 'A Q ""
 Q $J(A*.01,2,2)
 ;
 ;
MZ(NOM) ;
 D GLCB
 N STRING S STRING=$$STRING(NOM)
 Q $J($P($G(@GLCB@(NOM)),"\",2),2,2)
 ;
NIKMAS(NOM) ;
 D GLCB
 N STRING S STRING=$$STRING(NOM)
 Q $J($P($G(@GLCB@(NOM)),"\",9),2,2)
 ;
TOT(NOM) ;
 D GLCB
 N STRING S STRING=$$STRING(NOM)
 Q $J($P($G(@GLCB@(NOM)),"\",1),2,2)
 ;
DAT(NOM) ;
 D GLCB
 N STRING S STRING=$$STRING(NOM)
 Q $P($G(@GLCB@(NOM)),"\",4)
 ;
COMMENT(NOM) ;
 D GLCBHR
 N STRING S STRING=$$STRING(NOM)
 Q $G(@GLCBHR@(NOM))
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
SPANBLACK(VL) ;
 Q "<span dir=""LTR"" "_$$^%W1ALIGN_" style=""color:"_$S($G(VL)<0:"red",1:"black")_""""
 ;
STRING(NOM) ;
 Q $$^W4STRING("CB",NOM)
 ;
CLEAR ;
 D KILL^%W1PRM("S21")
 D KILL^%W1PRM("STRIN")
 D KILL^%W1PRM("CB")
 D KILL^%W1PRM("LKH")
 D KILL^%W1PRM("NOMCB")
 Q
 ;
ITRACB(NOMCB) ;
 Q $$TOTCB(NOMCB)-$$SUMPAID(NOMCB)
 ;
TOTCB(NOMCB) ;
 D GLCBHB^W4CBHB
 S $P(@GLCBHB@(NOMCB),"\",4)=$$SUMPAID(NOMCB)
 Q $P($G(@GLCBHB@(NOMCB)),"\",3)
 ;
SUMPAID(NOMCB) ;
 D GLCBHB^W4CBHB
 N N,SUMPAID S SUMPAID=0
 S N="" F  S N=$O(@GLCBHB@(NOMCB,N)) Q:N=""  S SUMPAID=SUMPAID+$G(^(N))
 Q SUMPAID
