%W1PCS ; [ 22.07.26 06:25 ] [ 19.07.26 16:55 ] [ 13.07.26 08:22 ] 
 ; INPUT : MAXMIUN
SHEIL N %L1PCER ;
 D GLREP,GLPRM
 S PRTN="JB"_$G(JB)
 ;
 I $$PCZ,$D(@GLREP@("QUERY"))>9 D  ; -- 26.11.25
 .S @GLREP@("BASE","FLD0")=$G(@GLREP@("FLD0"))
 .K @GLREP@("FLD0")
 .S @GLREP@("BASE","MIUN")=$G(@GLREP@("MIUN"))
 .K @GLREP@("MIUN")
 .S @GLREP@("BASE","CT")=$G(@GLREP@("CT"))
 .K @GLREP@("CT")
 .S @GLREP@("BASE","SIK0")=$G(@GLREP@("SIK0"))
 .K @GLREP@("SIK0")
 ;
 S %LNG=$G(^W1DICT,"H")
 N IJK,COD,%RNG,TH,DL,TYP
 I '$G(MAXMIUN),$G(@GLPRM@("MAXMIUN")) S MAXMIUN=^("MAXMIUN")
 D PUT^%W3DEB("%W1PCS","%L1PC=[%L1PC")
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK) D
 .I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
 ;
 N COD,IJK,TYP,DL,%GETREST,TH
 I $D(%L1PC("SHEIL")) X %L1PC("SHEIL") Q
 S TH(1)=$$^%W1DICT("DATA_NAME")
 S TH(2)=$$^%W1DICT("FROM")
 S TH(3)=$$^%W1DICT("TO")
 S TH(4)=$$^%W1DICT("SORT")
 S TH(5)=$$^%W1DICT("TOT")
 S TH(6)=$$^%W1DICT("HEADER")
 W "<p></p>",!
 ;
 D GLREP,GLPRM
 N URL S URL="_self" ;
 ;
 W "<div align=""center"">",!
 I $$PCZ G PCS1
 ;
 W "<form id=""FormAsk"" method=""get"" dir="""_$$^%W1DIR_""" target="""_URL_""" "
 D 
  .I '$$NEWMENU^W4PRM!$$GETP^%W1PRM("NOBACK2BO") W "onReset=""self.location.replace(unescape('"_$$GET^W4STACK("HRFREP",1)_"'))"" >",! Q
  .W "onReset=""self.location.replace('w5bo.jsp?JB="_$G(JB)_"')"" "
 W "<input type=""hidden"" name=""JB"" value="""_$G(JB)_""" >"
 ;
 D DOPASK
PCS1 ;
 ;
 I $$PCZ D QRYNAME
 ;
 D OPTBL(1) W ">",!
 N I W "<tr>" F I=1:1 Q:'$D(TH(I))  S TH=$$H2U^%L1FRM(TH(I)) D
 .I I=1 W "<th width=""16%"">"_TH_"</th>" Q
 .I I>3 W "<th width=""10%"">"_TH_"</th>" Q
 .W "<th width=""27%"">"_TH_"</th>"
 W "</tr>",!
 ;
 N DL,TYP,NM,GL
 F IJK=1:1:MAXMIUN S COD=$P(%L1PC("FLD"),"*",IJK)  D
ZSH .Q:COD=""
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
 .W "  <td style=""text-align:center"">"
 .D
 ..I '$$PCZ W $S($G(MIUN(IJK)):$G(MIUN(IJK)),1:"&nbsp;") Q
 ..I $$PCZ D
 ...W "<select id=""SORT"_IJK_""">",! 
 ... N JJ F JJ=1:1:MAXMIUN D 
 .... W "<option value="""_JJ_""" "
 .... I $G(MIUN(IJK)),+JJ=+$G(MIUN(IJK)) W " selected=""selected"" "
 .... I '$G(MIUN(IJK)),+JJ=+IJK W " selected=""selected"" "
 .... W ">"_JJ_"</option>",!
 ...W "</select>",! 
 .W "</td>",!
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
 ;
 I $$PCZ W "<p></p>" D  G ESHEIL
 .W "<table>",!
 . W "<tr>",!
 .  W "<td><button style=""color:blue"" onClick=""ChangeFieldList()"">"_$$^%W1DICT("CHANGEFIELDLIST")_"</button></td>"
 .  W "<td><button style=""color:green"" onClick=""Submit()"">"_$$^%W1DICT("SUBMIT")_"</button></td>"
 .  I $L($$QUERY) D
 ..  W "<td><button style=""background-color:red;color:black;font-weight:bold"" onClick=""DelQuery()"">"_$$^%W1DICT("DELETE")_"</button>"
 .  W "<td><button style=""color:red"" onClick=""Back()"">"_$$^%W1DICT("BACK")_"</button>"
 . W "</tr>",!
 .W "</table>",!
 ;
 W "<p></p>",!
 D HRTAG W "<br>",!
 D SHEIL3
 W "<p></p>",!
 D HRTAG
 W "<p></p>",!
 D SHEIL2
 W "<p></p>",!
 I $$DAT D SHOWDAYS W "<p></p>",!
 I $$GETP^%W1PRM("DLVREP") D SUGMSL
 ;
 W "<input type=""submit"" style=""color:green"" value="""_$$^%W1DICT("SUBMIT")_""" />",!
 W $$NBSP^%L1FRM(5)
 W "<input type=""reset""  style=""color:red"" value="""_$$^%W1DICT("BACK")_""" />",!
ESHEIL ;
 W "</form>",!
 W "</div>",!
 Q
 ;
OPTBL(BORD) ;
 W "<table id=""TbPrm"" width=""80%"" border="""_BORD_""" cellspacing=""0"" "
 ;;W " style=""border:grey"" "
 W " dir="""_$$^%W1DIR_""" "
 Q
 ;
HRTAG ;
 D OPTBL(0) W ">",!
 W "<tr><td><hr STYLE=""border-style:dotted""></td></tr>",!
 W "</table>",! 
 Q
 ;
SELCT(J,NC)
 I J=NC Q " selected=""selected"" "
 Q ""
 ;
TD(COD) ;
 Q:$G(COD)=""
 N GL S GL=$TR($$GL^%W1PCRKV(%REPN,COD),"!+","")
 ;
 I GL'="",$$SMALLG(GL) W "<td align=""center"">" D SEL(GL,"ME"_COD) W "</td><td align=""center"">" D SEL(GL,"AD"_COD) W "</td>" Q
 ;
 W "<td align=""center"" "_$$STYLE^%W1DIR
 W ">"_$$VV("ME"_COD,COD,GL)_"</td>"
 W "<td align=""center"" "_$$STYLE^%W1DIR
 W ">"_$$VV("AD"_COD,COD,GL)_"</td>"
 Q
 ;
TDD(COD,PRE) ;
 W "<td width=""22%"" "_$$STYLE^%W1DIR("LTR")_" align=""center"">"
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
 N %W1PCS2 S %W1PCS2=""
 N JJ,OLDCOD S JJ=0
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") S COD=$P(%L1PC("FLD"),"*",IJK) I '$D(%L1PC("VAL",COD)) S @("ME"_COD)="",@("AD"_COD)=""
SHEIL21 N COD,IJK,TYP,%GETREST S %BS=0
 D GLREP
 W "<table width=""80%"" border=1 cellspacing=""0"" rules=""rows"" dir="""_$$^%W1DIR_""" >",!
 D OPTBL(1) W " rules=""rows"" >",!
 ;
 F IJK=MAXMIUN+1:1:$L(%L1PC("FLD"),"*") S COD=$P(%L1PC("FLD"),"*",IJK) I COD'?.P D
 .S IJK1=IJK-MAXMIUN+13
 .S DL=$$DL^%W1PCRKV(%REPN,COD)
 .S TYP=$$TYP^%W1PCRKV(%REPN,COD)
 .D S0
 .D SHTR(COD,TYP)
 W "</table>",!
 Q
 ;
 ;
MULTY(NUM,DL)
 Q $TR($J("",DL)," ",NUM)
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
 D OPTBL(1) W " rules=""rows"" >",!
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
 .D SHTR(COD,TYP)
 W "</table>",!
 Q
 ;
SHTR(COD,TYP) ;
 W "<tr><td width=""16%"">&nbsp;"_$$H2U^%L1FRM($$NM^%W1PCRKV(%REPN,COD))_"</td>"
 I TYP'="D" D TD(COD)
 I TYP="D" D TDAT(COD)
 W "<td width=""10%"">&nbsp;</td>"
 W "<td width=""10%"">&nbsp;</td>"
 W "<td width=""10%"">&nbsp;</td>"
 W "<tr>",!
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
GLREP S GLREP=$$^%W1GLREP
 Q
 ;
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
 D PCPRM^%W1ARG(JB) ; ---> $$^%W1GLPRM("VAL","ME","AD"
 ;
 I $G(%ERRDATE)'="" Q "DT:"_%ERRDATE
 ;
 N QUERY S QUERY=$$QUERY
 ;
 N N,MASPRM,OU S OU=""
 S N="" F  S N=$O(@$$^%W1GLPRM@("VAL",N)) Q:N=""  I $L(N)>2 D
 .I $E(N,1,2)="ME" S MASPRM($E(N,3,20),"ME")=$G(^(N))
 .I $E(N,1,2)="AD" S MASPRM($E(N,3,20),"AD")=$G(^(N))
 ;
 D US I $L(OU) Q OU
 ;
 S N="" F  S N=$O(MASPRM(N)) Q:N=""  D
 .N ME,AD,TYP
 .S ME=$G(MASPRM(N,"ME"))
 .S AD=$G(MASPRM(N,"AD"))
 .S TYP=$$TYP^%W1PCRKV(%REPN,N)
 .I ME!AD,ME>AD S OU="AD"_N
 .I ME,ME?2N1"."2N1"."2N,$$^%L1DC(ME,3)'>$$^%L1DC(AD,3) S OU=""
 .I ME?2N1"."2N1"."2N,$$^%L1DC(ME,3)>$$^%L1DC(AD,3) S OU="AD"_N
 .I TYP="D",OU'="" S OU=OU_"IDdd"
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
 S QUERY=$$CLR^%W1PC($$QUERY)
 I $L(QUERY) S REPNAME=QUERY_" - "_REPNAME
 S REPNAME=$$CNWEB^%L1FRM(REPNAME)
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
 I GLB1["^|M|" S GLB1="^|$$^W3MAIN|"_$P(GLB1,"|",3,10)
 ;
 F  S N=$O(@GLB1@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .I GLB2="^NAME" S A=$G(^(N,1))
 .I GLB2="^W4PLGN" S A=$G(@GLB1@(1,"DESCR",N))
 .I GLB2="^B1CLUB" S A=$$NAMEI^WBCLUB(N)
 .N VL S VL=$$H2U^%L1FRM($P(A,"**"))
 .N N1 S N1=N I $TR(N1," .,'`""","")?1A.A S N1=""
 .S VV=VV_"<option value="""_N_""" "_$S(N=$$VL(ID):" selected=""selected""",1:"")_">"_N1_"&nbsp;&nbsp;"_VL_"</option>"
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
 N VL S VL=$$VL(ID)
 I $D(%W1PCS2),$E(ID,1,2)="ME" S VL="-"_$$MULTY(9,LEN)
 I TYP="N",$E(ID,1,2)="ME" S VL="-"_$$MULTY(9,LEN)
 I $D(%W1PCS2),$E(ID,1,2)="AD" S VL=$$MULTY(9,LEN)
 ;
 S VV="<table width=""100%"" border=""0"" dir="""_$$^%W1DIR_"""><tr>"
 S VV=VV_"<td align=""center"" >"
 D 
 .I $D(%L1PC("VAL",ID)) D  Q
 ..S VL=%L1PC("VAL",ID)
 ..W VL,!
 .
 .S VV=VV_"<input type=""text"" style=""text-align:right"" "
 .S VV=VV_" dir="""_$S(TYP="H":$$^%W1DIR,1:"LTR")_""""
 .S VV=VV_" size=""12"" "
 .S VV=VV_" maxlength="""_LEN_""""
 .S VV=VV_$S(TYP="H":"",1:" onClick=""this.select()""")
 .S VV=VV_" name="""_ID_""" id="""_ID_""""
 .S VV=VV_" value="""_VL_""">"
 ;
 I $G(GL)'="" D
 .I GL="^PAR"!($P(GL,"|",3)="PAR")!($P(GL,"]",3)="PAR"),$D(@$$^W4GL("P1SET"))>9,$E(ID,1,2)="ME" D
 ..S VV=VV_"</td><td width=""20%"">"
 ..S VV=VV_" &nbsp;&nbsp; <input type=""button"""
 ..S VV=VV_" value="""_$$^%W1DICT("SET")_""""
 ..S VV=VV_" onClick=""FindSet('"_ID_"','"_GL_"')"" />"
 .
 .S VV=VV_"</td><td width=""30%"" "_$$^%W1ALIGN_" >"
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
 ..I ADDT-MEDT>10 S OU="ITEMORGROUPMUST:MEPARIT"
 ;
 I %REPN="W4PRHZ" D  Q
 .I $G(MASPRM("PAR","ME"))="" D
 ..N MEDT,ADDT
 ..S MEDT=$G(MASPRM("TRH","ME"))
 ..S ADDT=$G(MASPRM("TRH","AD"))
 ..I ADDT-MEDT>10 S OU="ITEMMUST:MEPAR"
 ;
 I %REPN="DLVLK" D
 .N KINDDAT
 .S KINDDAT=$G(%ARG("KINDDAT"))
 .I KINDDAT?1N D PUT^%W1PRM("KINDDAT",KINDDAT) 
 Q
 ;
 ;
DOPASK ; 
 I %REPN="DLVLK" D
 .W "<select id=""KINDDAT"" name=""KINDDAT"" >",! 
 . W "<option value=""0"" "_$$DOPASKSEL(0)_">"_$$^%W1DICT("PERSNDDAT")_"</option>",!
 . W "<option value=""1"" "_$$DOPASKSEL(1)_">"_$$^%W1DICT("PERORDDAT")_"</option>",!
 . W "<option value=""2"" "_$$DOPASKSEL(2)_">"_$$^%W1DICT("PERPAYDAT")_"</option>",!
 .W "</select>",! 
 .W "<br><br>",!
 Q
 ;
DOPASKSEL(VL) ; 
 I VL=+$$GETP^%W1PRM("KINDDAT") Q " selected=""selected"" "
 Q ""
 ;
DAT(STAM) ; 
 N OK S OK=0
 N FLD,COD S FLD=$G(@$$^%W1GLREP@("COD"))
 ;;S ^AA("W1PCS","FLD")=FLD
 I $G(%REPN)'="" D  Q OK
 .N IJK F IJK=1:1:$L(FLD,"*") S COD=$P(FLD,"*",IJK)  D  Q:OK
 ..S TYP=$$TYP^%W1PCRKV(%REPN,COD) I TYP="D" S OK=1
 ;
 N N
 S N="" F  S N=$O(@$$^%W1GLPRM@("VAL",N)) Q:N=""  D
 .I N["DAT"!(N["TRH") S OK=1
 Q OK 
 ;
 ; 
SHOWDAYS ;
 N DAYS S DAYS=$$GETP^%W1PRM("REPDAYS")
 N J F J=1:1:7 D
 .W $$^%W1DICT("DAY"_J)
 .W "<input type=""checkbox"" name=""day"_J_""" id=""day"_J_""" "
 .I $E(DAYS,J)'=0 W "checked=""checked"" "
 .W "/>"
 Q
 ;
PCZ() ;
 Q +$$GETP^%W1PRM("W1PCZ") 
 ;
BORD() ; 
 Q "style=""cursor:pointer;border:double 3px brown;"" "
 ;
QUERY() ;
 N QUERY
 I $L($G(%ARG("QUERY"))) Q %ARG("QUERY")
 S QUERY=$G(@$$^%W1GLPRM@("QUERY"))
 Q QUERY
 ;
QRYNAME ;
 N QUERY S QUERY=$$QUERY
 S QUERY=$$H2U^%L1FRM(QUERY)
 I QUERY=0 S QUERY=""
 S QUERY=$$RPL^%L1FRM(QUERY,"""","&quot;") 
 W $$^%W1DICT("QUERYNAME")_"&nbsp;"
 W "<input id=""QUERY"" type=""text"" size=""80"" value="""_QUERY_""" />",!
 W "<p></p>",!
 Q
 ;
SUGMSL ; 
 W "<table>",! 
 W "<tr>"
   W "<td>"_$$^%W1DICT("TAWONLY")_" <input type=""checkbox"" name=""SUGTAW"" checked=""checked""></td>"
   W "<td>"_$$^%W1DICT("DLVONLY")_" <input type=""checkbox"" name=""SUGDLV"" checked=""checked""></td>"
   W "<td>"_$$^%W1DICT("BIDS")_" <input type=""checkbox"" name=""SUGBID"" checked=""checked"" ></td>"
   I $$PAPJ^W4PRM D
   .W "<td>"_$$^%W1DICT("COUPONS")_" <input type=""checkbox"" name=""SUGCPN"" checked=""checked"" ></td>"
  W "</tr>",! 
 W "</table>",! 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
