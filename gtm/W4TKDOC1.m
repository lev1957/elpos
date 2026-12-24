W4TKDOC1 ; [ 19.04.26 13:31 ] [ 09.04.26 11:36 ] [ 03.06.25 11:00 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 D PUT^%W3DEB("W4TKDOC1","%ARG=[%ARG")
 S NUMBER=$G(%ARG("NUMBER"))
 I $G(SPK) D PUT^%W1PRM("SPK",SPK)
 ;
 S NOM=NUMBER
 S NUMBER=+NUMBER
 ;
 S DAT=$$DAT(NOM)
 S SPK=$$SPK(NOM)
 ;
 S DOC=$$GETDOC(NOM)
 D PUT^%W1PRM("DOC",DOC)
 ;
 D GLTMP
 S GL=$$GL
 ;
 I NOM,$D(@GL@(NOM))=11 D
 .N DT S DT=$$^%L1DC(DAT,3)
 .K @GLTMP N PAR,SUG,SUGO S SUGO=""
 .N GLSUGP S GLSUGP=$$GLSUGP^W4MLPRT
 . 
 .N A,N S N="",I=0 F  S N=$O(@GL@(NOM,N)) Q:N=""  D
 ..S A=$G(^(N)),CD=$P(A,"\") Q:CD=""
 ..S SUG=$$MLSUGP^W4MLPRT(CD)
 ..I $G(%ARG("KVZ")),SUG'=%ARG("KVZ") Q
 ..D FRMLN(NOM,N,CD)
 .;
 .I $$HOW!$$IDKSUG D TMPA2TMP
 .Q  ; -- 02/01/25
 .S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  I N D
 ..N A S A=$G(^(N)) Q:$E(A)="~"
 ..S PAR=$P($G(^(N)),"\")
 ..S $P(@GLTMP@(N),"\",4)=$$QNC(PAR,DT)
 ;
 ;
 I 'NOM,$$HOW D  ; -- SHOW ALL
 .N GLMLPAR,N,I,MH,QNC S I=0
 .D GLTMPA K @GLTMPA
 .S GLMLPAR=$$GLMLPAR^W4MLPRT ;$$^W4GL("PAR")
 .N GLSUGP S GLSUGP=$$GLSUGP^W4MLPRT
 .N SUG
 .
 .S N="" F  S N=$O(@GLMLPAR@(N)) Q:N=""  D
 ..I $G(%ARG("SPK")),'$D(@$$^W4GL("W4MLSP")@(%ARG("SPK"),"P",N)) Q
 ..I $G(%ARG("DEP")),$$MLDEP^W4MLPRT(N)'=%ARG("DEP") Q
 ..I $$MLMAZAV^W4MLPRT(N) Q
 ..S SUG=$$MLSUGP^W4MLPRT(N)
 ..I $G(%ARG("KVZ")),SUG'=%ARG("KVZ") Q
 ..D FRMLN(+NOM,0,N)
 .
 .I $$HOW!$$IDKSUG D TMPA2TMP
 ;
 S GLEX=$$^%W1GLPRM K @GLEX
 S HD="lreta  mekq*aeyig itl mekq*yxtd*lreta zenk*aeyig itl zenk*xign*dcin zcigi*hixt my*cew"
 S HD=$$INVD^%L1FRM(HD,"*")
 S @GLEX@("GLOUT",1)=HD
 F I=1:1 Q:'$D(@GLTMP@(I))  D
 .S A=$G(^(I))
 .S A=$TR(A,"\","*")
 .N SUM1,SUM2
 .S SUM1=$J($P(A,"*",3)*$P(A,"*",4),2,2)
 .S SUM2=$J($P(A,"*",3)*$P(A,"*",5),2,2)
 .S A=$P(A,"*",1,2)_"*"_$P(A,"*",7)_"*"_$P(A,"*",3,6)_"*"_SUM1_"*"_SUM2
 .S @GLEX@("GLOUT",I+1)=A
 ;
 I $O(@GLTMP@(99999),-1)<2,'$$SHOW,$$HOW D
 .K %ARG("HOW")
 .W "<script>",!
 .W " MsgA('GO2INPUTMODE')",!
 .W "</script>",!
 ;
 D KOTHSB(NUMBER,SPK,DAT,DOC)
 ;
 W "<br />",!
 ;
 D DIVBUT
 ;
 W "<br />",!
 ;
 D DAF1
 ;
 D DIVBUT
 ;
 Q
 ;
 ;
KOTHSB(NMB,SPK,DAT,DOC) ;
 D ^W4KOTHSB(NMB,SPK,DAT,DOC)
 Q
 ;
DIVBUT ;
 W "<br/>"
 W "<div id=""divbut"">",!
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
    W "<select id=""kvz"" onChange=""ChoiceGroup()"">",!
     W "<option value=""0"" >-- "_$$^%W1DICT("CHOICEGRIT")_" --</option>",!
     D
     .N GLSUGP S GLSUGP=$$GLSUGP^W4MLPRT
     .N A,N S N="" F  S N=$O(@GLSUGP@(N)) Q:N=""  D
     ..S A=$G(^(N))
     ..W "<option value="""_N_""" "
     ..I $G(%ARG("KVZ")),N=%ARG("KVZ") W " selected=""selected"" "
     ..W ">"_N_" "_$$H2U^%L1FRM(A)_"</option>",!
    W "</select>",!
   W "</td>",!
   ;
   W "<td width=""33%"">&nbsp;</td>"
   ; 
   W "<td>"
    I '$$SHOW D
     .D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit('"_NOM_"')","color:green",",,,80")
     .W "</td>"
     .W "<td>&nbsp;</td>"
    D
     .W "<td>"
     .D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print('"_NOM_"')","color:blue",",,,80")
     .W "</td>"
   ;
   W "<td>&nbsp;</td>"
   I $$SHOW,'$$VIEWONLY D
    .W "<td>"
    . D ROUNDBUT^%W1JS("Update",$$^%W1DICT("UPDATE"),"Update('"_NOM_"')","color:blue",",,,80")
    .W "</td>",!
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,80")
   W "</td>"
   W "<td width=""38%"">&nbsp;</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
TD W "<td width=""30%"">"
 Q
 ;
TDLTR W "<td "_$$LTR_" align=""right"" "
 Q
 ;
LTR(STAM) ;
 Q " dir=""LTR"" align=""right"" "
 ;
TDN W "<td>&nbsp;</td>",!
 Q
 ;
COLST(NOM)
 N GL,GLTMP
 S GL=$$GL
 D GLTMP
 N VL,COL,N S COL=0
 I '$G(NOM) D  Q COL
 .S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  S COL=COL+1
 Q $O(@GL@(NOM,99999),-1)
 ;
SHOWPRMAM ;
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
 W " <tr>"
 W "  <td>"
 W "  "_$$^%W1DICT("PRICENOTINCLUDEDTAX")_"&nbsp;"
 W "   <input type=""radio"" name=""prmam"" value=""0"" "_$S('$$PRMAM(NOM):" checked=""checked""",1:"")_" "_$S($G(NOM):" disabled=""disabled""",1:"")_" onClick=""OnChangePrMam()"""_" >"
 W "  </td>",!
 W "  <td>"
 W "  "_$$^%W1DICT("PRICEINCLUDEDTAX")_"&nbsp;"
 W "   <input type=""radio"" name=""prmam"" value=""1"" "_$S($$PRMAM(NOM):" checked=""checked""",1:"")_" "_$S($G(NOM):" disabled=""disabled""",1:"")_" onClick=""OnChangePrMam()"""_" >"
 W "  </td>"
 W " </tr>",!
 W "</table>",!
 Q
 ;
 ;
DAF1 ;
  W "<div id=""divcmnt"" align=""center"" dir="""_$$^%W1DIR_""">",!
   D DIVCMNT(NOM)
  W "</div>",!
  ;
  D DAFBODY(NOM)
  ;
  D SHOWTOT(NOM)
ET ;
  W "</table>",!
  ;;W "</div>",!
  ;
 Q
 ;
 ;
DAFBODY(NOM) ;
 N (JB,%ARG,SPK,DAT,NOM,NUMBER,SQNC,SQNR,SSUMC,SSUMR)
 ;
 I '$D(NOM) S NOM=0
 S (SQNC,SQNR,SSUMC,SSUMR)=0
 ;
 D PUT^%W1PRM("PRMAM",$$PRMAM(NOM))
 ;
 W "<br /><br />",!
 ;;W "<div style=""height:600px"" >",!
 W "<table id=""TblTk"" dir="""_$$^%W1DIR_""" width=""98%"" border=""1"" cellspacing=""0"">",!
  W "<thead class=""hdfix"" >",!
  W "<tr>"
  W " <th width=""18%"">"_$$^%W1DICT("CODE")_"</th>",!
  W " <th width=""20%"">"_$$^%W1DICT("ITEMNAME")_"</th>",!
  W " <th width=""9%"">"_$$^%W1DICT("EM")_"</th>",!
  W " <th width=""7%"">"_$$^%W1DICT("PRICE")_"</th>",!
  W " <th width=""8%"">"_$$^%W1DICT("QNCOMP")_"</th>",!
  W " <th width=""8%"">"_$$^%W1DICT("QNREAL")_"</th>",!
  W " <th width=""6%"">"_$$^%W1DICT("QNDIF")_"</th>",!
  W " <th width=""10%"">"_$$^%W1DICT("SUMCOMP")_"</th>",!
  W " <th width=""10%"">"_$$^%W1DICT("SUMREAL")_"</th>",!
  W "</tr>",!
  W "</thead>",!
  ;
  D GLTMP
  S COLST=$O(@GLTMP@(99999),-1) ;; $COLST(NOM)
  I COLST<5,'$$SHOW S COLST=5
  ;
  I $G(NOM) D
  .;
  .F I=1:1:COLST D LINE(NOM,I)
  .I '$$SHOW N I1 F I1=I+1:1:I+5 D LINE(0,I1)
  ;
  I '$G(NOM) D
  .N I,I1,N1 S I=0,N1=""
  .N GLTMP D GLTMP
  .N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  S I=I+1,N1=N D LINE(0,N)
  .F I1=I+1:1:I+5 S N1=N1+1 D LINE(0,I1)
  Q
 ;
 ;
DIVCMNT(NOM) ;
  N COMMENT S COMMENT=""
  I $G(NOM) D
  .D GETINP^W4HSBGET("ITK",0,NOM)
  .S COMMENT=$G(W4HSB("COMMENT"))
  W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""0"" cellspacing=""0"">",!
  ;
  I $G(PRV),$$PRINT G ETB
  ;
  W " <tr>",!
  I '$$PRINT D 
  .W "<td width=""3%"">",!
  . S %W1PCEX("NOHD")=""
  . S %W1PCEX("NOHD1")=""
  . D DIVEXC^%W1PC1("W4TKDOC","%W1PCEX")
  .W "</td>"
  .W "<td width=""3%"">",!
  . W "&nbsp;"
  .W "</td>"
  .W "<td width=""3%"">",!
  . D FND
  .W "</td>"
  .W "<td>&nbsp;</td>"
  .W "<td width=""30%"">",!
  . D FINDIT
  .W "</td>"
  ;
  W "<td width=""4%"">"_$$^%W1DICT("COMMENT")_"</td>",!
  I '$$SHOW D
  .W "  <td width=""40%""><input type=""text"" size="""_$S($$1024^W4WDSCR:45,1:70)_""" maxlength=""75"" id=""comment"" value="""_$$H2U^%L1FRM(COMMENT)_"""></td>",!
  .W "  <td width=""3%"">&nbsp;</td>"
  .W "  <td "_$$^%W1ALIGN_" ><input type=""checkbox"" id=""chkprv"" >"_$$^%W1DICT("PRIVATEINF")_"</td>"
  I $$SHOW D
  .W "  <td id=""tdcmnt"" style=""color:black;font-weight:bold"">"_$$H2U^%L1FRM(COMMENT)_"</td>",!
  .I $G(PRV) W "<td id=""tdprv"">["_$$^%W1DICT("PRIVATEINF")_"]</td>"
  W " </tr>",!
ETB ;
  W "</table>",!
 Q
 ;
ONKEYPRESS ;
 S ONKEYPRESS=" onKeyPress=""OnKeyPress(event,'"_I_"','"_NOM_"')"" "
 Q
 ;
READONLY(NOM)
 S NOM=$G(NOM)
 N TX S TX=""
 I $$NOTEDIT(NOM) S TX=" readonly=""readonly"" "
 ;
 S TX=TX_" style=""color:black"
 I $$NOTEDIT(NOM) S TX=TX_";background-color:#eaeaea"
 S TX=TX_""""
 Q TX
 ;
 ;
NOTEDIT(NOM) Q 0
 ;
 ;
FINDIT ;
 W $$^%W1DICT("ITEMNUMBER") W $$NBSP^%L1FRM(2)
 W "<input id=""findItem"" type=""text"" size=""8"" "
 W " onKeyPress=""FindItemEnter(event)"" "
 W " onClick=""this.select()"" />"
 W "&nbsp;"
 W "<input type=""button"" id=""fnditbtn"" value="""_$$^%W1DICT("SEARCH")_""" "
  W " onClick=""FindItem()"" "
 W ">",!
 Q
 ;
LINE(NOM,I) ;
 N ONKEYPRESS D ONKEYPRESS
 N PRM S PRM=NOM_";"_I
 N A S A=$G(@GLTMP@(I))
 ;
 I $E(A)="~" D  Q
 .W "<tr><td colspan=""9"" style=""background-color:darkgreen;color:white;font-weight:bold;text-align:center"">"
 . W $E(A,2,200)
 .W "</td></tr>",!
 ;
 W "<tr id=""trid"_I_""" "
 D
 .I $L($G(%ARG("PAR"))),$$INPCODE(PRM)=%ARG("PAR") D  Q
 ..W " style=""background-color:lightyellow"" "
 .I $G(I)#2 W " style=""background-color:lightgrey"" "
 W ">"
 W "<td id=""tdcdid"_I_""" align=""center"" "
  W "  style=""cursor:pointer"" "
  N CD S CD=$$CODE(NOM,I)
  I $$SHOW!$$HOW!$G(NOM),CD'?.P W "onClick=""ShowItemCard('"_CD_"','ifr',self,'&VIEW=1&BACK=1')"" "
 W ">"_$$INPCODE(PRM) W "</td>",!
 ;
 W "<td id=""tdnmid"_I_""" align=""center"">"_$$INPNAME(PRM)_"</td>",!
 ;
 W " <td align=""center"">"
  W $$INPEM(PRM)
 W "</td>",!
 ;
 W " <td align=""center"">"_$$INPPRC(PRM)_"</td>",!
 ;
 N QNC,QNR S QNC=$$QNCOMP(NOM,I),QNR=$$QNREAL(NOM,I)
 W " <td align=""right"" dir=""LTR"" id=""qncomp"_I_""" "
 W " style=""cursor:pointer"" "
 ;;W " onClick=""ShowItemHist('code"_I_"','"_DAT_"')"" "
 W " onClick=""ShowItemHist('"_$$CODE(NOM,I)_"','"_DAT_"')"" "
 W " >"_$$INPQNC(PRM)_"</td>",!
 ;
 D TDLTR W ">"_$$INPQNR(PRM)_"</td>",!
 ;
 D TDLTR W " id=""qndif"_I_""">"_(QNR-QNC)_"</td>"
 S SQNC=SQNC+QNC,SQNR=SQNR+QNR
 S SUMC=$$SUMCOMP(NOM_";"_I),SUMR=$$SUMREAL(NOM_";"_I)
 S SSUMC=SSUMC+SUMC,SSUMR=SSUMR+SUMR
 ;
 D TDLTR
 W " id=""sumcomp"_I_""">"_$$INPSUMC(PRM)_"</td>",!
 ;
 D TDLTR W " id=""sumreal"_I_""">"_$$INPSUMR(PRM)_"</td>",!
 W "</tr>",!
 Q
 ;
 ;
INPCODE(PRM)
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST S ST=""
 N CODE S CODE=$$CODE(NOM,I)
 ;
 I $$SHOW!$$HOW!$G(NOM),CODE Q CODE
 N SPK S SPK=$$SPK(NOM)
 ;
 I '$$NOTEDIT(NOM) D
 .S ST=ST_"<img id=""delete"" src=""w4delete.jpg"" onClick=""Delete('trid"_I_"')"" >"
 ;
 S ST=ST_"&nbsp;<input type=""text"" name=""code"" id=""code"_I_""" size=""8"" maxlength=""14"" value="""_CODE_""" "
 S ST=ST_" onKeyUp=""OnKeyCode(event,'"_I_"','"_NOM_"',this)"" "_$$READONLY(NOM)
 ;
 I '$$NOTEDIT(NOM) D
 .S ST=ST_" onChange=""Find('code"_I_"','code"_I_"','name"_I_"','MLPAR','','','','','','&SPK="_SPK_"')"" >"
 .S ST=ST_"&nbsp;<img id=""codefltr"_I_""" src=""w3filter.jpg"" onClick=""Find('code"_I_"','code"_I_"','name"_I_"','MLPAR','','','','','','&SPK="_SPK_"')"" >"
 .S ST=ST_"&nbsp;<img src=""w4plus.jpg"" onClick=""Plus('"_NOM_"','"_I_"')"" "
 ;
 S ST=ST_" >"
 Q ST
 ;
 ;
INPNAME(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N NAME,DIRNAME
 S DIRNAME=$$DIRNAME
 N NM S NM=$$NAME(NOM,I)
 I NM?.P D
 .N CD S CD=$$CODE(NOM,I)
 .I $L(CD) S NM=$$MLNAME^W4MLPRT(CD)
 S NAME=$$SHOWNAME(NM)
 ;
 I $$SHOW!$$HOW!$G(NOM),NAME'="" Q NAME
 ;
 N ST
 S ST="<input type=""text"" dir="""_DIRNAME_""" size=""30"" "
 S ST=ST_"id=""name"_I_""" maxlength=""30"" value="""_NAME_""" "
 S ST=ST_$G(ONKEYPRESS)_" "_$$READONLY(NOM)
 S ST=ST_"onChange=""OnChangeName('"_I_"')"" >"
 Q ST
 ;
 ;
INPEM(PRM)
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST S ST=""
 N VL S VL=+$$GET(NOM,I,7) S:'VL VL=1
 N GLMLEM S GLMLEM=$$^W4GL("MLMIDA")
 ;
 I $$NOTEDIT(NOM)!$$SHOW D  Q ST
 .N ZN S ZN=$G(@GLMLEM@(VL))
 .I ZN="" S ST="&nbsp;" Q
 .S ST=$$H2U^%L1FRM(ZN)
 ;
 S ST="&nbsp;<select id=""em"_I_""" "
 S ST=ST_" onChange=""ChangeEM('code"_I_"','em"_I_"')"" >"
 S ST=ST_">"
 ;
 I '$D(@GLMLEM@(1)) S @GLMLEM@(1)="dcigi"
 ;
 N N S N="" F  S N=$O(@GLMLEM@(N)) Q:N=""  D
 .S ST=ST_"<option value="""_N_""" "_$S(N=VL:" selected=""selected"" ",1:"")_">"
 .S ST=ST_N_" "_$$H2U^%L1FRM($G(^(N)))_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
 ;
INPPRC(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 ;
 I $$SHOW Q $$NUM($$PRC(NOM,I))
 ;
 D ONKEYPRESS
 N ST
 S ST="<input type=""text"" "_$$LTR_" align=""right"" size=""5"" "
 S ST=ST_"id=""prc"_I_""" maxlength=""8"" onClick=""FocSel(this)"" "
 S ST=ST_"onKeyUp=""ChangeSum('"_I_"')"" onChange=""OnChangePrice('"_I_"')"" "
 S ST=ST_$G(ONKEYPRESS)_" "_$$READONLY(NOM)
 S ST=ST_"onBlur=""OnChangeSum(this)"" value="""_$$NUM($$PRC(NOM,I))_""">"
 Q ST
 ;
 ;
INPQNC(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST
 ;
 N QN S QN=$$QNCOMP(NOM,I)
 S ST=""
 I QN<0 S ST="<span style=""color:red"">"
 S ST=ST_$$NUM(QN)
 I QN<0 S ST=ST_"</span>"
 Q ST
 ;
INPQNR(PRM) ;
 N NOM,I,ST S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 I '$$SHOW,$$PRINT D  Q ST
 .S ST="<input type=""text"" size=""4"" />"
 ;
 N QN S QN=$$QNREAL(NOM,I)
 I $$SHOW D  Q $$NUM(QN)
 .I QN<0 S QN="<span style=""color:red"">"_QN_"</span>"
 ;
 D ONKEYPRESS
 ;
 S ST="<input type=""text"" "_$$LTR_" align=""right"" size=""6"" id=""qnreal"_I_""" "
 S ST=ST_"maxlength=""7"" onClick=""FocSel(this)"" "
 S ST=ST_"onKeyUp=""ChangeSum('"_I_"')"" onBlur=""OnChangeSum(this)"" "
 S ST=ST_$G(ONKEYPRESS)_" "_$$READONLY(NOM)
 S ST=ST_"value="""_$$NUM(QN)_""">"
 Q ST
 ;
INPSUMC(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 N SUMC S SUMC=$$SUMCOMP(NOM_";"_I)
 Q $S(SUMC<0:"<span style=""color:red"">",1:"")_$$NUM(SUMC)_$S(SUMC<0:"</span>",1:"")
 ;
INPSUMR(PRM) ;
 N SUMR S SUMR=$$SUMREAL(PRM)
 Q $S(SUMR<0:"<span style=""color:red"">",1:"")_$$NUM(SUMR)_$S(SUMR<0:"</span>",1:"")
 ;
SHOWTOT(NOM)
  W "<tr style=""background-color:yellow;font-weight:bold"">"
   D SPACE
   W " <td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
   D TDLTR W " id=""totqnc""><b>"_SQNC_"</b></td>"
   D TDLTR W " id=""totqnr""><b>"_SQNR_"</b></td>"
   D TDLTR W " id=""totdif""><b>"_(SQNR-SQNC)_"</b></td>"
   D TDLTR W " id=""totsumc""><b>"_$J(SSUMC,2,2)_"</b></td>"
   D TDLTR W " id=""totsumr""><b>"_$J(SSUMR,2,2)_"</b></td>"
  W "</tr>",!
 Q
 ;
GETSPK(NOM)
 I '$G(NOM) Q $$SPK
 Q $P($G(@$$GL@(NOM)),"\",1)
 ;
SPK(STAM)
 I $G(%ARG("SPK")) Q +%ARG("SPK")
 Q +$$GETP^%W1PRM("SPK")
 ;
GETDEP(NOM)
 I '$G(NOM) Q $$DEP
 Q $P($P($G(@$$GL@(NOM)),"\",3)," ")
 ;
DEP(STAM)
 I $G(%ARG("DEP")) Q +%ARG("DEP")
 Q +$$GETP^%W1PRM("DEP")
 ;
DEPNAME(NOM)
 I '$G(NOM),'$$DEP Q ""
 I '$G(NOM) Q $G(@$$^W4GL("DEP")@($$DEP))
 Q $P($P($G(@$$GL@(NOM)),"\",3)," ",2,20)
 ;
GETDAT(NOM)
 I '$G(NOM) Q $$SPA^%L1FRM($$GETP^%W1PRM("DAT"))
 Q $P($G(@$$GL@(NOM)),"\",4)
 ;
GETDOC(NOMDOC) ;
 Q "ITK"
 ;
GETPRMAM(STAM)
 Q $$GET^%W1PRM("PRMAM")
 ;
 ;
PUTHD(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D GLTMP
 S ST=PRM
 S HRA=$$CNWEB^%L1FRM($P(ST,";",5))
 S HRA=$$INVH^%L1FRM(HRA)
 S $P(@GLTMP,"\",9)=HRA
 Q
 ;
 ;
PUT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D GLTMP
 S ST=PRM
 S SH=$P(ST,";") Q:'SH
 S CD=$P(ST,";",2)
 S NAME=$$CNWEB^%L1FRM($P(ST,";",3))
 I $$DIRNAME="RTL" S NAME=$$INVH^%L1FRM(NAME)
 S PRC=$P(ST,";",4)
 S QNC=+$P(ST,";",5)
 S QNR=+$P(ST,";",6)
 S EM=$P(ST,";",7)
 S:'EM EM=1
 S @GLTMP@(SH)=CD_"\"_NAME_"\"_PRC_"\"_QNC_"\"_QNR_"\"_$G(PRMAM)_"\"_EM
 Q
 ;
 ;
SUBMIT(PRM) ; -- SAVE NEW
 N (JB,%ARG,%REM,PRM,PR)
 D PUT^%W3DEB("W4TKDOC1-SUBMIT","PRM=PRM & PR=PR")
 ;
 D GLTMP S COLST=$$COLST
 ;
 S NOM=$P(PRM,";",1)
 ;
 S HRA=$P(PRM,";",2)
 S HRA=$$CNWEB^%L1FRM(HRA)
 S PRV=$P(HRA,"~",2)
 S HRA=$P(HRA,"~")
 S HRA=$$INVH^%L1FRM(HRA)
 ;
 S SPK=$$GETSPK(NOM)
 I SPK="" S SPK=0
 S SPK1=$$SPKNAME(NOM)
 S DEP=$$GETDEP(NOM)
 S DEP1=$$DEPNAME(NOM)
 S DAT=$$DAT(NOM)
 ;
 S PRMAM=$$GETPRMAM
 ;
SBMTV ;
 N GL S GL=$$GL
 S NMBDOC=NOM
 I 'NOM S NMBDOC=$$LASTNOM+1
 ;
 I $G(NOM) D
 .N DATOLD,DT,VDOC
 .S DATOLD=$$DAT(NOM) D PUT^%W3DEB("W4TKDOC1-SUBMIT","DATOLD=DATOLD&NOM=NOM")
 .D  ; --------- DELETE OLD
 ..S DT=$$^%L1DC(DATOLD,3)
 ..S VDOC=$$DOC(NOM)
 ..N SPK S SPK=$G(%ARG("SPK")) I SPK="" S SPK=0
 ..D ^W4SETMLY(DT,VDOC,SPK,+NOM,-1)
 .
 .S NMBDOC=NOM
 ;
 K @GL@(NMBDOC)
 ;
 D ^%S3GLSV(GL_"("""_NMBDOC_""")",$$^W4FGIB,"K")
 ;
 S (SQNC,SQNR,SSUMC,SSUMR)=0
 S AHMAM=$$AHMAM(0)
 ;
 N N,I,SQN S N="",I=0,SQN=0 F  S N=$O(@GLTMP@(N)) Q:N=""  I N D
 .N ST S ST=$G(^(N))
 .I $E(ST)="~" Q
 .N QN,PRC
 .S QNC=$$QNCOMP(0,N),QNR=$$QNREAL(0,N),PRC=$$PRC(0,N)
 .S SUMC=$$SUMCOMP(0_";"_N),SUMR=$$SUMREAL(0_";"_N)
 .I 'QNC,'QNR,'PRC,'SUMC,'SUMR Q
 .S SQNC=SQNC+QNC
 .S SQNR=SQNR+QNR
 .N A S A=$G(@GLTMP@(N))
 .S I=I+1,@GL@(NMBDOC,I)=A ; --- !!!!!!-- SAVING --!!!!!!!!!
 .S SSUMC=SSUMC+SUMC
 .S SSUMR=SSUMR+SUMR
 ;
 ;;I 'SQNR Q "NODATA!"
 ;
 D PUT^%W3DEB("W4DOC-SUBMIT","SSUMC=SSUMC & SSUMR=SSUMR")
 ;
 L +@GL@(NMBDOC):1
 ;
 N STHD
 S STHD=SPK_"\"_SPK1_"\"_DEP_" "_DEP1_"\"_DAT_"\"_AHMAM_"\"_SSUMR_"\"_SSUMC_"\"_$ZD($H,"DD.MM.YY  24:60")_"\"_HRA_"\"_SQNC_"\"_SQNR_"\"_PRMAM
 ;
 D PUT^%W3DEB("W4DOC-SUBMIT","STHD=STHD&NMBDOC=NMBDOC")
 ;
 N VDOC S VDOC=$$GETDOC(NOM)
 ;
 ; -------- SAVING
 S @GL@(NMBDOC)=STHD
 K @GLTMP
 ;
 N DT S DT=$$^%L1DC(DAT,3)
 ;
 D PUT^%W3DEB("W4DOC-SUBMIT-SETMLY","DT=DT&VDOC=VDOC&SPK=SPK&DEP=DEP&NMBDOC=NMBDOC")
 I $G(SPK)="" S SPK=0
 ;
 D ^W4SETMLY(DT,VDOC,SPK,NMBDOC)
 ;
 S N="" F  S N=$O(@GL@(NMBDOC,N)) Q:N=""  I N D
 .N A S A=$G(^(N))
 .S $P(A,"\",4)=$P(A,"\",5)
 .S ^(N)=A
 ;
 D PUT^%W1PRM("LHBCUR",NMBDOC)
 ;
 L  ;
SUBMITE ;
 K @$$^W4MAIN("VRM")
 Q NMBDOC
 ;
 ;
GL(STAM) ;
 Q $$^W4GL("W4IDK")
 ;
GLTMP ;
 S GLTMP=$$^W4MAIN("TMPHBK")
 Q
 ;
GLTMPA ;
 S GLTMPA=$$^W4MAIN("TMPA")
 Q
 ;
 ;
GET(NOM,SH,NRZ)
 N GL,GLTMP
 S GL=$$GL
 D GLTMP
 N VL
 N SH0 S SH0=0 I NOM S SH0=$$COLST(NOM)
 ;;I '$G(NOM)!'$$SHOW!(NOM&(SH>SH0)) D  Q VL
 D  Q VL
 .S VL=$P($G(@GLTMP@(SH)),"\",NRZ)
 ;
 ;;S VL=$P($G(@GL@(NOM,SH)),"\",NRZ)
 Q VL
 ;
 ;
CODE(NOM,SH) ;
 Q $$GET(NOM,SH,1)
 ;
NAME(NOM,SH) ;
 Q $$GET(NOM,SH,2)
 ;
EM(NOM,SH) ;
 Q $$GET(NOM,SH,7)
 ;
PRC(NOM,SH) ;
 Q $J($$GET(NOM,SH,3),2,2)
 ;
QNCOMP(NOM,SH) ;
 N QN
 S QN=$$GET(NOM,SH,4)
 I QN["." Q $J(QN,2,2)
 Q QN
 ;
QNREAL(NOM,SH) ;
 N QN
 S QN=$$GET(NOM,SH,5)
 I QN<0,'$$SHOW S QN=0
 I QN["." Q $J(QN,2,2)
 Q QN
 ;
 ;
SUMCOMP(PRM) ;
 N NOM,SH S NOM=$P(PRM,";"),SH=$P(PRM,";",2)
 I '$$QNCOMP(NOM,SH)!'$$PRC(NOM,SH) Q "&nbsp;"
 ;;I $$PRMAM(NOM) Q $J($$SUMST(NOM,SH,"C")*100/(100+$$AHMAM(NOM)),2,2)
 Q $J($$SUMST(NOM,SH,"C"),2,2)
 ;
SUMREAL(PRM) ;
 N NOM,SH S NOM=$P(PRM,";"),SH=$P(PRM,";",2)
 I '$$QNREAL(NOM,SH)!'$$PRC(NOM,SH) Q "&nbsp;"
 ;;I $$PRMAM(NOM) Q $J($$SUMST(NOM,SH,"R")*(100+$$AHMAM(NOM))*.01,2,2)
 Q $J($$SUMST(NOM,SH,"R"),2,2)
 ;
SUMST(NOM,SH,PRM)
 N QN S QN=0
 I PRM="C" S QN=$$QNCOMP(NOM,SH)
 I PRM="R" S QN=$$QNREAL(NOM,SH)
 Q $J(QN*$$PRC(NOM,SH),2,2)
 ;
LASTNOM(STAM)
 Q $O(@GL@(999999),-1)
 ;
 ;
SPKNAME(NOM) ;
 N SPK S SPK=$$GETSPK(NOM)
 Q $$NAME^W4SPK(SPK)
 ;
DAT(NOM) ;
 I '$G(NOM) Q $$GETDAT
 N DAT
 N GLOB S GLOB=$$GL
 D PUT^%W3DEB("W4DOC-DAT","GLOB=GLOB & NOM=NOM")
 S DAT=$$SPA^%L1FRM($P($G(@GLOB@(NOM)),"\",4))
 I DAT="" Q $$GETDAT
 Q DAT
 ;
AHMAM(NOM) ;
 I '$G(NOM) Q $G(@$$^W4PRM@("MAM"))
 N AHMAM S AHMAM=$P($G(@$$GL@(NOM)),"\",5)
 I AHMAM="" Q $G(@$$^W4PRM@("MAM"))
 Q AHMAM
 ;
ISSUE(NOM) ;
 I '$G(NOM) Q $ZD($H,"DD.MM.YY")
 Q $P($G(@$$GL@(NOM)),"\",8)
 ;
CMNT(NOM) ;
 N GLTMP D GLTMP
 I '$G(NOM) Q $$H2U^%L1FRM($P($G(@GLTMP),"\",9))
 Q $$H2U^%L1FRM($P($G(@$$GL@(NOM)),"\",9))
 ;
PRMAM(NOM) ;
 I $$INP Q 0
 I '$G(NOM) Q $S($G(%ARG("PRMAM"))="":$$PRMAM^W4LKH,1:$G(%ARG("PRMAM")))
 Q $P($G(@$$GL@(NOM)),"\",11)
 ;
HRA(NOM) ;
 N HRA,GLTMP D GLTMP
 I '$G(NOM) Q $P($G(@GLTMP),"\",9)
 Q $P($G(@$$GL@(NOM)),"\",9)
 ;
DIRNAME()
 Q $$DIRNAME^W3PRM
 ;
SHOWNAME(NAME) ;
 I $$DIRNAME="RTL" Q $$H2U^%L1FRM(NAME)
 Q NAME
 ;
NUM(RKV)
 I RKV?."0"."."."0" Q "&nbsp;"
 Q RKV
 ;
SPACE D TDN,TDN,TDN
 Q
 ;
 ;
INIT ;
 D ^%W1ARG,^W3CSS,GLTMP
 I $G(FIRST) K @GLTMP
 D PUT^%W1PRM("SPK",$G(SPK))
 D PUT^%W1PRM("DEP",$G(DEP))
 D PUT^%W1PRM("DAT",$$SPA^%L1FRM($G(DAT)))
 D PUT^%W1PRM("DOC","ITK")
 S $P(@GLTMP,"\")=$G(SPK)
 S $P(@GLTMP,"\",2)=$G(SPK1)
 S $P(@GLTMP,"\",4)=$G(DAT)
 Q
 ;
DEL(SH) ;
 D PUT^%W3DEB("W4DOC-DEL","SH=SH")
 N GLTMP D GLTMP
 D DEL^%L1GSEQ(GLTMP,SH)
 Q
 ;
W4DIRD(DT,NOMDOC) ;
 L +@$$^W4GL("W4DIRD")@(DT):1
 S @$$^W4GL("W4DIRD")@(DT,NOMDOC)=$H
 L -@$$^W4GL("W4DIRD")@(DT)
 D ^%S3GLSV($$^W4GL("W4DIRD")_"("_DT_","_NOMDOC_")",$$^W4FGIB)
 Q
 ;
INP(NUMBER) ;
 Q ($E($$DOC($G(NUMBER)))="I")
 ;
DOC(NUMBER) ;
 N D
 I $L($G(%ARG("DOC"))) S D=%ARG("DOC")
 I $G(D)="" S D=$$GETP^%W1PRM("DOC")
 Q D
 ;
SHOW(STAM) ;
 I $G(%ARG("SHOW")) Q 1
 Q 0
 ;
PRINT(STAM) ;
 I $G(%ARG("PRINT")) Q 1
 Q 0
 ;
VIEWONLY(STAM) ;
 I $G(%ARG("VIEWONLY")) Q 1
 Q 0
 ;
HOW(STAM) ;
 I $$IDKSUG Q 2
 I $G(%ARG("HOW")) Q $G(%ARG("HOW"))
 Q 0
 ;
IDKSUG()
 Q $G(@$$^W4GL("W3PRM")@("IDKSUG"))
 ;
 ;
FRMLN(NOM,N,CD) ;
 N MH,QNCNM,IND,NM,QNC,QNR,IND
 I '$G(NOM) S MH=$J($$MLMHER^W4MLPRT(CD),2,2)
 I $G(NOM) S MH=$P($G(@$$GL@(NOM,N)),"\",3)
 S NM=$$MLNAME^W4MLPRT(CD)
 N DT S DT=$$^%L1DC(DAT,3) ;;-1
 I '$G(NOM) S QNC=$$QNC(CD,DT)
 I $G(NOM) S QNC=$P($G(@$$GL@(NOM,N)),"\",4)
 S QNR=QNC D:$G(NOM)  I QNR<0,'$$SHOW S QNR=0
 .N QR S QR=$P($G(@$$GL@(NOM,N)),"\",5)
 .I +QR'=+QNC S QNR=QNC_" => "_QR
 ;
 I '$$HOW,'$$IDKSUG D  Q
 .N EM I '$G(NOM) S EM=$$MLEMSFR^W4MLPRT(CD)
 .I $G(NOM) S EM=$P($G(@$$GL@(NOM,N)),"\",7)
 .S I=I+1,@GLTMP@(I)=CD_"\"_NM_"\"_MH_"\"_QNC_"\"_QNR_"\"_(QNR-QNC)_"\"_EM
 ;
 D GLTMPA
 ;
 I $$HOW!$$IDKSUG D  ; --- ABC SORT
 .N J
 .S IND=$$INV^%L1FRM(NM)
 .S IND=$$ENG^%L1FRM(IND,10)
 .N SUGP S SUGP=$$MLSUGP^W4MLPRT(CD)
 .S SUGP=$J(SUGP,7)
 .I $$IDKSUG S IND=SUGP_"^"_IND_"^"_$J(CD,8)
 .I '$$IDKSUG S IND=IND_"^"_$J(CD,8)
 .I $$HOW=1 S IND=$J(CD,8)
 .S @GLTMPA@(IND)=CD_"\"_NM_"\"_MH_"\"_QNC_"\"_QNR_"\"_(QNR-QNC)_"\1"
 Q
 ;
 ;
QNC(CD,DT) ;
 N QN S QN=+$$^W4GETMLY(CD,DT)
 I $G(NUMBER) D
 .N GLMLY S GLMLY=$$^W4GL("W4MLY")
 .N HD S HD=$G(@$$^W4GL("W4IDK")@(NUMBER))
 .N SPK S SPK=$P(HD,"\") S:SPK="" SPK=0
 .N QNI S QNI=$G(@GLMLY@(DT,CD,"I",SPK,"ITK",NUMBER))
 .S QN=QN-QNI
 Q QN
 ;
FND ;
  W "<img id=""imgsrc"" src=""w4find.png"" onClick=""SearchText()"" "
  W "style=""cursor:pointer;width:"_$$^W4KF(25)_"px;height:"_$$^W4KF(25)_"px"" />"
 Q
 ;
 ;
NEWPAR(NOM) ; 
 Q:'$G(NOM)
 N GL S GL=$$GL
 N TMPPAR S TMPPAR=$$^W4MAIN("TMPPAR") K @TMPPAR
 N N S N="" F  S N=$O(@GL@(NOM,N)) Q:N=""  I N D
 .N A S A=$G(^(N))
 .N CD S CD=$P(A,"\") Q:CD=""
 .S @TMPPAR@(CD)="" 
 ; 
 D GLTMP
 N GLPAR S GLPAR=$$GLMLPAR^W4MLPRT
 N SH S SH=$$COLST(NOM)
 N DT S DT=$$^%L1DC(DAT,3) ;;-1 ; ***
 ;
 S N="" F  S N=$O(@GLPAR@(N)) Q:N=""  D
 .I '$D(@TMPPAR@(N)) D
 ..S SH=SH+1
 ..N MH,QNCNM,IND,NM,QNC,QNR,IND
 ..S MH=$J($$MLMHER^W4MLPRT(N),2,2)
 ..S NM=$$MLNAME^W4MLPRT(N)
 ..S QNC=$$QNC(N,DT)
 ..S QNR=QNC I QNR<0 S QNR=0
 ..S @GLTMP@(SH)=N_"\"_NM_"\"_MH_"\"_QNC_"\"_QNR_"\"_(QNR-QNC)_"\"_$$MLEMSFR^W4MLPRT(N)
 ;
 S COLST=SH 
 Q
 ;
TMPA2TMP ;
 N N1 S N1=$O(@GLTMPA@("")) Q:N1=""
 N I S I=0
 N SUGO S SUGO=""
 ;
 S N="" F  S N=$O(@GLTMPA@(N)) Q:N=""  D
 .I $$IDKSUG D 
 ..S SUG=$P(N,"^")
 ..
 ..I SUG'=SUGO D
 ...N SUGP S SUGP=$$SPA^%L1FRM(SUG) S:SUGP="" SUGP=" "
 ...S I=I+1
 ...S @GLTMP@(I)="~"_SUGP_" "_$$H2U^%L1FRM($G(@GLSUGP@(SUGP)))
 ...S SUGO=SUG
 .
 .S I=I+1
 .S @GLTMP@(I)=@GLTMPA@(N)
 ;
 K @GLTMPA
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
