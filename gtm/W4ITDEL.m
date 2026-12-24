W4ITDEL(ORD) ; [ 30.06.22 13:34 ] [ 29.06.22 21:22 ] [ 30.06.21 08:43 ] 
 ;----------------------------------------------------------------------------
 ; K - POR NOM V TBL
 ; I - NOM ST V ^TMPORD
 ;----------------------------------------------------------------------------
 N (%ARG,JB,ORD,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S PR800=$$GET^%W1PRM("PR800")
 D KILL^%W3DEB("W4ITDEL")
 D PUT^%W3DEB("W4ITDEL","W3ORDLS=W3ORDLS & ARG=[%ARG")
 Q:'$G(ORD)
 ;
 I $$NEW Q:$$^W4GETHZ(ORD)'=1  ; --- IF FIRST VIEW THEN ORDER --> ^TMPORD
 ;
 I $$MOVEFROM D
 .K @$$^W4MAIN("TMPMVD0")
 .M @$$^W4MAIN("TMPMVD0")=@$$^W4TMPORD
 ;
 D NOSELECT^%W1JS
 D TMPS
 ;
 D W("<div align=""center"">")
 ;
 D W("<table width=""100%"" cellspacing=""0"" class=""vw"" border=""1"" ")
 D W(" dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_""" ")
 D W(" id=""TblOrdVw"" name=""TblOrdVw"" >")
 ;
 N TR S TR="<tr style=""background-color:"_$$FNFG^W4CSS_";color:white"">"
 D W(TR)
 S CC=0
 S CC=CC+1 D W("  <th style=""width:5%"">"_$$^%W1DICT("NPP")_"</th>")
 S CC=CC+1 D W("  <th style=""width:12%"">"_$$^%W1DICT("ITEMCODE")_"</th>")
 S CC=CC+1 D W("  <th style=""width:24%"">"_$$^%W1DICT("ITEMNAME")_"</th>")
 S CC=CC+1 D W("  <th style=""width:12%"">"_$$^%W1DICT("PRICE")_"</th>")
 S CC=CC+1 D W("  <th style=""width:12%"">"_$$^%W1DICT("DISCPERCENT")_"</th>")
 S CC=CC+1 D W("  <th style=""width:12%"">"_$$^%W1DICT("QUANT")_"</th>")
 S CC=CC+1  D W("  <th>"_$$^%W1DICT("COMMENT2KITCHEN")_"</th>")
 S CC=CC+1 D W("  <th style=""width:15%"">"_$$^%W1DICT($S($$TS:"QN2PAY",$$MOVEFROM:"MVQUANT",1:"DELQUANT"))_"</th>")
 D W(" </tr>")
 ;
 W ! S PR0=0
 N L,K,K0,IL,ITRA
 S L=$$BEG S:L<1 L=1 S K=L
 ;
 S CUR=1
 I '$$NEW S CUR=$$IND($$CUR)
 ;
 S SIZEPAGE=470,RSIZE=0
 I $$^W4TABLET S SIZEPAGE=400
 ;
 S IL=L I L>1 S IL=$$IND(L) ; -- NP TBL --> IND TMPORD
 ;
 S K0=K,FIRSTSIZE=1,ITRA=0,FLCUR=0,FLCUR0=0,FLDEL=0,PRT=""
 N ITMP S ITMP=0
 N TMPDEL S TMPDEL=$$^W4MAIN("TMPDEL") K @TMPDEL
 ;
 N I F I=IL:1 Q:'$D(@$$^W4TMPORD@(I))  D
 .N A,AT S A=$G(^(I)),AT=A
 .I $$NEW S @TMPS@($$UR,K)=I
 .N QNDELI S QNDELI=$$QNDEL(I)
 .
 .I $$LV(A)=0 D  ; --------------- MAIN ITEM
 ..S ITRA=$$ITRAST(I)
 ..I ITRA'>0 S PR0=0 Q
 ..I $$^W4CDSRV($$CD^W3HZMST(A)) S PR0=0 Q
 ..S PR0=1,QNIT1=""
 ..I RSIZE+40>SIZEPAGE,FIRSTSIZE D SETLAST(K0) S FIRSTSIZE=0
 ..S RSIZE=RSIZE+40
 ..
 ..S FLCUR=0 I I=CUR S FLCUR=1
 ..S PRFULL=0
 ..I I=$$IND($$CUR),$$ITRAST(I)-$$QNDEL(I)<1 S PRFULL=1
 ..S FLDEL=0 I $$QNDEL(I) S FLDEL=1
 ..
 ..S ST="<tr id=""LV0"_I_""" name=""LV0"_I_""" "
 ..S ST=ST_" class="""_$S(K=1&$$NEW!(I=CUR):"vwc",$$QNDEL(I):"vwd",1:"vw0")_""""
 ..S ST=ST_" style=""height:"_$$^W4KF(40)_"px"" "
 ..S ST=ST_" "_$$^W4TOUCH_"=""SetCur('"_$$INDK(I)_"')"">"
 ..D W(ST)
 ..S K0=K D K ; -- SHOW K
 ..
 ..S PRT=$$CD(A)
 ..
 ..D W("  <td>&nbsp;"_PRT_"</td>")
 ..
 ..D W("   <td style='font-size:"_$$^W3FSZ_"'>&nbsp;"_$$NAM(A)_"</td>")
 ..
 ..N MH S MH=$$MH(A)
 ..D W("   <td align=""center"" dir=""LTR"">&nbsp;"_MH_"</td>")
 ..D W("   <td align=""center"" dir=""LTR"">&nbsp;"_$$AHP(A)_"</td>")
 ..
 ..D W("   <td align=""center"" dir=""LTR"">&nbsp;"_ITRA_"</td>")
 ..
 ..D CMTD ; ---- SHOW COMMENT
 ..
 ..D W("   <td align=""center"" dir=""LTR"" >")
 ..D W("     <input type=""text"" id=""QND"_I_""" size=""2"" value="""_QNDELI_""" style=""font-size:"_$$^W3FSZ(12)_";text-align:center"" readonly=""readonly"" />")
 ..D W("   </td>")
 ..S ITMP=ITMP+1
 ..D
 ...S $P(A,"~",5)=QNDELI
 ...S @TMPDEL@(ITMP)=A
 ..
 ..I '$$DEL(I) S @$$^W4TMPORD@("DEL",I)=""
 ..
 ..D W("</tr>")
 .
 .
 .I $$LV(A)>0 D  ; --------------- ADDONS ---------
 ..I $$CDA(A) Q
 ..I $$CDC(A) Q
 ..Q:'PR0
 ..Q:$$QNR(A)'>0
 ..S ITRAT=$$ITRAST(I)
 ..I $$LV(A)=1 S QNIT1=+ITRAT
 ..I ITRAT'>0 Q
 ..I ITRAT,'ITRA S ITRAT=""
 ..S ITRAT=ITRAT_$$DOP^W4PIZZA($$QNST^W3HZMST(JB,I))
 ..
 ..N PREZAT S PREZAT=0
 ..
 ..I $$^W4EZAT(PRT) D
 ...I $$^W4MULTY S PREZAT=0
 ...I '$$^W4MULTY S PREZAT=$S(ITRA>1:2,1:1)
 ..
 ..I PREZAT D
 ...S FLCUR=0 I I=CUR S FLCUR=1
 ...I $$LV(A)=2,$$IND1(I)=CUR S FLCUR=1
 ...S FLDEL=0 I $$QNDEL(I) S FLDEL=1
 ..;
 ..I PRFULL S FLCUR=1
 ..
 ..I 'PREZAT,$$LV(A)=1,ITRA>1!$$QNPZ^W4PIZZA(ITRAT) D
 ...S:ITRAT["*" ITRAT=$P(ITRAT,"*",2)
 ...N IT S IT=ITRAT I ITRAT\ITRA*ITRA=ITRAT S IT=ITRAT\ITRA
 ...S ITRAT=ITRA_"*"_IT_$$PCQN^W4PIZZA(ITRAT)
 ..
 ..S RSIZE=RSIZE+25
 ..
 ..S ST="<tr style=""background-color:"
 ..S ST=ST_$S(FLCUR:"yellow",FLDEL:"lightyellow",1:"white")_";color:"_$$COLORADD^W4CSS($$LV(A))_""""
 ..S ST=ST_" id=""LV1"_I_""" name=""LV1"_I_""" "
 ..I PREZAT S ST=ST_" "_$$^W4TOUCH_"=""SetCur('"_$$INDK(I)_"')"" "
 ..S ST=ST_">"
 ..D W(ST)
 ..
 ..D K
 ..D W("    <td>&nbsp;"_$S($$CDC(A)!$$CDH(A):"&nbsp;",1:$$CD(A))_"</td>")
 ..
 ..D W("   <td") ; --- NAME
 ..I $$CDC(A) D W(" class=""hdgr"" style=""font-size:"_$$^W3FSZ(12)_""" ")
 ..D W(">")
 ..D W("&nbsp;&nbsp;&nbsp;&nbsp;"_$$NAM(A)_"</td>")
 ..
 ..N ST S ST="   <td dir=""LTR"" style=""text-align:center" ; --- MH
 ..N MH S MH=$$MH(A)
 ..I MH S ST=ST_";color:black"
 ..S ST=ST_""""
 ..S ST=ST_">&nbsp;"_$S($$CDC(A)!$$CDH(A):"&nbsp;",1:MH)_"</td>"
 ..D W(ST)
 ..
 ..S ST="<td>&nbsp;</td>" D W(ST)
 ..;
 ..S ST="   <td dir=""LTR"" style=""text-align:center"">&nbsp;"
 ..S ST=ST_$S($$CDC(A)!$$CDH(A):"&nbsp;",1:ITRAT)_"</td>"
 ..S ITMP=ITMP+1
 ..S $P(AT,"~",5)=ITRAT
 ..S @TMPDEL@(ITMP)=AT
 ..D W(ST)
 ..
 ..D CMTD ; -- SHOW COMMENT
 ..
 ..I PREZAT&($$LV(A)=1),'PRFULL D
 ...D W("   <td align=""center"" dir=""LTR"" >")
 ...S ST="     <input type=""text"" id=""QND"_I_""" size=""2"" "
 ...S ST=ST_" value="""_$$QNDEL(I)_""""
 ...S ST=ST_" style=""font-size:"_$$^W3FSZ(12)_";text-align:center"" readonly=""readonly"" >"
 ...D W(ST)
 ...D W("   </td>")
 ...I '$$DEL(I) S @$$^W4TMPORD@("DELT",I)=""
 ..
 ..I 'PREZAT!($$LV(A)=2)!PRFULL D
 ...D W("   <td dir=""LTR"" style=""text-align:center"">&nbsp;</td>")
 ..
 ..D W("  </tr>")
 ;
 W !
 ;
 D W("</table>")
 D W("</div>")
 D W("<br>")
 D PUT^%W1PRM("W4ITDELNEW",0)
 Q
 ;
 ;
ALIGN(STAM) ;
 I $$^%W1DIR="RTL" Q " align=""left"""
 Q " align=""right"""
 ;
LV(A) Q $P(A,"~")
 ;
CDA(A) ;
 I $E($$CD(A))="A" Q 1
 I $$CD(A)[$$H2U^%L1FRM("A") Q 1
 Q 0
 ;
SUG(A) ;
 I $G(A)="" Q "&nbsp;"
 I $G(ORD) N JB S JB=+ORD
 Q $$H2U^%L1FRM($$SUG1^W4P($$CD(A)))
 ;
CDC(A) ;
 I $$CD(A)["-C" Q 1
 Q 0
 ;
CDH(A) ;
 I $E($$CD(A))="H" Q 1
 Q 0
 ;
CD(A) ;
 N NM
 S NM=$P(A,"~",2)
 I NM="" Q "&nbsp;"
 Q NM
 ;
NAM(A) ;
 N NM
 S NM=$$H2U^%L1FRM($$CNWEB^%L1FRM($P(A,"~",3)))
 I NM="" Q "&nbsp;"
 Q NM
 ;
MH(A) ;
 N MH
 S MH=$P(A,"~",4)
 I MH="" Q "&nbsp;"
 Q $J(MH,2,2)
 ;
QN(A) ;-- SK OSTALOS
 N QN
 S QN=$P(A,"~",5)
 I $E(QN,1,2)="1*" Q $P(QN,"*",2)
 I QN["*" Q ITRA_"*"_$P(QN,"*",2)
 I QN="" Q "&nbsp;"
 Q QN
 ;
QNR(A) ;
 N QN S QN=$$QN(A)
 I QN["*" Q $P(QN,"*")*$P(QN,"*",2)
 Q QN
 ;
AHP(A) ;
 N AHP
 S AHP=$P(A,"~",6)
 I AHP="" Q "&nbsp;"
 Q AHP
 ;
QNST(I) ;-- PERVONACH K-VO
 N QNST
 S QNST=$$QNST^W3HZMST(JB,I)
 I QNST["*" Q $P(QNST,"*",$L(QNST,"*"))
 Q QNST
 ;
MHST(I) ;
 Q $$MHST^W3HZMST(JB,I)
 ;
LVST(I) ;
 Q $$LVST^W3HZMST(JB,I)
 ;
 ;
QNDEL(I) ;--- SK UDALILI
 N QN S QN=$$QNST^W3HZMST(JB,I)
 N QND,QNDM,I0,I1
 ;
 F I0=I:-1:1 Q:$$LVST(I0)=0
 ;
 S QNDM=+$G(@$$^W4TMPORD@("DEL",I0))
 I $$LVST(I)=0 Q QNDM
 I 'QNDM Q 0
 ;
 N ITRASTI S ITRASTI=+$$ITRAST(I)
 I +QNDM=+$$ITRAST(I0),$$LVST(I)>0 Q ITRASTI
 ;
 I QN["*",$$LVST(I)=1,$$^W4MULTY D  Q QND
 .S QND=QNDM*$P(QN,"*",2) 
 ;
 I $$LVST(I)=1 D  Q QND
 .S QND=+$G(@$$^W4TMPORD@("DELT",I))
 .I QND>0,QN<0 S QND=-QND
 ;
 N QND
 ;
 I $$LVST(I)=2 D  Q QND
 .N QN2,A S QN2=$$QNSTA^W3HZMST(JB,I)
 .N I1 S I1=$$PREVSH1^W3HZMST(JB,I) I 'I1 Q 0
 .N QN1 S QN1=0
 .I $$LVST(I1)=1 S QN1=+$G(@$$^W4TMPORD@("DELT",I1))
 .S QND=QN1*QN2
 ;
 S QND=+$G(@$$^W4TMPORD@("DEL",I))
 Q QND
 ;
 ;
QNDELT(I,LV,QNDM) ;--- SK UDALILI
 I 'QNDM Q 0
 N QN S QN=$$QNST^W3HZMST(JB,I)
 N QNR S QNR=$$QNR^W3HZMST(JB,I)
 S QND=QNDM
 ;
 S I0=$$PREVSH0^W3HZMST(JB,I)
 I 'I0 Q 0
 N CD0 S CD0=$$CDST^W3HZMST(I0)
 N ITRAST0 S ITRAST0=$$^W4QNR($$ITRAST(I0))
 N ITRASTI S ITRASTI=$$^W4QNR($$ITRAST(I)) ;I ITRASTI'>0 Q 0
 ;
 I +QNDM=+ITRAST0,$$LVST(I)>0 Q ITRASTI
 ;
 I LV=1,'$G(@$$^W4TMPORD@("DELT",I)),$$^W4EZAT(CD0) Q 0
 ;
 I LV=1,QN["*" D  Q QND
 .N QN2 S QN2=$P(QN,"*",2)
 .I ITRAST0,ITRASTI\ITRAST0*ITRAST0=+ITRASTI D
 ..S QN2=ITRASTI\ITRAST0
 .S QND=QNDM*QN2
 ;
 I LV=1 D  Q QND
 .S QND=+$G(@$$^W4TMPORD@("DELT",I))
 ;
 N QND
 ;
 I LV=2 D  Q QND
 .N QN2,A S QN2=$$QNSTA^W3HZMST(JB,I) I QN2<0 S QND=0 Q 
 .N I1 S I1=$$PREVSH1^W3HZMST(JB,I) I 'I1 S QND=0 Q
 .N QN1,QN1T S QN1=0,QN1T=1
 .N LV1 S LV1=$$LVST(I1) I LV1'=1 S QND=0 Q
 .I '$G(@$$^W4TMPORD@("DELT",I1)) S QND=0 Q
 .I LV1=1 D
 ..N ITRA1 S ITRA1=$$ITRAST(I1)
 ..N ITRA2 S ITRA2=$$ITRAST(I)
 ..I ITRA1,ITRA2\ITRA1*ITRA1=+ITRA2 S QN2=ITRA2\ITRA1
 ..S QN1T=+$G(@$$^W4TMPORD@("DELT",I1))
 .S QND=QN1T*QN2
 .Q
 ;
 Q QND
 ;
 ;
SUM(A) Q $J($$QNR(A)*$$MH(A)*(100-$$AHP(A))*.01,2,2)
 ;
NMTD(SH) ;
 Q "QN"_SH
 ;
NMTDI(SH) ;
 Q "QNID"_SH
 ;
CMTD ;
 D W("   <td id=""cmtd"_I_""" class=""hdgr"" style=""font-size:11pt;text-align:center"" >&nbsp;")
 W $$H2U^%L1FRM($$CMST^W3HZMST(JB,I))
 D W("   </td>")
 Q
 ;
HD ;
 Q
 ;
IND0(I) ;
 N A S A=""
 N I1 F I1=I-1:-1:1 Q:'$D(@$$^W4TMPORD@(I1))  S A=$G(^(I1)) I '$$LV(A) Q
 I $$LV(A)=0 Q I1
 Q ""
 ;
IND1(I) ;
 N A S A=""
 N I1 S I1=I F  S I1=$O(@$$^W4TMPORD@(I1),-1) Q:I1=""  I I1 S A=$G(^(I1)) I $$LV(A)<2&'$$CDC(A) Q
 I $$LV(A)=1&'$$CDC(A) Q I1
 Q ""
 ;
K ;
 D W("  <td style=""text-align:center;background-color:yellow"">"_K_"</td>")
 S K=K+1
 Q
 ;
CUR(STAM) D TMPS Q $G(@TMPS@($$UR,"CUR"))
 ;
W(TXT)
 W TXT,!
 Q
 ;
REM(STAM) S REM=$$GET^%W1PRM("REM")
 I REM["UNDEF" S REM="UNKNOWN"
 Q REM
 ;
 ;
KB(ORD) ; ---- TOP & BOTTOM BUTTONS ----------------
 W "<div align=""left"" style=""position:absolute;top:0px;height:"_$$^W4KF(80)_"px;width:99%"">"
 D HEAD^W4PAYHD(ORD)
 W "</div>",!
 ;
 N SZ S SZ=$S($$^W4TABLET=1:510,1:630) ;;
 N TOP S TOP=$$^W4KF(SZ)
 W "<div align=""left"" style=""position:absolute;top:"_TOP_"px;width:99%"">"
 D BOTTOM(ORD)
 W "<br />",!
 D W("<table width=""100%"" cellspacing=""0"" class=""vw"" border=""0"" dir="""_$$^%W1DIR_""" >")
 N OKTSF S OKTSF=0
 D W("<tr>")
  D W("<td width=""11%"">")
   D W("<input type=""button"" class=""btn"" value="""_$$^%W1DICT("LNDN")_""" "_$$^W4TOUCH_"=""LineDown()"" />")
  D W("</td>")
  ;
  D W("<td width=""11%"">")
   D W("<input type=""button"" class=""btn"" value="""_$$^%W1DICT("LNUP")_""" "_$$^W4TOUCH_"=""LineUp()"" />")
  D W("</td>")
  ;
  D W("<td width=""11%"" align=""center"">")
   D W("<input type=""button"" class=""btn"" style=""width:70%"" value=""+"" "_$$^W4TOUCH_"=""DelPlus('"_ORD_"')"" />")
  D W("</td>")
  ;
  D W("<td width=""11%"" align=""center"">")
   D W("<input type=""button"" class=""btn"" style=""width:70%"" value=""-"" "_$$^W4TOUCH_"=""DelMin('"_ORD_"')"" />")
  D W("</td>")
  ;
  D W("<td width=""11%"" align=""center"">")
   D W("<input type=""button"" class=""btn"" value="""_$$^%W1DICT("QNALL")_""" "_$$^W4TOUCH_"=""DelAll('"_ORD_"')"" />")
  D W("</td>")
  ;
  D W("<td width=""12%"" align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">")
   D W("<input type=""button"" class=""btn"" value="""_$$^%W1DICT("PGDN")_""" "_$$^W4TOUCH_"=""PageDown()"" />")
  D W("</td>")
  ;
  D W("<td width=""11%"" align=""center"">")
   D W("<input type=""button"" class=""btn"" value="""_$$^%W1DICT("PGUP")_""" "_$$^W4TOUCH_"=""PageUp()"") />")
  D W("</td>")
  ;
  D W("<td width=""11%"" align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">")
   D W("<input type=""button"" class=""btn"" style=""color:green;width:80%"" value="""_$$^%W1DICT("SUBMIT")_""" "_$$^W4TOUCH_"=""Submit('"_ORD_"')"") />")
  D W("</td>")
  ;
  D W("<td width=""16%"" align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">")
   D W("<input type=""button"" class=""btn"" style=""color:red;width:95%"" value="""_$$^%W1DICT("CANCELACTION")_""" "_$$^W4TOUCH_"=""Back()"") />")
  D W("</td>")
  ;
 D W("</tr>")
 D W("</table>")
 W "</div>"
 Q
 ;
 ;
BOTTOM(ORD) ;----------- BOTTOM INFORMATION ---
 W "<table border=""0"" dir="""_$$^%W1DIR_""" width=""100%"" cellpadding="""_$$^W4KF(7)_"px"" class=""hdord"">",!
  W "<tr>"
   W "<td width=""10%"" align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">"
    N AHUZ S AHUZ=+$$HNHAH^W4HZMST(ORD)
    I $J($$TOTHN^W4HZORD(ORD)*AHUZ*.01,0,0)'=$J($$HNH^W4HZMST(ORD),0,0) S AHUZ=""
    W $$^%W1DICT("DISC",+AHUZ_"%")
   W "</td>",!
   ;
   W "<td width=""11%"" align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">"
    W $$^%W1DICT("TOPAY")_"</td><td width=""11%"" align=""center"">"
    W $$SHOWRKV($$TSHL^W4HZMST(ORD),"tsh",".")
   W "</td>",!
   ;
   W "<td width=""11%"" align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""" >"
    W $$^%W1DICT("PAID")_"</td>"
    W "<td width=""11%"" align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""">"
    W $$SHOWRKV($$SHUL^W4HZMST(ORD)+$$SHULA^W4HZMST(ORD),"shul",".")
   W "</td>",!
   ;
   W "<td width=""14%"" align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">"
    W $$^%W1DICT("ITRA2PAY")_"</td><td width=""11%"" align=""center"">"
    W $$SHOWRKV($$ITRA^W4HZMST(ORD),"i2p",".")
   W "</td>",!
   ;
   W "<td width=""14%"" align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""">"
    W $$^%W1DICT($S($$TS:"TOTINBILL",$$MOVEFROM:"TOTMOVE",1:"TOTDEL"))_"</td>"
    W "<td width=""11%"" align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >"
    W $$SHOWRKV($$TOTDEL(ORD),"totdel",".","color:red")
   W "</td>",!
   ;
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
SUBMIT(HZM) ;
 N RES
 D PUT^%W3DEB("W4ITDEL-SUBMIT","HZM=HZM")
 ;;S ^AA("W4ITDEL-SUBMIT")=HZM
 D PUT^%W1PRM("DELROW",1)
 ;
 N MV S MV=$P(HZM,";",2)
 N TS S TS=$P(HZM,";",3)
 N TBDEL S TBDEL=$P(HZM,";",4)
 I TS S MV=1
 ;
 S HZM=$P(HZM,";")
 ;
 N MLZ S MLZ=$$MKBL^W4HZMST(HZM)
 S MNL=$$^W4WHODEL
 ;
 I 'MV,'TBDEL,$$CLOSE^W4HZMST(HZM) D  Q RES  ; --- BITUL HELKI LE HAZMANA SGURA
 .N TMPD S TMPD=$$^W4MAIN("TMPD") K @TMPD
 .I '$D(@$$^W4TMPORD@("DEL")),'$D(@$$^W4TMPORD@("DELT")) S RES="NOITEMS4DEL" G EHLK
 .M @TMPD=@$$^W4TMPORD@("DEL")
 .M @TMPD=@$$^W4TMPORD@("DELT")
 .N OK S OK=0
 .N N S N="" F  S N=$O(@TMPD@(N)) Q:N=""  I N,$G(^(N)) S OK=1 Q  
 .I 'OK S RES="NOITEMS4DEL" G EHLK
 .S RES=$$^W4BITHLK(HZM)
 .S ^AA("W4ITDEL-SUBMIT","RES")=RES
EHLK .K @TMPD K @$$^W4TMPORD
 .D KILL^%W1PRM("DELROW")
 .I RES<1 Q
 .S RES="BITHLK:"_RES
 ;
 I TBDEL D
 .S MNL=MLZ
 .S MV=$$NMB^W4HZMST(HZM)
 .N (JB,%ARG,HZM,MLZ,MV)
 .S PRM=MV_";"_HZM_";"_MLZ_";0"
 .D PUT^%W1PRM("MOVEFROM",PRM)
 ;
 N I,LAST,N
 S LAST=$O(@$$^W4TMPORD@(999999),-1)
 ;
 I $$MOVEFROM,'TBDEL D
 .K @$$^W4MAIN("TMPMV")
 .S @$$^W4MAIN("TMPMV")=LAST+1
 ;
 N TMPORD D TMPORD
 N CD,ER S ER=""
 ;
 S N="" F  S N=$O(@$$^W4TMPORD@("DEL",N)) Q:N=""   S QNDEL=$G(^(N)) I QNDEL D  Q:$$GET^%W1PRM("DELROW")<1
 .S CD=$$CDST^W3HZMST(JB,N)
 .
 .I $$^W4EZAT(CD),$$LVST(N)=0,QNDEL<$$ITRAST(N) D
 ..N N1,OK S OK=0
 ..F N1=N+1:1 Q:'$D(@$$^W4TMPORD@(N1))  Q:'$$LVST(N1)  D
 ...I $G(@$$^W4TMPORD@("DELT",N1)) S OK=1
 ..I 'OK S ER=ER_N_","
 ;
 D PUT^%W3DEB("W4ITDEL-SUBMIT","ER=ER")
 I ER D PUT^%W1PRM("DELROW",-4.5) Q +$$GET^%W1PRM("DELROW")
 ;
 ;
 S N="" F  S N=$O(@TMPORD@("DELT",N)) Q:N=""  S QNDELT=$G(^(N)) I QNDELT,N D
 .I '$$LVST(N) Q
 .S $P(@TMPORD@(N),"~",11)=-QNDELT
 ;
 K @TMPORD@("DELT")
 ;
 K @$$TMPD(JB)
 M @$$TMPD(JB)=^TMPORD(JB)
 ;
 D DEL2MV(HZM)
 ;
 K @TMPORD@("DEL")
 ;
 I 'TS K @$$TMPD1(JB) M @$$TMPD1(JB)=^TMPORD(JB)
 ;
 I $$MOVEFROM!TS,$D(@$$^W4MAIN("TMPMV"))<10 D PUT^%W1PRM("DELROW",-4.1)
 ;
 I $D(@$$^W4TMPORD)<10 D PUT^%W1PRM("DELROW",-4.2)
 ;
 I 'TS,$$GETP^%W1PRM("DELROW")<1 D KILLDEL Q +$$GETP^%W1PRM("DELROW")
 ;
 I '$$TOTORD^W3HZMST(JB),'$$TOTQN^W3HZMST(JB) D
 .D PUT^W3HZMST(JB,"HNH",0)
 .D PUT^W3HZMST(JB,"HNH2",0)
 .D PUT^W3HZMST(JB,"DMSH",0)
 .D PUT^W3HZMST(JB,"SOAD",0)
 .I $$RESTORAN^W4PRM D ^W4RSTRN(1,0,$$NMB^W3HZMST(JB),0)
 ;
 I 'TS,'$$MOVEFROM D  I HZM<1 Q -9+HZM
 .S HZM=$$^W4NEWHZ(JB,HZM)
 ;
 I 'TS,$$MOVEFROM D
 .K @$$^W4MAIN("TMPMVD")
 .M @$$^W4MAIN("TMPMVD")=@$$^W4TMPORD
 ;
 I TS D NEWPART(HZM)
 ;
 I TBDEL D
 .N (JB,%ARG,HZM,MLZ)
 .S TBLDEL=$$TBDEL^W4PRM Q:'TBLDEL
 .S NEWHZ=+$$^W4HZFR(TBLDEL)
 .D PUT^%W1PRM("MVSD",0)
 .D PUT^%W1PRM("HZM",NEWHZ)
 .D PUT^%W1PRM("NMB",TBLDEL)
 .;
 .S RES=$$MVFROM^W4ORDVFN(3)
 .D KILL^%W1PRM("MVFROM")
 .D KILL^%W1PRM("MVSD")
 .D KILL^%W1PRM("HZM")
 .D KILL^%W1PRM("NMB")
 .D PUT^%W1PRM("DELROW",RES)
 ;
 Q +$$GETP^%W1PRM("DELROW")
 ;
 ;
QNTS(IND,NTS,FULL) ;
 I $G(FULL) S TS=$$ITRAST(IND) Q TS
 ;
 N INDO S INDO=IND
 N GL S GL=$$^W4TMPORD
 N A S A=$G(@GL@(IND))
 N QN S QN=1
 N TS S TS=$G(@$$^W4TMPORD@("TS",IND,NTS))
 ;
 N LV S LV=$$LV(A)
 ;
 I 'TS,LV=1 D  ; -- TOSAFOT RAGILOT
 .N QN1
 .N MRG S MRG=$$MRG^W3HZMST(JB,IND)
 .S QN1=$$QNST^W3HZMST(JB,IND,GL)
 .S QN=$S(QN1["*":$P(QN1,"*",2),1:QN1)
 .N I S I=IND F  S I=$O(@GL@(I),-1) Q:I=""  I I Q:'$$LVST(I)
 .Q:'I
 .N A0 S A0=$G(@GL@(I)),QN0=$P(A0,"~",5)
 .N CD0 S CD0=$$CDST^W3HZMST(JB,I,GL) I '$$^W4EZI(CD0),'MULTY Q
 .I QN1'["*",QN0,QN1\QN0*QN0=+QN1 S QN=QN1\QN0
 .I QN1["*" D
 ..N QN1R S QN1R=$$^W4QNR(QN1)
 ..I QN0 S QN=(QN1R-MRG)\QN0
 .S IND=I
 ;
 N QNR S QNR=$G(@$$^W4TMPORD@("TS",IND,NTS))*QN
 Q QNR
 ;
 ;
NEWPART(HZM,FULL)
 N MULTY S MULTY=$$^W4MULTY
 N NTS S NTS=$$NTS
 N TMPMV S TMPMV=$$^W4MAIN("TMPMV") K @TMPMV
 N K,K2,A,A1,QN,KP
 ;
 S K=0,K2=0,A1="",KP=1
 ;
 N PREZA S PREZA=0
 N A0 S A0=""
 ;
 N I S I="" F  S I=$O(@$$^W4TMPORD@(I)) Q:I=""  I I D
 .S A=$G(@$$^W4TMPORD@(I))
 .I $P(A,"~")=0 S K2=0,A1="",K=K+1 D  S A0=A
 ..I $P(A0,"~",6) S K=K+1
 .I $P(A,"~")=1,'$P(A,"~",2) S K2=0
 .D SETK2
 .;
 .S QN=$$QNTS(I,NTS,$G(FULL)) ;$G(@$$^W4TMPORD@("TS",I,NTS))
 .;
 .Q:QN'>0
 .N QN1,ST,N11
 .
 .I $P(A,"~")=0 D  Q
 ..S N11=I
 ..N PAR S PAR=$P(A,"~",2) S PREZA=$$^W4EZAT(PAR)
 ..;
 ..D SETTS(HZM,NTS,K,I,QN)
 ..
 ..I $$ITRAST(I)'>0 D  Q  ; -- IF FULL QN SIGNED
 ...N ITRA0 S ITRA0=""
 ...N N1 S N1=I
 ...F  S N1=$O(@$$^W4TMPORD@(N1)) Q:N1=""  S A=$G(^(N1)) Q:'$$LVST(N1)  S N11=N1 I $P(A,"~")=1,$P(A,"~",2) D
 ....D SETK2
 ....S QN1=$$ITRAST(N1) Q:QN1'>0
 ....S QN1=$$^W4QNR(QN1)
 ....S N11=$$SETTS1(HZM,NTS,A,N1,QN1)
 ..S I=N11
 .
 .I $P(A,"~")=1,$P(A,"~",2) D
 ..S I=$$SETTS1(HZM,NTS,A,I,QN)
 ;
 K @$$^W4ORD@(HZM,"PART",NTS)
 M @$$^W4ORD@(HZM,"PART",NTS)=@TMPMV
 S @$$^W4ORD@(HZM,"PART",NTS)=$G(@$$^W4TMPORD)
 ;
 N J F J=8,9,12,17 S $P(@$$^W4ORD@(HZM,"PART",NTS),"~",J)=""
 S $P(@$$^W4ORD@(HZM,"PART",NTS),"~",11)=$$TOTORD^W3HZMST(JB,"",TMPMV)
 K @TMPMV
 K @$$^W4MAIN("TMPMVD")
 I '$$PCBILLPART(HZM,NTS) D PUT^%W1PRM("DELROW",-4.9)
 Q
 ;
 ;
SETK2 ;
 I $P(A,"~") D
 .I $P(A,"~")=1,$P(A,"~",1,2)'=$P(A1,"~",1,2),$P(A,"~",2) S K2=1,A1=A Q
 .I $P(A,"~")=2 S K2=K2+1
 Q
 ;
SETI ;
 S STS=$P(ST,"\",13)
 I '$G(I) S $P(STS,";",NTS)=""
 E  S $P(STS,";",NTS)=QN_":"_I
 Q
 ;
 ;
SETTS(HZM,NTS,K,I,QN) ;
 ;W "SETTS: NTS="_NTS_" K="_K_" I="_I,! ; ***
 D SETTSORD(HZM,NTS,K,I,QN)
 ;
 N ST
 ;
 I $G(QN) D
 .S KP=KP+1 I $D(@TMPMV@(KP)) K ITRA0 Q
 .S ST=$G(@$$^W4TMPORD@(I))
 .S $P(ST,"~",5)=QN
 .S @TMPMV@(KP)=ST
 .S @$$^W4TMPORD@("TS",I,NTS)=QN
 Q
 ;
 ;
SETTSORD(HZM,NTS,K,I,QN) ;
 I '$D(@$$^W4ORD@(HZM,+K)) Q
 S I=$G(I),QN=$G(QN)
 ;
 I I,QN D
 .S @$$^W4ORD@(HZM,"TS",K,NTS)=QN
 .S @$$^W4ORD@(HZM,"TS",K,"O2T")=I
 ;
 I K'["-" D 
 .N ST,STS S ST=$G(@$$^W4ORD@(HZM,K)) Q:ST=""
 .D SETI
 .S $P(@$$^W4ORD@(HZM,K),"\",13)=STS
 ;
 I $L(K,"-")=2,$P(K,"-",2) D
 .N ST S ST=$G(@$$^W4ORD@(HZM,+K,+$P(K,"-",2))) Q:ST=""
 .N STS D SETI
 .S $P(@$$^W4ORD@(HZM,+K,$P(K,"-",2)),"\",13)=STS
 ;
 I $L(K,"-")=3,$P(K,"-",3) D
 .N ST S ST=$G(@$$^W4ORD@(HZM,+K,+$P(K,"-",2),+$P(K,"-",3))) Q:ST=""
 .N STS D SETI
 .S $P(@$$^W4ORD@(HZM,+K,$P(K,"-",2),+$P(K,"-",3)),"\",13)=STS
 Q
 ;
 ;
SETTS1(HZM,NTS,A,I,QN1) ;
 I '$G(QN1) Q I
 ;W "SETTS1: NTS="_NTS_" A="_A_" I="_I,!
 S K=+K_"-"_$P(A,"~",2)
 I $G(PREZA) S K=K_"-"_K2
 D SETTS(HZM,NTS,K,I,QN1)
 N QN
 S A1=A
 N N2,N21,QN20 S N21=I
 S N2=I
 F  S N2=$O(@$$^W4TMPORD@(N2)) Q:N2=""  I N2 S A=$G(^(N2)) Q:$$LVST(N2)<2&'$$CDC(A)  D
 .Q:$$LVST(N2)<2
 .S N21=N2
 .S QN2=$$QNST^W3HZMST(JB,N2),QN20=QN2
 .I QN2["*" S QN2=$P(QN2,"*",$L(QN2,"*"))
 .D SETK2 S K=$P(K,"-",1,2) I $G(PREZA) S K=K_"-"_K2
 .D
 ..S QN=QN2
 ..I QN20["*" S QN=QN1*QN Q
 ..I QN2\QN1*QN1=+QN2 S QN=QN1*(QN2\QN1)
 .I 'QN Q 
 .D SETTS(HZM,NTS,K,N2,QN)
 ;
 Q N21
 ;
 ;
PCBILLPART(HZM,NTS) ;
 N HZ S HZ=$$^W4PARTGT(HZM,NTS)
 ;
 N RES
 S RES=$$PCHSB^W4MENUBT(-JB)
 K @$$^W4ORD@(-JB)
 D KORD^W4TMPORD(JB)
 Q RES
 ;
KILLDEL ;
 D KILLUR^W4MENU("ITD")
 ;;I '$$MOVEFROM D KORD^W4TMPORD(JB)
 Q
 ;
LNDN(STAM) ;
 D TMPS
 N K S K=+$$CUR+1
LNDN1 I '$D(@$$^W4TMPORD@($$IND(K))) Q -1
 I '$$DELK(K) S K=K+1 G LNDN1
 ;
 N II
 I $$LVST($$IND(K))=0,$$LVST($$IND(K)+1) D  I $$INDK(II)>$$LAST D SETBEG(K) G LNDN2
 .F II=$$IND(K)+1:1 Q:'$D(@$$^W4TMPORD@(II))  Q:'$$LVST(II)
 .I '$D(@$$^W4TMPORD@(II)) S II=II-1
 ;
 I K>$$LAST D SETBEG(K-$$RL+1)
LNDN2 ;
 D SETCUR(K)
 Q 1
 ;
 ;
LNUP(STAM) ;
 D TMPS
 N K S K=$$CUR-1
LNUP1 I K<1 Q -1
 I '$$DELK(K) S K=K-1 G LNUP1
 I K'>$$PREVLAST D SETBEG(K) G LNUP2
LNUP2 ;
 D SETCUR(K)
 Q 1
 ;
 ;
PGDN(STAM) ;
 D TMPS
 N K S K=$$BEG+$$RL ;;$$LAST+1
 I '$D(@$$^W4TMPORD@($$IND(K))) Q -2
 I '$$DELK(K) F  S K=K-1 Q:$$DELK(K)=1
 D SETBEG(K)
 I $$DELK(K)=1 D SETCUR(K)
 Q 1
 ;
PGUP(STAM) ;
 D TMPS
 N II,K
 S K=$$BEG-$$RL
 I K<1 S K=1
 D SETBEG(K)
 ;;S K=K+$$RL-2
 I '$$DELK(K) F  S K=K+1 Q:$$DELK(K)=1
 I $$DELK(K)=1 D SETCUR(K)
 Q 1
 ;
 ;
PLUS(ORD) ;
 N CUR S CUR=$$CUR
 I '$$DELK(CUR) Q -1
 N CURI S CURI=$$IND(CUR) I 'CURI Q -2
 ;
 N A S A=$G(@$$^W4TMPORD@(CURI))
 N LVI S LVI=$$LVST^W3HZMST(JB,CURI)
 N SH0 S SH0=$$SH0^W3HZMST(JB,CURI) I 'SH0 Q -2.1
 I LVI=1,'$G(@$$^W4TMPORD@("DEL",SH0)) Q -2.5
 N QNOLD S QNOLD=$$QNDEL(CURI)
 N ITRAST S ITRAST=$$ITRAST(CURI)
 I QNOLD'<ITRAST Q -3
 ;
 ;;N CHKQN S CHKQN=$$CHKQN(CURI)
 ;;S ^AA("W4ITDEL-PLUS","CHKQN")=CHKQN
 ;;I $$LV(A),'CHKQN Q -3
 ;;I $$LV(A),CHKQN<0 Q CHKQN
 ;
 N ITRAHZ,TOTDEL
 S ITRAHZ=$$ITRA^W4HZMST(ORD)
 ;;W "ITRAHZ="_ITRAHZ,!
 N QNDEL S QNDEL=QNOLD+1 I QNDEL>ITRAST S QNDEL=ITRAST
 ;
 D SETDEL(CURI,QNDEL)
 S TOTDEL=$$TOTDEL(ORD)
 D PUT^%W3DEB("W4ITDEL-PLUS","ITRAHZ=ITRAHZ & TOTDEL = TOTDEL")
 ;
 ;;S ^AA("W4ITDEL","TOTDEL")=TOTDEL
 ;;S ^AA("W4ITDEL","ITRAHZ")=ITRAHZ
 I TOTDEL-.1>ITRAHZ,'$$^W4CLOSE(ORD) D  Q -5
 .D SETDEL(CURI,QNOLD,1)
 Q CURI
 ;
 ;
MIN(STAM) ;
 N CUR S CUR=$$CUR
 I '$$DELK(CUR) Q -1
 N CURI S CURI=$$IND(CUR) I 'CURI Q -2
 I $$QNDEL(CURI)<1 Q -4
 D SETDEL(CURI,$$QNDEL(CURI)-1)
 Q CURI
 ;
ALL(ORD) ;
 N CUR S CUR=$$CUR
 I '$$DELK(CUR) Q -1
 N CURI S CURI=$$IND(CUR) I 'CURI Q -2
 N QNOLD S QNOLD=$$QNDEL(CURI)
 N IST S IST=$$ITRAST(CURI)
 D SETDEL(CURI,IST)
 N ITRAHZ,TOTDEL
 S ITRAHZ=$$ITRA^W4HZMST(ORD)
 S TOTDEL=$$TOTDEL(ORD)
 D PUT^%W3DEB("W4ITDEL-ALL","ITRAHZ=ITRAHZ & TOTDEL = TOTDEL")
 I TOTDEL-.1>ITRAHZ D  Q -5
 .D SETDEL(CURI,QNOLD,1)
 Q CURI
 ;
UR(STAM) Q "ITD"
 ;
SETLAST(K) ;
 D TMPS
 S @TMPS@($$UR,"LAST")=K
 Q
 ;
SETBEG(K) ;
 D TMPS
 S @TMPS@($$UR,"BEG")=K
 Q
 ;
SETCUR(K) ;
 D TMPS
 I '$$DELK(K) D
 .F  S K=K-1 Q:K<2  Q:$$DELK(K)
 I K<$$BEG D SETBEG(K)
 S @TMPS@($$UR,"CUR")=K
 Q
 ;
LAST(STAM)
 D TMPS
 Q $G(@TMPS@($$UR,"LAST"))
 ;
BEG(STAM)
 D TMPS
 Q $G(@TMPS@($$UR,"BEG"))
 ;
PREVLAST(STAM) ;
 D TMPS
 Q $$BEG-1
 ;
ENDPAGE(STAM)
 I '$D(@$$^W4TMPORD@($$IND($$LAST+$$RL))) Q 1
 Q 0
 ;
FIRSTPAGE(STAM) ;-- IF THE FIRST PAGE
 I '$D(@$$^W4TMPORD@($$IND($$LAST-$$RL))) Q 1
 Q 0
 ;
RL(STAM) ;---- RAZMER LISTA ( SK STROK)
 D TMPS
 Q $G(@TMPS@($$UR,"RL"))
 ;
IND(K) ; K --> I
 D TMPS
 Q +$G(@TMPS@($$UR,+K))
 ;
INDK(I) ; I --> K
 D TMPS
 N KK F KK=1:1 Q:'$D(@TMPS@($$UR,KK))  I ^(KK)=I Q
 I '$D(@TMPS@($$UR,KK)) Q 0
 Q KK
 ;
DEL(I) ;
 I $D(@$$^W4TMPORD@("DEL",I)) Q 1
 I $D(@$$^W4TMPORD@("DELT",I)) Q 2
 Q 0
 ;
DELK(K) ;
 Q $$DEL($$IND(K))
 ;
QNDELK(K) ;
 Q $$QNDEL($$IND(K))
 ;
 ;
SETDEL(I,VL,CNC) ;
 N K
 I $$LVST(I)>0 D  Q
 .N LV S LV=$$LVST(I)
 .N QN S QN=$$QNST(I) Q:$$^W4QNR(QN)'>0
 .S @$$^W4TMPORD@("DELT",I)=VL
 ;
 ;-- LV=0
 N CD0 S CD0=$$CDST^W3HZMST(JB,I)
 N IT0 S IT0=$$ITRAST(I)
 S @$$^W4TMPORD@("DEL",I)=VL
 N PRADD S PRADD=0 I $$^W4EZI(CD0)=1 S PRADD=1
 I $$^W4MULTY!(+VL=+IT0)!$G(CNC)!PRADD,VL>0 D SETDEL1(I,VL,IT0) Q
 ;
 Q
 ;
 ;
SETDEL1(I,VL,IT0) ;
 I '$G(IT0) Q
 N I1,VL1 S I1=I F  S I1=$O(@$$^W4TMPORD@(I1)) Q:I1=""  I I1 Q:'$$LVST(I1)  D
 .N A S A=$G(^(I1))
 .N IT1 S IT1=$$ITRAST(I1)
 .N QNT S QNT=$P(A,"~",5),VL1=VL
 .I VL=0 S @$$^W4TMPORD@("DELT",I1)=0 Q
 .
 .I +VL=+IT0 D  Q
 ..S VL1=$$^W4QNR(IT1)
 ..S @$$^W4TMPORD@("DELT",I1)=VL1
 .
 .N QN2 S QN2=IT1\IT0
 .I $P(A,"~")'=1 Q
 .I $$^W4QNR(QNT)'>0 Q
 .S VL1=$$^W4QNR(+VL_"*"_QN2)
 .I VL1'>0 Q
 .S @$$^W4TMPORD@("DELT",I1)=VL1
 Q
 ;
SETDELK(K,VL) ;
 D SETDEL($$IND(K),VL)
 Q
 ;
NEW(STAM) ;
 I $$GET^%W1PRM("W4ITDELNEW") Q 1
 Q 0
 ;
TMPS ;
 D TMPS^W4MENU
 Q
 ;
ITRAST(I)
 Q $$ITRAST^W3HZMST(JB,I,"",1)
 ;
TOTDEL(ORD) ;  -- HOW MUCH DELETED (NIS)
 N SUM,QNDEL,MH,TSF,A,DISCP S SUM=0,DISCP=0
 ;
 N N S N="" F  S N=$O(@$$^W4TMPORD@("DEL",N)) Q:N=""  D
 .S QNDEL=$G(@$$^W4TMPORD@("DEL",N))
 .S A=$G(@$$^W4TMPORD@(N))
 .S MH=$$MH(A),TSF=$$TSF(N,QNDEL)
 .I $$LVST(N)=0 S DISCP=$$AHST^W3HZMST(JB,N)
 .S SUM=SUM+((QNDEL*MH+TSF)*(100-DISCP)*.01)
 ;
 I $$HNHAH^W4HZMST(ORD) S SUM=SUM*(100-$$HNHAH^W4HZMST(ORD))*.01
 Q $J(SUM,2,2)
 ;
 ;
TSF(N,QNDM) ; -- SUM TSF NA ED
 N A,N1,TSF,LV S TSF=0
 N PREZAT S PREZAT=$$PREZATI(N,$$QNDEL(N))
 S N1=N
 F  S N1=$O(@$$^W4TMPORD@(N1)) Q:N1=""  I N1 S LV=$$LVST(N1) Q:LV=0  D
 .S A=$G(^(N1))
 .N QND,MHD
 .I $$ITRAST(N1)'>0 Q
 .S QND=$$QNDELT(N1,LV,QNDM) I QND<0 Q
 .S MHD=$$MHST(N1)
 .;;W "N1="_N1_"  A="_A_" QND="_QND_"  MHD="_MHD,! ; ***
 .S TSF=TSF+(QND*MHD) D  Q
 ..;;W "TSF="_TSF,!! ; ***
 .I PREZAT,'$$QNDEL(N1) Q
 .I PREZAT S TSF=TSF+(QND*MHD) Q  ; -- AI NOMULTY
 .S TSF=TSF+(QNDM*$$QNST(N1)*$$MHST(N1))
 Q TSF
 ;
SHOWRKV(RKV,ID,PRM,STYLE) ;
 N OU S PRM=$G(PRM)
 S OU=$G(RKV)
 I $G(RKV)'="" S OU=$S($G(PRM)="H":$$H2U^%L1FRM(RKV),1:RKV)
 I $G(PRM)["." S OU=$J(OU,2,2)
 N ST
 S ST="<input type=""text"" size=""6"" readonly=""readonly"""
 S ST=ST_" style=""font-size:"_$$^W3FSZ(14)_";"_$$FONTFM^W3CSS_";text-align:center;"_$G(STYLE)_""""
 S ST=ST_" id="""_ID_""" "
 S ST=ST_$S(PRM="N"!(PRM["."):"dir=""LTR""",PRM="H":"dir=""LTR""",1:"")
 S ST=ST_" value="""_OU_""" "
 Q ST
 ;
MOVEFROM(STAM) ;
 Q $$^W4MVFROM
 ;
TS(STAM) ;
 Q $G(%ARG("TS"))
 ;
PREZATI(IND,QNDEL) ;
 Q $$PREZATI^W3HZMST(JB,IND,QNDEL)=2
 ;
 ;
CHKQN(IND) ;
 N TMPTF,TMPORD,SQN,A,N,BGSET,SQNDEL,CD,STMAIN,STSET,PAR,QNPAR,NSET
 ;
 S TMPORD=$$^W4TMPORD
 ;
 S QNDELPAR=$$QNDELPAR(IND) I QNDELPAR="" Q 1
 ;
 I 'QNDELPAR Q -4.4
 ;
 S NSET=$$NSET(IND)
 I NSET="" Q 1
 ;
 S MAX=$P($G(@$$^W4GL("P1SETA")@(NSET)),"\",2)
 I 'MAX Q 1
 ;
 K MQN,CD
 S SQNDEL=0
 S N=$$FNDA(IND)
 ;
 F  S N=$O(@TMPORD@(N)) Q:N=""  S A=$G(^(N)) Q:$$LV(A)=0  Q:$$CDA(A)  D
 .I $$LV(A)'=1 Q
 .N QND S QND=$$QNDEL(N)
 .S SQNDEL=SQNDEL+QND
 .;;W " QND="_QND_"  SQNDEL="_SQNDEL,!
 ;
 ;;W " QNDELPAR="_QNDELPAR_"  MAX="_MAX,!
 I (SQNDEL+1)>(QNDELPAR*MAX) Q 0
 Q 1
 ;
 ;
QNDELPAR(IND)
 N A,N
 S A="" D TMPORD
 S N=IND F  S N=$O(@TMPORD@(N),-1) Q:N=""  S A=$G(^(N)) Q:$$LV(A)=0
 I N="" Q N
 Q $$QNDEL(N)
 ;
 ;
NSET(IND) ;
 D TMPORD
 N A,N,STA,STSET,NSET
 S A=""
 S N=IND
 S N=$$FNDA(IND) I N="" Q ""
 S A=$G(@TMPORD@(N))
 ;
 S STSET=A
 S NSET=$E($$CD(STSET),2,6)
 Q NSET
 ;
 ;
FNDA(IND)
 N A,N D TMPORD
 S N=IND
 F  S N=$O(@TMPORD@(N),-1) Q:N=""  S A=$G(^(N)) Q:$$LV(A)=0  Q:$$CDA(A)
 I '$$CDA(A) Q ""
 Q N
 ;
TMPORD ;
 S TMPORD=$$^W4TMPORD
 Q
 ;
NTS(STAM) ;
 Q $O(@$$^W4ORD@(HZM,"PART",999),-1)+1
 ;
DEL2MV(HZM) ;
 N N,QNDEL
 I '$G(MLZ) S MLZ=$$MKBL^W4HZMST(HZM)
 ;
 S N="" F  S N=$O(@$$^W4TMPORD@("DEL",N)) Q:N=""  S QNDEL=$G(^(N)) I QNDEL D  Q:$$GETP^%W1PRM("DELROW")<1
 .I $$LVST(N) Q
 .N W4ITDEL S W4ITDEL="" ; -- VIB UD-E TOSAFOT PO QNDIF
 .I $G(TS) S W4ITDEL=$$NTS(HZM)
 .D DELNOMOD^W4HZORD(N,QNDEL,MLZ,$G(MNL),MV) ; -- MNL NOT DEFINED ??
 Q
 ;
 ;
INIT ; 
 D ^%W1ARG,^W4CSS
 ;
 I $G(%ARG("NEW")) D
 .D INITUR^W4MENU("ITD")
 .S @TMPS@("ITD","RL")=14
 .K @$$^W4TMPORD@("DEL"),@$$^W4TMPORD@("DELT")
 .D PUT^%W1PRM("W4ITDELNEW",1)
 Q 
 ;
 ;
TMPD(JB) ; 
 Q "^|"""_$$^W3MAIN_"""|TMPD("_JB_")"
 ; 
TMPD1(JB) ; 
 Q "^|"""_$$^W3MAIN_"""|TMPD1("_JB_")"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
