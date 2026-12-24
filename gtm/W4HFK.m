W4HFK(DTHFK,NOMHFK) ; [ 23.02.24 08:28 ] [ 15.05.22 16:50 ] [ 26.06.17 12:12 ] 
 N (JB,%ARG,%REM,DTHFK,NOMHFK)
 D DAYBACK
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 N HD S HD=""
 I $G(%ARG("NOMHFK"))>-1 S HD="DEPOSITIONPREPARATION"
 I $G(%ARG("NOMHFK"))=-1&$G(%ARG("VIEW")) S HD="CHECKCLOSINGLIST"
 I $G(%ARG("NOMHFK"))=-1&(+$G(%ARG("VIEW"))=0) S HD="CHECKPOWERCLOSING"
 D ^%W1HD(HD)
 ;
 S VIEW=0
 I $$VIEW S VIEW=1
 ;
 I NOMHFK D
 .I NOMHFK<0 S DTHFK=+$H Q
 .S DTHFK=$$DTHFK(NOMHFK)
 ;
 I $G(VIEW) D KOTVIEW(NOMHFK)
 ;
 I '$G(VIEW) D KOTEDIT
 ;
 W "<br>",!
 W "<br>",!
 ;
 D CHECKLIST
 ;
 W "</div>",!
 ;
 W "<br />",!
 ;
 D DIVBUT
 Q
 ;
LINE ;
 W "<tr><td></td><td></td></tr>",!
 Q
 ;
 ;
CHECKLIST ;
 D CHBANK
 N TOT,TOTSIGN I '$G(VIEW) D GETTMP
 ;
 I '$G(VIEW) D
 .W "<table border=""0""  width=""80%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 .W "  <tr>",!
 .S TOT=$J($$TOT(0),2,2),TOTSIGN=$J($$TOT(1),2,2)
 .W "  <td width=""18%""><b>"_$$^%W1DICT("TOTALCHECKS")_" : </b></td>",!
 .W "  <td id=""tot"" "_$$STYLEBLACK_" >"_TOT_"</td>",!
 .W "  <td width=""16%""><b>"_$$^%W1DICT("TOTALINDEPOSITION")_" : </b></td>",!
 .W "  <td id=""totsign"" "_$$STYLEBLACK_">"_TOTSIGN_"</td>",!
 .W "  <td width=""10%""><b>"_$$^%W1DICT("BALANCE")_" : </b></td>",!
 .W "  <td id=""itra"" "_$$STYLEBLACK_" >"_$J(TOT-TOTSIGN,2,2)_"</td>",!
 .W "</tr>",!
 .W "</table>",!
 .;
 .W "<br />",!
 ;
 I $G(VIEW) D
 .W "<table width=""80%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 .W "  <tr><td colspan=""8"">"
 . W $$^%W1DICT("CASH")_" "_$$RKV($J($$CASH(NOMHFK,DTHFK),2,2))
 .W "</td></tr>",!
 .W "</table>",!
 .W "<br>",!
 ;
 W "<table id=""TblChecks"" border=""1""  width=""80%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 D KOT
 ;
 S SHHB=0
 ;
 N RLIST S RLIST=0
 ;
 I '$G(VIEW) D
 .N N,A
 .F I=1:1 Q:'$D(@TMPHFK@(I))  D
 ..S A=$G(^(I))
 ..W "<tr "
 ..W " >",!
 ..W " <td >&nbsp;&nbsp;"_$$SUGDOCTMP1(A)_"</td>"
 ..W " <td "
 .. W " style=""cursor:pointer"" "
 .. W " onClick=""ShowDoc('"_$$SUGDOCTMP(A)_"','"_$$NMBDOCTMP(A)_"')"" "
 .. W ">&nbsp;&nbsp;"_$$NMBDOCTMP(A)_"</td>"
 ..W " <td >&nbsp;&nbsp;"_$$HESHTMP(A)_"</td>"
 ..W " <td >&nbsp;&nbsp;"_$$BANKTMP(A)_"</td>",!
 ..W " <td >&nbsp;&nbsp;"_$$SNIFTMP(A)_"</td>",!
 ..W " <td >&nbsp;&nbsp;"_$$NCHECKTMP(A)_"</td>",!
 ..W " <td >&nbsp;&nbsp;"_$$^%L1DC($$DATPTMP(A),1)_"</td>",!
 ..W " <td id=""chs"_I_""" >&nbsp;"_$J($$SUMTMP(A),2,2)_"</td>",!
 ..S CHECKED="" I $$SIGNEDTMP(A) S CHECKED=" checked=""checked"" "
 ..W " <td align=""center"" >"
 ..W "  <input type=""checkbox"" id=""chkbox"_I_""" "
 ..  W CHECKED_" onClick=""ClickChkBox(this,'"_I_"')"" >"
 ..W " </td>"
 ..W "</tr>",!
 ;
 I $G(VIEW) D
 .N N,A,TOT S TOT=0,RLIST=35,I=0,NPG=1
 .S DATP="" F  S DATP=$O(@CHBANK@(NOMHFK,DATP)) Q:DATP=""  D
 ..S BANK="" F  S BANK=$O(@CHBANK@(NOMHFK,DATP,BANK)) Q:BANK=""  D
 ...S SNIF="" F  S SNIF=$O(@CHBANK@(NOMHFK,DATP,BANK,SNIF)) Q:SNIF=""  D
 ....S NCHECK="" F  S NCHECK=$O(@CHBANK@(NOMHFK,DATP,BANK,SNIF,NCHECK)) Q:NCHECK=""  I NCHECK D
 .....S A=$G(^(NCHECK))
 .....S I=I+1 I $$PRINT,RLIST,I>RLIST D NEWPAGE S I=0
 .....W "<tr "
 .....W " >",!
 .....I '$$PRINT D
 ......W " <td "
 ...... W " style=""cursor:pointer"" "
 ...... W " onClick=""ShowDoc('"_$$SUGDOC(A)_"','"_$$NMBDOC(A)_"')"" "
 ......W ">&nbsp;&nbsp;"_$$SUGDOC1(A)_"</td>"
 ......W " <td "
 ......D SHOWDOC(A)
 ...... W ">&nbsp;&nbsp;"_$$NMBDOC(A)_"</td>"
 .....I $$PRINT'=1 D
 ......W " <td >&nbsp;&nbsp;"_$$LKH(A)_"</td>"
 ......W " <td >&nbsp;&nbsp;"_$$H2U^%L1FRM($$LKHNM(A))_"</td>"
 .....W " <td >&nbsp;&nbsp;"_$$HESH(A)_"</td>"
 .....W " <td >&nbsp;&nbsp;"_BANK_"</td>",!
 .....W " <td >&nbsp;&nbsp;"_SNIF_"</td>",!
 .....W " <td >&nbsp;&nbsp;"_NCHECK_"</td>",!
 .....W " <td >&nbsp;&nbsp;"_$$^%L1DC(DATP,1)_"</td>",!
 .....W " <td >&nbsp;"_$J($$SUM(A),2,2)_"</td>",!
 .....S TOT=TOT+$$SUM(A)
 .....W "</tr>",!
 .
 .N COLS S COLS=9 I $$PRINT S COLS=$S($$PRINT=1:5,1:7)
 .W "<tr style=""background-color:yellow;font-weight:bold"">"
 . W "<td colspan="""_COLS_""" "_$$INV^%W1ALIGN_" >"
 .  W $$NBSP^%L1FRM(5)_$$^%W1DICT("TOTAL")_$$NBSP^%L1FRM(5)
 . W "</td>"
 . W "<td>"
 .  W " "_$J(TOT,2,2)_" "
 . W "</td>"
 .W "</tr>"
 ;
 W " </table>",!
 Q
 ;
 ;
SPAN(STAM) ;
 Q " <span style=""color:black"""
 ;
STYLEBLACK(STAM) ;
 Q " style=""color:black;font-weight:bold;text-align:right"""
 ;
TOT(SIGN) ;
 N A
 D TMPHFK N N,SUM S SUM=0
 S N="" F  S N=$O(@TMPHFK@(N)) Q:N=""  D
 .S A=$G(^(N)) I $G(SIGN),'$$SIGNEDTMP(A) Q
 .S SUM=SUM+$$SUMTMP(A)
 Q SUM
 ;
 ;
PUT(PRM) ;
 N A,STRING,LKH,NOMHFK,I,K,BANK,SNIF,NCHECK,DATP
 D PUT^%W3DEB("W4HFK-PUT","PRM=PRM")
 ;
 D CHBA,CHBANK,TMPHFK
 N NOMHFK S NOMHFK=$P(PRM,";")
 N DT S DT=$P(PRM,";",2)
 N MYACNT S MYACNT=$P(PRM,";",3) I MYACNT="" Q "0;NOTMYACCOUNT"
 N CASH S CASH=$P(PRM,";",4)
 N EDIT S EDIT=$P(PRM,";",5)
 S LHD=5
 ;
 I 'NOMHFK S NOMHFK=$O(@CHBANK@(999999),-1)+1
 ;
 N MYBANK,MYSNIF,MYHESH,MYDETAILS
 ;
 ;
 S MYDETAILS=$G(@$$^W4GL("W4ACNT")@(MYACNT))
 S MYBANK=$P(MYDETAILS,"\")
 S MYBANKNM=$P(MYDETAILS,"\",2)
 S MYSNIF=$P(MYDETAILS,"\",3)
 S MYHESH=$P(MYDETAILS,"\",4)
 ;
 N SHC,SCH S SHC=0,SCH=0
 ;
 I NOMHFK>0!EDIT D
 .N CHK
 .S DATP="" F  S DATP=$O(@CHBANK@(NOMHFK,DATP)) Q:DATP=""  D
 ..S BANK="" F  S BANK=$O(@CHBANK@(NOMHFK,DATP,BANK)) Q:BANK=""  D
 ...S SNIF="" F  S SNIF=$O(@CHBANK@(NOMHFK,DATP,BANK,SNIF)) Q:SNIF=""  D
 ....S CHECK="" F  S CHECK=$O(@CHBANK@(NOMHFK,DATP,BANK,SNIF,CHECK)) Q:CHECK=""  D
 .....S $P(@CHBA@(DATP,BANK,SNIF,CHECK),"\",10)=""
 .K @CHBANK@(NOMHFK)
 ;
 F K=LHD+1:1:$L(PRM,";") D
 .N I
 .S I=$P(PRM,";",K) Q:'I
 .S A=$G(@TMPHFK@(I))
 .S BANK=$$BANKTMP(A) Q:BANK=""
 .S SNIF=$$SNIFTMP(A) Q:SNIF=""
 .S NCHECK=$$NCHECKTMP(A) Q:'NCHECK
 .S DATP=$$DATPTMP(A) Q:'DATP
 .S SHC=SHC+1
 .S SCH=SCH+$$SUMTMP(A)
 .S @CHBANK@(NOMHFK,DATP,BANK,SNIF,NCHECK)=$P(A,"\",5,255)
 .S $P(@CHBA@(DATP,BANK,SNIF,NCHECK),"\",10)=NOMHFK
 ;
 S @CHBANK@(NOMHFK)=$ZD(DT,"DD.MM.YY")_"\"_$ZD($H,"DD.MM.YY  24:60")
 S @CHBANK@(NOMHFK)=@CHBANK@(NOMHFK)_"\"_MYACNT_"\"_MYBANK_"\"_MYBANKNM
 S @CHBANK@(NOMHFK)=@CHBANK@(NOMHFK)_"\"_MYSNIF_"\"_MYHESH
 S @CHBANK@(NOMHFK)=@CHBANK@(NOMHFK)_"\"_CASH_"\"_SHC_"\"_SCH
 ;
 D ^%S2GLSV(CHBANK_"("""_NOMHFK_""")",$$^W4FGIB)
 L  ;
 Q NOMHFK
 ;
 ;
TRSTYLE ;
 Q
 ;
CLRHFK(NOMHFK) ;
 Q
 ;
VIEW(STAM) ;
 I $$PRINT Q 1
 I $G(%ARG("VIEW")) Q 1
 I $G(NOMHFK)>0,'$$EDIT Q 1
 Q 0
 ;
PRINT(STAM) ;
 Q +$G(%ARG("PRINT"))
 ;
TMPHFK ;
 S TMPHFK=$$^W4MAIN("TMPHFK")
 Q
 ;
GETTMP ;
 D CHBA,CHBANK,TMPHFK K @TMPHFK
 N I S I=0
 S DATP="" F  S DATP=$O(@CHBA@(DATP)) Q:DATP=""  I $$^%L1DC(DATP,4)'>DTHFK  D GETD(DATP)
 Q
 ;
GETD(DATP) ;
 D CHBA
 D TMPHFK
 S BANK="" F  S BANK=$O(@CHBA@(DATP,BANK)) Q:BANK=""  D
 .S SNIF="" F  S SNIF=$O(@CHBA@(DATP,BANK,SNIF)) Q:SNIF=""  D
 ..S NCHECK="" F  S NCHECK=$O(@CHBA@(DATP,BANK,SNIF,NCHECK)) Q:NCHECK=""  I NCHECK D
 ...S A=$G(^(NCHECK)) Q:A=""
 ...I $P(A,"\",10),$P(A,"\",10)'=NOMHFK Q
 ...I NOMHFK=-1,$P(A,"\",10),'$G(%ARG("VIEW")),'$G(%ARG("EDIT")) Q
 ...S I=I+1
 ...S @TMPHFK@(I)=DATP_"\"_BANK_"\"_SNIF_"\"_NCHECK_"\"_A
 ...I '$G(NOMHFK) D PUTSIGN(I_";"_1)
 ...I $G(NOMHFK),$D(@CHBANK@(NOMHFK,DATP,BANK,SNIF,NCHECK)) D
 ....D PUTSIGN(I_";"_1)
 Q
 ;
PUTSIGN(PRM) ;
 N I,SIGN
 S I=$P(PRM,";")
 S SIGN=$P(PRM,";",2)
 N TMPHFK D TMPHFK
 S $P(@TMPHFK@(I),"\",$$POSSIGN)=SIGN
 Q
 ;
DATPTMP(A) ;
 Q $P(A,"\")
 ;
BANKTMP(A) ;
 Q $P(A,"\",2)
 ;
SNIFTMP(A) ;
 Q $P(A,"\",3)
 ;
NCHECKTMP(A) ;
 Q $P(A,"\",4)
 ;
SUMTMP(A) ;
 Q $P(A,"\",5)
 ;
DATTMP(A) ;
 Q $P(A,"\",6)
 ;
HESHTMP(A) ;
 Q $P(A,"\",7)
 ;
SUGDOCTMP(A) ;
 N SD S SD=$TR($P(A,"\",13),"0123456789","")
 Q SD
 ;
SUGDOCTMP1(A) ;
 N SD S SD=$$SUGDOCTMP(A)
 I SD="" Q $$^%W1DICT("ORDER")
 I SD="CB" Q $$^%W1DICT("RECEIPT")
 I SD="HMK" Q $$^%W1DICT("INVCRCP")
 Q ""
 ;
NMBDOCTMP(A) ;
 Q +$P(A,"\",13)
 ;
POSSIGN(STAM)
 Q 15
 ;
SIGNEDTMP(A) ;
 Q $P(A,"\",$$POSSIGN)
 ;
SUM(A) ;
 Q $P(A,"\")
 ;
DAT(A) ;
 Q $P(A,"\",2)
 ;
HESH(A) ;
 Q $P(A,"\",3)
 ;
NMBDOC(A) ;
 Q +$P(A,"\",9)
 ;
SUGDOC(A) ;
 N SD S SD=$TR($P(A,"\",9),"0123456789","")
 Q SD
 ;
SUGDOC1(A) ;
 N SD S SD=$$SUGDOC(A)
 I SD="" Q $$^%W1DICT("ORDER")
 I SD="CB" Q $$^%W1DICT("RECEIPT")
 I SD="HMK" Q $$^%W1DICT("INVCRCP")
 Q ""
 ;
LKH(A) ;
 N NMBDOC S NMBDOC=$$NMBDOC(A) I NMBDOC="" Q ""
 N SD S SD=$$SUGDOC(A)
 I SD="" Q $$LKHN^W4HZMST(NMBDOC)
 N LKH S LKH=$$LK^W4STRING("CB",+NMBDOC)
 Q LKH
 ;
LKHNM(A) ; 
 N NMBDOC S NMBDOC=$$NMBDOC(A) I NMBDOC="" Q ""
 N LKHNM 
 N LK S LK=$$LKH(A) I LK="" Q ""
 N SD S SD=$$SUGDOC(A)
 I SD="" S LKHNM=$$LKHNM^W4HZMST(NMBDOC) I LKHNM="" Q $$LKH^W4L(LK)
 I SD'="CB" Q ""
 S LKHNM=$$LKHNAME^W4CBGET(LK,NMBDOC)
 Q LKHNM
 ;
CHBA ;
 S CHBA=$$^W4GL("CHBA")
 Q
 ;
CHBANK ;
 S CHBANK=$$^W4GL("CHBANK")
 Q
 ;
RKV(RKV) ;
 Q "<span style=""font-weight:bold"">"_RKV_"</span>"
 ;
MYNOMACNT(NOM) ;
 Q $$NOMACN^W4HFKLS(NOM) ;
 ;
MYBANK(NOM) ;
 Q $$BANK^W4HFKLS(NOM) ;
 ;
MYBANKNM(NOM) ;
 Q $$H2U^%L1FRM($$BANKNM^W4HFKLS(NOM)) ;
 ;
MYSNIF(NOM) ;
 Q $$SNIF^W4HFKLS(NOM) ;
 ;
MYHESH(NOM) ;
 Q $$ACCOUNT^W4HFKLS(NOM) ;
 ;
DATHFK(NOMHFK) ;
 D CHBANK
 Q $P($G(@CHBANK@(NOMHFK)),"\")
 ;
DTHFK(NOMHFK) ;
 Q $$^%L1DC($$DATHFK(NOMHFK),3)
 ;
CASH(NOMHFK,DT1) ;
 I $G(NOMHFK) Q $$CASH^W4HFKLS(NOMHFK) ;
 I '$G(DAYBACK) D DAYBACK
 ;
 N CASH S CASH=0
 N CHBANK D CHBANK
 ;
 I '$$EDIT D
 .;;N LDT S LDT=$$LLDT I 'LDT S LDT=$$LDT I 'LDT S DT0=$$^W4DZ-1 Q
 .N LDT S LDT=$$LDT I 'LDT S DT0=$$^W4DZ-1 Q
 .I LDT S DT0=LDT+1
 .I DT0<($H-DAYBACK) S DT0=$H-DAYBACK
 ;
 I $$EDIT D
 .N LDT S LDT=$$LLDT I 'LDT S LDT=$$LDT
 .I LDT S DT0=LDT+1
 .I DT0<($H-DAYBACK) S DT0=$H-DAYBACK
 ;
 I '$$^W4LKH,'$D(@$$^W4GL("Z")@(DT1)) S DT1=DT1-1 ; -- 20/11/16
 ;
 I $$GLTOT["TOT",'NOMHFK D ^W4SUMDAT(DT0,DT1,JB)
 ;
 N DT,C F DT=DT0:1:DT1 D
 .S DAT=$ZD(DT,"YYMMDD")
 .N GLTOT S GLTOT=$$GLTOT
 .I $$Z D
 ..N N S N="" F  S N=$O(@GLTOT@(DAT,N)) Q:N=""  D
 ...S C=$G(@GLTOT@(DAT,N,"F",1))+$G(@GLTOT@(DAT,N,"FD",1))
 ...S CASH=CASH+C
 .I '$$Z D
 ..S C=$G(@GLTOT@(DAT,"F",1))+$G(@GLTOT@(DAT,"FD",1))
 ..S CASH=CASH+C
 ;
 N LI S LI=$O(@CHBANK@(999999),-1)
 ;;I LI D
 .N NFK F NFK=LI-10:1:LI D
 ..N A S A=$G(@CHBANK@(NFK))
 ..N DTFK S DTFK=$$^%L1DC($P(A,"\"),3)
 ..I DTFK'<DT0,DTFK'>DT1 D
 ...S CASH=CASH-$$CASH^W4HFKLS(NFK) ;
 ...I CASH<0 S CASH=0
 ;
 Q CASH
 ;
 ;
LDT(STAM) ;
 N CHBANK D CHBANK
 N LI S LI=$O(@CHBANK@(999999),-1) I 'LI Q ""
 N A S A=$G(^(LI))
 N DT0
 S DT0=$$^%L1DC($P(A,"\"),3)
 N DATHF S DATHF=$P(A,"\",2)
 N TIM S TIM=$P(DATHF,"  ",2)
 I $P(A,"\")=$P(DATHF,"  "),TIM<12 S DT0=DT0-1
 Q DT0
 ;
LLDT(STAM) ;
 N CHBANK D CHBANK
 N LI S LI=$O(@CHBANK@(999999),-1) I 'LI Q ""
 S LI=$O(@CHBANK@(LI),-1) I 'LI Q ""
 N A S A=$G(^(LI))
 N DT0
 S DT0=$$^%L1DC($P(A,"\"),3)
 Q DT0
 ;
SHOWDOC(A) ;
 W " style=""cursor:pointer"" "
 W " onClick=""ShowDoc('"_$$SUGDOC(A)_"','"_$$NMBDOC(A)_"')"" "
 Q
 ;
 ;
KOTVIEW(NOMHFK) ;
 W "<br>",!
 I NOMHFK>-1 D
 .D FIND
 .W $$NBSP^%L1FRM(5)
 .W "<span dir="""_$$^%W1DIR_""" style=""color:black;font-size:"_$$^W3FSZ_""">"
 . W $$^%W1DICT("DEPOSITIONNUMBER",NOMHFK_"<>"_$ZD(DTHFK,"DD.MM.YY"))
 .W "</span>",!
 ;
 W "<br><br>"
 W $$^%W1DICT("BANK")_" "_$$RKV($$MYBANKNM(NOMHFK))_"&nbsp;&nbsp;"
 W $$^%W1DICT("SNIF")_" "_$$RKV($$MYSNIF(NOMHFK))_"&nbsp;&nbsp;"
 W $$^%W1DICT("ACCOUNT")_" "_$$RKV($$MYHESH(NOMHFK))_"&nbsp;&nbsp;"
 Q
 ;
 ;
KOTEDIT ;
 W "<br>",!
 D FIND W $$NBSP^%L1FRM(5)
 W "<span dir="""_$$^%W1DIR_""" style=""color:black;font-size:"_$$^W3FSZ_""">"
  W $$^%W1DICT("DEPOSITIONDATE")_" "_$ZD(DTHFK,"DD.MM.YY")
 W "</span>",!
 ;
 W "<table dir="""_$$^%W1DIR_""">"
  W "<tr>"
   W "<td colspan=""3"" dir="""_$$^%W1DIR_""" "
    W " style=""text-align:center;color:red;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
     W $$^%W1DICT("SIGNCHECKS4DEPOSITION")
   W "</td>"
  W "</tr>"
  ;
  D LINE
  ;
  W "<tr>"
  N N S N="",I=0 F  S N=$O(@$$^W4GL("W4ACNT")@(N)) Q:N=""  S I=I+1
   W "<td>"
   W $$^%W1DICT("MYACCOUNT")_"&nbsp;&nbsp;"
   W " <select id=""myaccount"">",!
   I I>1 D
   . W " <option value=""0"" >"_$$^%W1DICT("CHOICEACCOUNT")_"</option>",!
  ;
   S N="" F  S N=$O(@$$^W4GL("W4ACNT")@(N)) Q:N=""  D
   . S A=$G(^(N))
   . W " <option value="""_N_""" "
   .  I $G(NOMHFK),N=$$MYNOMACNT(N) W " selected=""selected"" "
   . W " >"
   .  W $$^%W1DICT("BANK")_" "_$$RKV($$H2U^%L1FRM($P(A,"\",2)))_"&nbsp;&nbsp;"
   .  W $$^%W1DICT("SNIF")_" "_$$RKV($P(A,"\",3))_"&nbsp;&nbsp;"
   .  W $$^%W1DICT("ACCOUNT")_" "_$$RKV($P(A,"\",4))
   . W " </option>",!
   W " </select>",!
   W "</td>",!
   ;
   W "<td>"
    W $$^%W1DICT("CASHCSR")_"&nbsp;"
    W $$RKV($J($$CASH(0,DTHFK),2,2))
   W "</td>",!
   ;
   W "<td>"
    W $$^%W1DICT("CASHINDEPOSITION")_"&nbsp;"
    W "<input type=""text"" id=""cash"" size=""7"" maxlength=""8"" "
    W " value="""_$J($$CASH(NOMHFK,DTHFK),2,2)_""" onClick=""this.select()"" />"
   W "</td>",!
   ;
  W "</tr>",!
  W "</table>",!
  Q
  ;
  ;
DIVBUT ;
 W "<div id=""divbut"" align=""center"">"
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
 W "<tr>",!
  I $$PRINT G BACK
  W " <td>",!
   I '$G(VIEW) D
   . D ^W4BUTTON("Submit",$$^%W1DICT("SUBMIT"),"Submit('"_+$G(NOMHFK)_"','"_DTHFK_"')","color:green")
   ;
   I $G(VIEW) D
   . I $$LASTHFK(NOMHFK)!(NOMHFK<0) D
   ..  D ^W4BUTTON("Edit",$$^%W1DICT("EDIT"),"Edit('"_NOMHFK_"')","color:blue")
   .. W "</td>"
   .. W "<td>"
   .
   . D ^W4BUTTON("Print",$$^%W1DICT("PRINT2DEPOSIT"),"Print('1')","color:green")
   .
   .W "</td>",!
   .W "<td>&nbsp;</td>",!
   .W "<td>"
   . D ^W4BUTTON("Print1",$$^%W1DICT("PRINT2BOOKKEEPING"),"Print('2')","color:blue")
   .W "</td>",!
   ;
   W "</td>",!
   W "<td>&nbsp;</td>",!
BACK ;
   W "<td align=""center"">",!
    D ^W4BUTTON("Back",$$^%W1DICT("BACK"),"Back()","color:red")
   W " </td>",!
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
LASTHFK(NOM) ;
 D CHBANK
 I $O(@CHBANK@(NOM))="" Q 1
 Q 0
 ;
EDIT(STAM) ;
 I $G(%ARG("EDIT")) Q 1
 Q 0
 ;
GLTOT(STAM) ;
 Q $$GLTOT^W4HFKLS
 ;
DAYBACK ;
 D DAYBACK^W4HFKLS
 Q
 ;
Z(STAM) ;
 Q $$Z^W4HFKLS
 ;
KOT ; 
 W "<tr>"
 I '$$PRINT D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("KINDORIGDOC")
 .W "   </th>",!
 .W "   <th>",!
 .W "    "_$$^%W1DICT("ORIGDOCNUMBER")
 .W "   </th>",!
 ;
 I $$PRINT'=1,VIEW D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("CUSTOMNUMBER")
 .W "   </th>",!
 .W "   <th>",!
 .W "    "_$$^%W1DICT("CUSTOMNAME")
 .W "   </th>",!
 ;
 W "   <th>",!
 W "    "_$$^%W1DICT("ACCOUNT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("BANK")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SNIF")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CHECKNUMBER")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TODATE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUM")
 W "   </th>",!
 I '$G(VIEW) D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("SIGN")
 .W "   </th>",!
 W "  </tr>",!
 Q
 ;
NEWPAGE ; 
 W "</table>",!
 D PGBREAK^W3HZGLK
 S NPG=NPG+1,RLIST=40
 W "<span "_$$INV^%W1ALIGN_">" W $$^%W1DICT("PAGE")_" "_NPG W "</span>",!
 W "<table border=""1""  width=""80%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 D KOT
 Q
 ;
FIND ; 
 W "<img id=""findid"" src=""w4find.png"" alt=""Find"" onClick=""BOSearch('','','1')"" style=""cursor:pointer"" />",!
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
