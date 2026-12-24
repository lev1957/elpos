W4ITDEL(ORD) ; [ 12.05.16 06:41 ] [ 11.05.16 19:06 ] [ 10.05.16 12:54 ] 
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
 D W("<table width=""100%"" cellspacing=""0"" class=""vw"" border=""1"" dir="""_$$^%W1DIR_""" id=""TblOrdVw"" name=""TblOrdVw"" >")
 N TR S TR="<tr style=""background-color:"_$$FNFG^W4CSS_";color:white"">"
 D W(TR)
 S CC=0
 S CC=CC+1 D W("  <th style=""width:5%"">"_$$^%W1DICT("NPP")_"</th>")
 S CC=CC+1 D W("  <th style=""width:12%"">"_$$^%W1DICT("ITEMCODE")_"</th>")
 S CC=CC+1 D W("  <th style=""width:24%"">"_$$^%W1DICT("ITEMNAME")_"</th>")
 S CC=CC+1 D W("  <th style=""width:12%"">"_$$^%W1DICT("PRICE")_"</th>")
 S CC=CC+1 D W("  <th style=""width:12%"">"_$$^%W1DICT("QUANT")_"</th>")
 S CC=CC+1  D W("  <th>"_$$^%W1DICT("COMMENT2KITCHEN")_"</th>")
 S CC=CC+1 D W("  <th style=""width:15%"">"_$$^%W1DICT($S($$MOVEFROM:"MVQUANT",1:"DELQUANT"))_"</th>")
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
 ;
 S IL=L I L>1 S IL=$$IND(L) ; -- NP TBL --> IND TMPORD
 ;
 S K0=K,FIRSTSIZE=1,ITRA=0,FLCUR=0,FLCUR0=0,FLDEL=0,PRT=""
 ;
 N I F I=IL:1 Q:'$D(@$$^W4TMPORD@(I))  D
 .N A S A=$G(^(I))
 .I $$NEW S @TMPS@($$UR,K)=I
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
 ..S ST=ST_" style=""height:40px"" "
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
 ..
 ..D W("   <td align=""center"" dir=""LTR"">&nbsp;"_ITRA_"</td>")
 ..
 ..D CMTD ; ---- SHOW COMMENT
 ..
 ..D W("   <td align=""center"" dir=""LTR"" >")
 ..D W("     <input type=""text"" id=""QND"_I_""" size=""2"" value="""_$$QNDEL(I)_""" style=""text-align:center"" readonly=""readonly""/>")
 ..D W("   </td>")
 ..
 ..I '$$DEL(I) S @$$^W4TMPORD@("DEL",I)=""
 ..
 ..D W("</tr>")
 .
 .I $$LV(A)>0 D  ; --------------- ADDONS ---------
 ..I $$CDA(A) Q
 ..I $$CDC(A) Q
 ..Q:'PR0
 ..Q:$$QNR(A)'>0
 ..S ITRAT=$$ITRAST(I)
 ..I ITRAT'>0 Q
 ..I ITRAT,'ITRA S ITRAT=""
 ..S ITRAT=ITRAT_$$DOP^W4PIZZA($$QNST^W3HZMST(JB,I))
 ..
 ..I $$LV(A)=1 S QNIT1=$$QNIT1^W3HZMST(JB,I,"",1)
 ..
 ..I $$LV(A)=2 D  I QNIT1'>0 Q
 ...I 'QNIT1 S QNIT1=1
 ...N QN2 S QN2=$$QNST^W3HZMST(JB,I)
 ...D
 ....I QN2["*" S QN2=QNIT1_"*"_+$P(QN2,"*",2)_$$PCQN^W4PIZZA(QN2) Q
 ....I QN2>QNIT1 S QN2=QN2\QNIT1_$$PCQN^W4PIZZA(QN2) Q
 ....S QN2=QNIT1_"*"_+QN2_$$PCQN^W4PIZZA(QN2)
 ...;
 ...S ITRAT=QN2
 ..
 ..N PREZAT S PREZAT=0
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
 ...S ITRAT=ITRA_"*"_(ITRAT\ITRA)_$$PCQN^W4PIZZA(ITRAT)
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
 ..;
 ..S ST="   <td dir=""LTR"" style=""text-align:center"">&nbsp;"
 ..S ST=ST_$S($$CDC(A)!$$CDH(A):"&nbsp;",1:ITRAT)_"</td>"
 ..D W(ST)
 ..
 ..D CMTD ; -- SHOW COMMENT
 ..
 ..I PREZAT&($$LV(A)=1),'PRFULL D
 ...D W("   <td align=""center"" dir=""LTR"" >")
 ...S ST="     <input type=""text"" id=""QND"_I_""" size=""2"" "
 ...S ST=ST_" value="""_$$QNDEL(I)_""""
 ...S ST=ST_" style=""text-align:center"" readonly=""readonly"" >"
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
 I QNST["*" Q $P(QNST,"*",2)
 Q QNST
 ;
MHST(I) ;
 Q $$MHST^W3HZMST(JB,I)
 ;
LVST(I) ;
 Q $$LVST^W3HZMST(JB,I)
 ;
QNDEL(I) ;--- SK UDALILI
 N QN S QN=$$QNST^W3HZMST(JB,I)
 N QNDM,I1
 F I0=I:-1:1 Q:$$LVST(I0)=0
 S QNDM=+$G(@$$^W4TMPORD@("DEL",I0))
 I $$LVST(I)=0 Q QNDM
 I 'QNDM Q 0
 ;
 I +QNDM=+$$ITRAST(I0),$$LVST(I)>0 Q +$$ITRAST(I)
 ;
 I QN["*",$$LVST(I)=1 Q QNDM*$P(QN,"*",2)
 ;
 I $$LVST(I)=1 Q +$G(@$$^W4TMPORD@("DELT",I))
 ;
 N QND
 I $$LVST(I)=2 D  Q QND
 .N QN2 S QN2=$$QNSTA^W3HZMST(JB,I)
 .N I1 F I1=I-1:-1:1 Q:$$LVST(I1)<2
 .N QN1 S QN1=0
 .I $$LVST(I1)=1 S QN1=+$G(@$$^W4TMPORD@("DELT",I1))
 .;;W "I="_I_"  I1="_I1_"  QN1="_QN1_" QN2="_QN2,!
 .S QND=QN1*QN2
 ;
 S QND=+$G(@$$^W4TMPORD@("DEL",I))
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
 D W("   <td id=""cmtd"_I_""" class=""hdgr"" style=""font-size:"_$$^W3FSZ_";text-align:center"" >&nbsp;")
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
 N I1 F I1=I-1:-1:1 Q:'$D(@$$^W4TMPORD@(I1))  S A=$G(^(I1)) I $$LV(A)<2&'$$CDC(A) Q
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
 W "<div align=""left"" style=""position:absolute;top:0px;height:80px;width:99%"">"
 D HEAD^W4PAYHD(ORD)
 W "</div>",!
 ;
 W "<div align=""left"" style=""position:absolute;top:630px;width:99%"">"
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
 W "<table border=""0"" dir="""_$$^%W1DIR_""" width=""100%"" cellpadding=""7px"" class=""hdord"">",!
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
    W $$^%W1DICT($S($G(%ARG("TS")):"TOTINBILL",$$MOVEFROM:"TOTMOVE",1:"TOTDEL"))_"</td>"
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
 ;
 D PUT^%W3DEB("W4ITDEL-SUBMIT","HZM=HZM")
 D KILL^%W1PRM("DELROW") ; -- DELETE ERROR CODE
 ;
 N MV S MV=$P(HZM,";",2)
 N TS S TS=$P(HZM,";",3)
 I TS S MV=1
 ;
 S HZM=$P(HZM,";")
 ;
 N MLZ S MLZ=$$MKBL^W4HZMST(HZM)
 S MNL=$$^W4WHODEL
 ;
 N I,LAST,N
 S LAST=$O(@$$^W4TMPORD@(999999),-1)
 ;
 I $$MOVEFROM D
 .K @$$^W4MAIN("TMPMV")
 .S @$$^W4MAIN("TMPMV")=LAST+1
 ;
 N TMPORD D TMPORD
 N CD,ER S ER=""
 S N="" F  S N=$O(@$$^W4TMPORD@("DEL",N)) Q:N=""   S QNDEL=$G(^(N)) I QNDEL D  Q:$$GET^%W1PRM("DELROW")<1
 .S CD=$$CDST^W3HZMST(JB,N)
 .I $$^W4EZAT(CD),$$LVST(N)=0,QNDEL<$$ITRAST(N) D
 ..N N1,OK S OK=0
 ..F N1=N+1:1 Q:'$D(@$$^W4TMPORD@(N1))  Q:'$$LVST(N1)  D
 ...I $G(@$$^W4TMPORD@("DELT",N1)) S OK=1
 ..I 'OK S ER=ER_N_","
 ;
 D PUT^%W3DEB("W4ITDEL-SUBMIT","ER=ER")
 I ER D PUT^%W1PRM("DELROW",-4.5) Q +$$GET^%W1PRM("DELROW")
 ;
 S N="" F  S N=$O(@TMPORD@("DELT",N)) Q:N=""  S QNDELT=$G(^(N)) I QNDELT,N D
 .I '$$LVST(N) Q
 .S $P(@TMPORD@(N),"~",11)=-QNDELT
 ;
 K @TMPORD@("DELT")
 ;
 M ^TMPD(JB)=^TMPORD(JB)
 ;
 S N="" F  S N=$O(@$$^W4TMPORD@("DEL",N)) Q:N=""   S QNDEL=$G(^(N)) I QNDEL D  Q:$$GET^%W1PRM("DELROW")<1
 .I $$LVST(N) Q
 .N W4ITDEL S W4ITDEL="" ; -- VIB UD-E TOSAFOT PO QNDIF
 .I TS S W4ITDEL=$$NTS(HZM)
 .;
 .D DELNOMOD^W4HZORD(N,QNDEL,MLZ,$G(MNL),MV) ; -- MNL NOT DEFINED ??
 ;
 K @TMPORD@("DEL")
 ;
 I 'TS M ^TMPD1(JB)=^TMPORD(JB)
 ;
 I $$MOVEFROM!TS,$D(@$$^W4MAIN("TMPMV"))<10 D PUT^%W1PRM("DELROW",-4.1)
 ;
 I $D(@$$^W4TMPORD)<10 D PUT^%W1PRM("DELROW",-4.2)
 ;
 I $$GETP^%W1PRM("DELROW")<1 D KILLDEL Q +$$GETP^%W1PRM("DELROW")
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
 Q +$$GETP^%W1PRM("DELROW")
 ;
 ;
NEWPART(HZM)
 N NTS S NTS=$$NTS
 N TMPMV S TMPMV=$$^W4MAIN("TMPMV")
 N K,K2,A,A1,QN,KP S K=0,K2=0,A1="",KP=1
 ;
 N I S I="" F  S I=$O(@$$^W4TMPORD@(I)) Q:I=""  I I D
 .S A=$G(@$$^W4TMPORD@(I))
 .I $P(A,"~")=0 S K2=0,A1="",K=K+1
 .I $P(A,"~")=1,'$P(A,"~",2) S K2=0
 .D SETK2
 .S QN=$G(@$$^W4TMPORD@("TS",I,NTS))
 .Q:'QN
 .N QN1,ST
 .;
 .I $P(A,"~")=0 D SETTS(NTS,K,I,QN) D  Q
 ..I $$ITRAST^W3HZMST(JB,I,"",1)'>0 D  Q
 ...N ITRA0 S ITRA0=""
 ...N N1 S N1=I F  S N1=$O(@$$^W4TMPORD@(N1)) Q:N1=""  S A=$G(^(N1)) Q:'$$LVST(N1)  D
 ....D SETK2
 ....I $P(A,"~")'=1!'$P(A,"~",2) Q
 ....S QN1=$$ITRAST^W3HZMST(JB,N1,"",1) Q:QN1'>0
 ....D SETTS1(NTS,A,N1,QN1)
 ...
 .I $P(A,"~")=1,$P(A,"~",2) D
 ..D SETTS1(NTS,A,I,QN)
 ;
 M @$$^W4ORD@(HZM,"PART",NTS)=@TMPMV
 S @$$^W4ORD@(HZM,"PART",NTS)=$G(@$$^W4TMPORD)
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
 .I $P(A,"~",2) S K2=K2+1
 Q
 ;
SETTS(NTS,K,I,QN) ;
 ;;W "SETTS: NTS="_NTS_" K="_K_" I="_I,!
 M @$$^W4ORD@(HZM,"TS",K,NTS)=QN
 S @$$^W4ORD@(HZM,"TS",K,"O2T")=I
 N ST
 I $D(ITRA0) D
 .S KP=KP+1
 .S ST=$G(@$$^W4TMPORD@(I))
 .S $P(ST,"~",5)=QN
 .S @TMPMV@(KP)=ST
 Q
 ;
SETTS1(NTS,A,I,QN1) ;
 ;;W "SETTS1: NTS="_NTS_" A="_A_" I="_I,!
 S K=+K_"-"_$P(A,"~",2)_"-"_K2
 D SETTS(NTS,K,I,QN1)
 N QN
 S A1=A
 N N2 F N2=I+1:1 Q:'$D(@$$^W4TMPORD@(N2))  Q:$$LVST(N2)<2  D
 .S QN2=$$QNSTA^W3HZMST(JB,I)
 .D SETK2 S K=$P(K,"-",1,2)_"-"_K2
 .S QN=QN1*QN2
 .I 'QN  
 .D SETTS(NTS,K,N2,QN)
 Q 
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
 D KILLUR^W4MENUBT("ITD")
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
 N QNOLD S QNOLD=$$QNDEL(CURI)
 N ITRAST S ITRAST=$$ITRAST(CURI)
 I QNOLD'<ITRAST Q -3
 ;
 N CHKQN S CHKQN=$$CHKQN(CURI)
 I $$LV(A),'CHKQN Q -3
 I $$LV(A),CHKQN<0 Q CHKQN
 ;
 N ITRAHZ,TOTDEL
 S ITRAHZ=$$ITRA^W4HZMST(ORD)
 ;;W "ITRAHZ="_ITRAHZ,!
 N QNDEL S QNDEL=QNOLD+1 I QNDEL>ITRAST S QNDEL=ITRAST
 D SETDEL(CURI,QNDEL)
 S TOTDEL=$$TOTDEL(ORD)
 D PUT^%W3DEB("W4ITDEL-PLUS","ITRAHZ=ITRAHZ & TOTDEL = TOTDEL")
 I TOTDEL-.1>ITRAHZ D  Q -5
 .D SETDEL(CURI,QNOLD)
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
 .D SETDEL(CURI,QNOLD)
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
SETDEL(I,VL) ;
 N K
 I $$LVST(I)>0 D  Q
 .N LV S LV=$$LVST(I)
 .S @$$^W4TMPORD@("DELT",I)=VL
 ;
 S @$$^W4TMPORD@("DEL",I)=VL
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
 D TMPS^W4MENUBT
 Q
 ;
ITRAST(I)
 Q $$ITRAST^W3HZMST(JB,I,"",1)
 ;
TOTDEL(ORD) ;  -- HOW MUCH DELETED (NIS)
 N SUM,QNDEL,MH,TSF,A,DISCP S SUM=0,DISCP=0
 N N S N="" F  S N=$O(@$$^W4TMPORD@("DEL",N)) Q:N=""  D
 .S QNDEL=$G(@$$^W4TMPORD@("DEL",N))
 .S A=$G(@$$^W4TMPORD@(N))
 .S MH=$$MH(A),TSF=$$TSF(N,QNDEL)
 .I $$LVST(N)=0 S DISCP=$$AHST^W3HZMST(JB,N)
 .S SUM=SUM+((QNDEL*MH+TSF)*(100-DISCP)*.01)
 .;;W "N="_N_" QNDEL="_QNDEL_" MH="_MH_" TSF="_TSF_"  SUM="_SUM,!
 I $$HNHAH^W4HZMST(ORD) S SUM=SUM*(100-$$HNHAH^W4HZMST(ORD))*.01
 Q $J(SUM,2,2)
 ;
 ;
TSF(N,QNDM) ; -- SUM TSF NA ED
 N N1,TSF S TSF=0,N1=N
 N PREZAT S PREZAT=$$PREZATI(N,$$QNDEL(N))
 ;
 F  S N1=$O(@$$^W4TMPORD@(N1)) Q:N1=""  Q:$$LVST(N1)=0  D
 .N QND,MHD
 .S QND=$$QNDEL(N1)
 .S MHD=$$MHST(N1)
 .S TSF=TSF+(QND*MHD) Q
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
