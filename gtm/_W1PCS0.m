%W1PCS ; [ 02.09.15 15:34 ] [ 30.05.14 12:40 ] [ 19.04.13 20:51 ]
 ; INPUT : MAXMIUN
SHEIL N %L1PCER ;
 D GLREP,GLPRM
 S %LNG=$G(^W1DICT,"H")
 N IJK,COD,%RNG,TH,DL,TYP
 I '$D(MAXMIUN),$D(@GLPRM@("MAXMIUN")) S MAXMIUN=^("MAXMIUN")
 D PUT^%W3DEB("%W1PCS","%L1PC=[%L1PC")
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) D
 .I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
 ;
SHEIL1 N COD,IJK,TYP,DL,%GETREST,TH
 I $D(%L1PC("SHEIL")) X %L1PC("SHEIL") Q
 S TH(1)=$$^%W1DICT("DATA_NAME")
 S TH(2)=$$^%W1DICT("FROM")
 S TH(3)=$$^%W1DICT("TO")
 S TH(4)=$$^%W1DICT("SORT")
 S TH(5)=$$^%W1DICT("TOT")
 S TH(6)=$$^%W1DICT("HEADER")
 W "<p></p>",!
 W "<p></p>",!
 W "<p></p>",!
 ;
 D GLREP,GLPRM
 N URL S URL="_self" ;
 ;;D NOSELECT^%W1JS
 W "<div align=""center"">",!
 W "<form method=""get"" dir="""_$$^%W1DIR_""" target="""_URL_""" onReset=""self.location.replace(unescape('"_$$GET^%W1PRM("HRFREP")_"'))"" >",!
 W "<input type=""hidden"" name=""JB"" value="""_$G(JB)_""" >"
 ;
 W "<table width=""80%"" border=1 cellspacing=""0"" dir="""_$$^%W1DIR_""" >",!
 N I W "<tr>" F I=1:1 Q:'$D(TH(I))  S TH=$$H2U^%L1FRM(TH(I)) D
 .I I=1 W "<th width=""16%"">"_TH_"</th>" Q
 .I I>3 W "<th width=""10%"">"_TH_"</th>" Q
 .W "<th width=""27%"">"_TH_"</th>"
 W "</tr>",!
 ;
 N DL,TYP,NM,GL
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK)  D
 .;;Q:$G(@GLREP@(0,COD,"SH"))=0
ZSH .;
 .S DL=$$DL^%W1PCRKV(%REPN,COD)
 .S TYP=$$TYP^%W1PCRKV(%REPN,COD)
 .W "  <tr "
 . I $G(@GLREP@(0,COD,"SH"))=0 W " style=""visibility:collapse"" " S CT(IJK)=+$G(CT(IJK-1)),SIK(IJK)=0
 . W ">",!
 .W "   <td>"
 .W "  &nbsp;"_$$H2U^%L1FRM($$NM^%W1PCRKV(%REPN,COD))_"</td>",!
 .I TYP'="D" D
 ..D TD(COD)
 .I TYP="D" D TDAT(COD)
 .W "  <td style=""text-align:center"">"_$S($G(MIUN(IJK)):$G(MIUN(IJK)),1:"&nbsp;")_"</td>",!
 .;;W " <td style=""text-align:center"">"_$S($G(SIK(IJK)):$G(SIK(IJK)),1:"&nbsp;")_"</td>",!
 .W " <td style=""text-align:center"">"
 . W "<input type=""checkbox"" id=""SIK"_IJK_""" name=""SIK"_IJK_""""
 . W $S($G(SIK(IJK)):" checked=""checked"" ",1:"")
 .W " /></td>",!
 .W "  <td style=""text-align:center"">"
 . ;;W $S($G(CT(IJK)):$G(CT(IJK)),1:"&nbsp;")
 . W "<select id=""CT"_IJK_""" name=""CT"_IJK_""">"
 . D
 .. N M S M(0)="NOHEAD"
 ..  S M(1)="HEADPAGE"
 ..  S M(2)="HEADLINE"
 ..  N J F J=0:1:2 D
 ...  W "<option "_$$SELCT(J,$G(CT(IJK)))_" value="""_J_""">",!
 ...   W $$^%W1DICT(M(J))
 ...  W "</option>",!
 . W "</select>"
 .W "  </td>",!
 .W "</tr>",!
 W "</table>",!
 W "<p></p>",!
 W "<p></p>",!
 D SHEIL3
 W "<p></p>",!
 W "<p></p>",!
 W "<input type=""submit"" style=""color:green"" value="""_$$^%W1DICT("SUBMIT")_""" />",!
 W "<input type=""reset"" style=""color:red"" value="""_$$^%W1DICT("BACK")_""" />",!
 W "</form>",!
 W "</div>",!
 Q
 ;
 ;
SELCT(J,NC)
 I J=NC Q " selected=""selected"" "
 Q ""
 ;
TD(COD) ;
 Q:$G(COD)=""
 N GL S GL=$TR($$GL^%W1PCRKV(%REPN,COD),"!+","")
 S ^LEVDEB(COD,"GL")=GL_"\"_%REPN_"\"_COD
 ;
 I GL'="",$$SMALLG(GL) W "<td align=""center"">" D SEL(GL,"ME"_COD) W "</td><td align=""center"">" D SEL(GL,"AD"_COD) W "</td>" Q
 ;
 W "<td align=""center"">"_$$VV("ME"_COD,COD,GL)_"</td>"
 W "<td align=""center"">"_$$VV("AD"_COD,COD,GL)_"</td>"
 Q
 ;
TDD(COD,PRE) ;
 W "<td width=""22%"" dir=""LTR"" align=""center"">"
  N VL
  D
  .I $D(%L1PC("VAL",PRE_COD)) D  Q
  ..S VL=%L1PC("VAL",PRE_COD)
  ..I VL?5N S VL=$ZD(VL,"DD.MM.YY")
  ..W VL,!
  .S VL=$$VL(PRE_COD)
  .S %W1DAT("NODAY")=""
  .D ^%W1DAT(PRE_COD,VL)
 W "</td>"
 Q
 ;
SHEIL2 ;---------------- HITUHIM NOSAFIM
 I $D(%L1PC("SHEIL")) Q
 N JJ,OLDCOD S JJ=0
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") S COD=$P(%L1PC("FLD"),"*",IJK) I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
SHEIL21 N COD,IJK,TYP,%GETREST S %BS=0
 D GLREP
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") S COD=$P(%L1PC("FLD"),"*",IJK) I COD'?.P D
 .S IJK1=IJK-MAXMIUN+13
 .S DL=$$DL^%W1PCRKV(%REPN,COD)
 .S TYP=$$TYP^%W1PCRKV(%REPN,COD)
 .D S0
 Q
 ;
 ;
SHEIL3 ; -- CODS WITH "-" -> ADDIT. TABLE
 N %L1PCER,A,DL3,TYP3,IJK,COD,Y1,Y2,CMIN,I ; --> %FLDMIN (-)
 S %FLDMIN=""
 N %I,COD D GLREP,GLPRM
 F %I=1:1:$L(@GLREP@("FLD"),"*") I $P($G(@GLREP@("FLD0")),"*",%I)="-"  D
 .S COD=$P(@GLREP@("FLD"),"*",%I)
 .Q:$G(@GLREP@(0,COD,"SH"))=0
 .I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)="" ;;99999999
 .S %FLDMIN=%FLDMIN_COD_"*"
 ;
 S %FLDMIN=$E(%FLDMIN,1,$L(%FLDMIN)-1)
 ;
 S @GLPRM@("FLDMIN")=%FLDMIN
 Q:%FLDMIN=""
 ;
SHEIL31 I $D(%L1PC("SHEIL")) Q
 ;
 D GLREP
 W "<table width=""80%"" border=1 cellspacing=""0"" rules=""rows"" dir="""_$$^%W1DIR_""" >",!
 N CMIN,IJK
 S CMIN=$L(%FLDMIN,"*")
 F IJK=1:1:$L(%FLDMIN,"*") D
ZSH3 .S COD=$P(%FLDMIN,"*",IJK) Q:COD=""
 .I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
 .N DL,TYP
 .S DL=$$DL^%W1PCRKV(%REPN,COD)
 .S TYP=$$TYP^%W1PCRKV(%REPN,COD)
 .S DL3(IJK)=DL,TYP3(IJK)=TYP
 .D S0
 .I $D(%L1PC("VAL",COD)),'$D(%L1GET) S %L1GET="V"
 .
 .W "<tr><td width=""16%"">&nbsp;"_$$H2U^%L1FRM($$NM^%W1PCRKV(%REPN,COD))_"</td>"
 .I TYP'="D" D TD(COD)
 .I TYP="D" D TDAT(COD)
 .W "<td width=""10%"">&nbsp;</td>"
 .W "<td width=""10%"">&nbsp;</td>"
 .W "<td width=""10%"">&nbsp;</td>"
 .W "<tr>",!
 W "</table>",!
 Q
 ;
 ;
KOT(STAM) Q $G(@GLPRM@("QUERY"))
 Q
 ;
S0 ;
 I ","_$P($P($G(GLOB2),"(",2),")")_","[(","_COD_",")!$D(%L1PC("S0",COD)) S %RNG("S0")=1
 Q
 ;
GLREP D GLREP^%W1PC Q
GLPRM S GLPRM=$$^%W1GLPRM Q
 ;
TDAT(COD) ;
 D TDD(COD,"ME"),TDD(COD,"AD")
 ;;W "<td>&nbsp;</td>"
 Q
 ;
 ;
CHECKPRM(STAM) ;
 N %REPN S %REPN=$G(@$$^%W1GLPRM@("REPN")) I %REPN="" Q "REPN"
 D PCPRM^%W1ARG(JB)
 ;
 I $G(%ERRDATE)'="" Q "DT:"_%ERRDATE
 ;
 N QUERY S QUERY=$G(@$$^%W1GLPRM@("QUERY"))
 ;
 N N,MASPRM,OU S OU=""
 S N="" F  S N=$O(@$$^%W1GLPRM@("VAL",N)) Q:N=""  I $L(N)>2 D
 .I $E(N,1,2)="ME" S MASPRM($E(N,3,20),"ME")=$G(^(N))
 .I $E(N,1,2)="AD" S MASPRM($E(N,3,20),"AD")=$G(^(N))
 ;
 D US I $L(OU) Q OU
 ;
 S N="" F  S N=$O(MASPRM(N)) Q:N=""  D
 .N ME,AD S ME=$G(MASPRM(N,"ME"))
 .S AD=$G(MASPRM(N,"AD"))
 .I AD,ME>AD S OU="AD"_N
 .I $$TYP^%W1PCRKV(%REPN,N)="D",$$^%L1DC(ME,3)'>$$^%L1DC(AD,3) S OU=""
 .I $$TYP^%W1PCRKV(%REPN,N)="D",OU'="" S OU=OU_"IDdd"
 ;
 Q OU
 ;
 ;
VL(CD) ;
 N VL S VL=$G(@$$^%W1GLPRM@("VAL",CD))
 Q $$H2U^%L1FRM(VL)
 ;
REPNAME(STAM) ;
 N %REPN S %REPN=$G(@$$^%W1GLPRM@("REPN")) I %REPN="" Q "REPN"
 D GLREP
 N REPNAME
 S REPNAME=$G(@GLREP)
 N QUERY
 S QUERY=$G(@$$^%W1GLPRM@("QUERY"))
 I $L(QUERY) S REPNAME=QUERY_" - "_REPNAME
 Q REPNAME
 ;
SEL(GLB,ID) ;
 N VV
 S VV="<select name="""_ID_""" id="""_ID_""">"
 N GLB1 I $E(GLB)="^" S GLB1=GLB
 E  S GLB1="^"_GLB
 S VV=VV_"<option value="""">"_$$^%W1DICT("ALLKAV")_"</option>"
 N N S N=""
 N GLB2 S GLB2=GLB1
 I GLB2["|" S GLB2="^"_$P(GLB1,"|",3,10)
 I GLB2["[" S GLB2="^"_$P(GLB1,"]",3,10)
 I GLB2="^LKH" S N=999
 F  S N=$O(@GLB1@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .I GLB2="^NAME" S A=$G(^(N,1))
 .N VL S VL=$$H2U^%L1FRM($P(A,"**"))
 .S VV=VV_"<option value="""_N_""" "_$S(N=$$VL(ID):" selected=""selected""",1:"")_">"_N_"&nbsp;&nbsp;"_VL_"</option>"
 S VV=VV_"</select>"
 W VV
 Q
 ;
SMALLG(GLB) ;
 I $G(GLB)="" Q 0
 N GLB1 S GLB1=GLB ;$S($E(GLB)="^":"",1:"^")_GLB
 ;
 N I,N S N="" F I=1:1:39 S N=$O(@GLB1@(N)) Q:N=""
 I N="" Q 1
 Q 0
 ;
VV(ID,COD,GL)
 N VV
 N TYP,LEN
 S LEN=$$DL^%W1PCRKV(%REPN,COD)
 S TYP=$$TYP^%W1PCRKV(%REPN,COD)
 ;
 S VV="<table width=""100%"" border=""0""><tr><td>"
 S VV=VV_"<input type=""text"" style=""text-align:right"""
 S VV=VV_" dir="""_$S(TYP="H":$$^%W1DIR,1:"LTR")_""""
 S VV=VV_" size=""12"" "
 S VV=VV_" maxlength="""_LEN_""""
 S VV=VV_$S(TYP="H":"",1:" onClick=""this.select()""")
 S VV=VV_" name="""_ID_""" id="""_ID_""""
 S VV=VV_" value="""_$$VL(ID)_""">"
 ;
 S VV=VV_"</td>"
 I $G(GL)'="" D
 .S VV=VV_"<td width=""40%"" "_$$^%W1ALIGN_" >"
 .S VV=VV_" &nbsp;&nbsp; <input type=""button"""
 .S VV=VV_" value="""_$$^%W1DICT("SEARCH")_""""
 .S VV=VV_" onClick=""Find('"_ID_"','"_GL_"')"" />"
 ;
 S VV=VV_"</td></tr></table>"
 ;
 Q VV
 ;
 ;
US ;
 S OU=""
 I %REPN="W4DPMH",QUERY["zepnfd" D  Q
 .I '$G(MASPRM("PARIT","ME")),'$G(MASPRM("SUGP","ME")) D
 ..N MEDT,ADDT
 ..S MEDT=$$GETP^%W1PRM("W4DPMHDT1")
 ..S ADDT=$$GETP^%W1PRM("W4DPMHDT2")
 ..S ^LV("MEDT")=MEDT,^LV("ADDT")=ADDT
 ..I ADDT-MEDT>10 S OU="ITEMORGROUPMUST:MEPARIT"
 ;
 I %REPN="W4PRHZ" D  Q
 .I '$G(MASPRM("PAR","ME")) D
 ..N MEDT,ADDT
 ..S MEDT=$G(MASPRM("TRH","ME"))
 ..S ADDT=$G(MASPRM("TRH","AD"))
 ..S ^LV("MEDT")=MEDT,^LV("ADDT")=ADDT
 ..I ADDT-MEDT>10 S OU="ITEMMUST:MEPAR"
 ;
 Q
