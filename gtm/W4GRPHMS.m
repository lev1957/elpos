W4GRPHMS ; [ 14.04.26 02:39 ] [ 16.09.25 12:05 ] [ 13.05.18 06:13 ] 
 N (JB,%ARG,%REM,Z,SZ)
 I $G(%ARG("SHOW"))=0 Q
 ;
 N I
 N GLGR S GLGR=$$GLGR
 K @GLGR
 ;
 S NG=$$NG
 S TYPE=$G(%ARG("TYPE"))
 I TYPE="" S TYPE="bar"
 ;
 S DOP=$G(%ARG("DOP"))
 ;
 S YY1=$G(%ARG("YY1")) I 'YY1 W "A FIRST YEAR NOT DEFINED !" Q 
 I $L(YY1)=4 S YY1=$E(YY1,3,4)
 S MM1=$G(%ARG("MM1")) I 'MM1 W "A FIRST MONTH NOT DEFINED !" Q
 I $L(MM1)<2 S MM1="0"_MM1
 ;
 S YY2=$G(%ARG("YY2")) I 'YY2 W "A SECOND YEAR NOT DEFINED !" Q 
 I $L(YY2)=4 S YY2=$E(YY2,3,4)
 S MM2=$G(%ARG("MM2")) I 'MM2 W "A SECOND MONTH NOT DEFINED !" Q
 I $L(MM2)<2 S MM2="0"_MM2
 ;
 S DATE1=MM1_".20"_YY1
 S DATE2=MM2_".20"_YY2
 ;
 S COLX=$$MDAYS(YY1,MM1)
 S @GLGR@("COLX")=31 ;COLX
 ;
 S DAT11="01"_MM1_YY1
 S DAT12=COLX_MM1_YY1
 S DAT21="01"_MM2_YY2
 S DD2=$$MDAYS(YY2,MM2) ;;I DD2>COLX S DD2=COLX
 I $L(DD2)<2 S DD2="0"_DD2
 S DAT22=DD2_MM2_YY2
 ;
 S I1=0
 F I=1:1:31 D  ; -- WAS COLX
 .N D,DAY,DAY0 S DAY0=$$^%L1DC($TR($J(I,2)," ",0)_MM1_YY1,3)
 .S D=$$^%L1DC(DAY0,8)
 .;
 .S I1=I1+1
 .S @GLGR@("LAB",I1)=I
 .S @GLGR@("MDY",I)=I1
 ;
 D PREP(DAT11,DAT12,1)
 ;
 D PREP(DAT21,DAT22,2)
 ;
 S COLG=2
 ;
 S @GLGR@("COLG")=COLG
 S @GLGR@("TYPE")="bar"
 ;
 S COLX=I1
 S @GLGR@("COLX")=COLX
 ;
 S @$$GLGR@("LB",1)=DATE1
 S @$$GLGR@("BGC",1)="rgba(255,99,132,.4)" S @$$GLGR@("BRDC",1)="rgba(255,99,132,1)"
 S @$$GLGR@("BRDC",1)="rgba(255,99,132,1)" ;
 ;
 S @$$GLGR@("LB",2)=DATE2
 S @$$GLGR@("BGC",2)="rgba(54,162,235,.4)" S @$$GLGR@("BRDC",1)="rgba(255,99,132,1)"
 S @$$GLGR@("BRDC",2)="rgba(54,162,235,1)" ;
 ;
 D SHOW
 Q
 ;
 ;
MDAYS(YY,MM) ;
 N DAT,DT,DD
 I $L(YY)=4 S YY=$E(YY,3,4) 
 S YY=$TR($J(YY,2)," ",0)
 S MM=$TR($J(MM,2)," ",0)
 F DD=31:-1:28 S DT=$$^%L1DC(YY_MM_DD,4) Q:DT
 Q DD 
 ;
GLGR(STAM) ;
 Q $$GLGR^W1GRAPH
 ;
 ;
PREPIN ;
 D ^W4IN
 ;
 S DOP=$G(%ARG("DOP"))
 S SH=0,SHD=0,PRKBL=0
 ;
 S V("F"_DOP)="onefn",V("G"_DOP)="d`gnd",V("H"_DOP)="dtwd",V("T"_DOP)=$$TIPPS
 N AA,JJ S AA="IJKLMNOPQ"
 F JJ=1:1:$L(AA) D
 .N LET S LET=$E(AA,JJ) Q:LET=""
 .S V(LET_DOP)=$$U^W4VT(LET)
 S V("V"_DOP)="`""k k""dq"
 S V("O"_DOP)=$$^W4VT(7),V("Q"_DOP)=$$^W4VT(9)
 S V("Z"_DOP)="yelz",V("A"_DOP)="oeict",V("MAM"_DOP)="n""rn"
 ;
 S GLOB=$$^W4GL("Z1")_"(DAT)"
 Q
 ;
 ;
PREP(DAT1,DAT2,NG) ;
 N (JB,%ARG,DAT1,DAT2,NG,SZ)
 ;
 D PREPIN
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 ; --------------------- ^Z1 --> Z() ( LOCAL ARRAY FOR DAY'S Z )
 K Z
 F N=DT1:1:DT2 D
 .S DAT=$$^%L1DC(N,2)
 .
 .S N1="" F  S N1=$O(@GLOB@(N1)) Q:N1=""  D  ; -- N1 - NP OF ^Z1
 ..S NZ=N1
 ..S N2="" F  S N2=$O(@GLOB@(N1,N2)) Q:N2=""  D  ; -- N2 - SUG TS
 ...I N2'="MTB" S Z(N,N2)=$G(Z(N,N2))+$G(^(N2,1))
 ...I N2="MTB" D
 ....S N3="" F  S N3=$O(@GLOB@(N1,N2,N3)) Q:N3=""  S Z(N,"MTB",N3)=$G(Z(N,"MTB",N3))+$G(^(N3))
 ..
 ..S Z(N,"V"_DOP)=0 F J=1:1:9 D
 ...I J=$$GFC^W4VT,$$PAPJ^W4PRM Q
 ...S Z(N,"V"_DOP)=Z(N,"V"_DOP)+$G(@("Z("_N_",""V"_J_DOP_""")"))
 ..S Z(N,"A"_DOP)=$G(Z(N,"F"_DOP))+$G(Z(N,"G"_DOP))+$G(Z(N,"V"_DOP))+$G(Z(N,"MP"_DOP))
 ..
 ..I '$$SHOWTIP(N) S Z(N,"T"_DOP)=""
 ..I '$$^W4TIPPD(N) D
 ...S Z(N,"A"_DOP)=Z(N,"A"_DOP)-$G(Z(N,"T"_DOP))
 ..
 ..S N2="" F  S N2=$O(Z(N,N2)) Q:N2=""  D
 ...I N2'="MTB" S Z(N,N2)=$S(Z(N,N2):$J(Z(N,N2),2,2),1:"")
 ;
 K SZ
 S N="" F  S N=$O(Z(N)) Q:N=""  D
 .S N2="" F  S N2=$O(Z(N,N2)) Q:N2=""  D
 ..S SZ(NG,N2)=$G(SZ(NG,N2))+Z(N,N2)
 ;
 S GLGR=$$GLGR
 ;
 S N="" F  S N=$O(Z(N)) Q:N=""  D
 .S DD=+$ZD(N,"DD")
 .S @GLGR@("VL",NG,DD)=$G(Z(N,"A"_DOP))+$G(Z(N,"H"_DOP))
 ;
 N DD1 F DD1=DD+1:1:31 S @GLGR@("VL",NG,DD1)=0
 ;
 Q
 ;
 ;
SHOWTIP(DD) ;
 I '$$TIPNO^W4TIPPD(DD) Q 1
 Q 0
 ;
TIPPS(STAM) ;
 N TIPPS
 S TIPPS=$G(@$$^W4PRM@("TIPPS"))
 I $L(TIPPS) Q TIPPS
 Q "mitih"
 ;
 ;
SHOW ;
 N HG,WD,TOP,LEFT,NG
 S HG=70,WD=90,TOP=4,LEFT=6
 I $$1024^W4WDSCR S HG=60
 S NG=$$NG
 N SM0 S SM0=60 I $$MSL^W4PRM S SM0=50
 ;
 W "<br>",!
 W " <span style=""font-size:"_$$^W3FSZ(16)_""" >",!
   W $$^%W1DICT("MONTHGRAPHCOMPARISON",DATE1_"<>"_DATE2)
 W "</span>",!
 ;
 D NIS(LEFT,TOP)
 ;
 D GRAPHKIND(TOP,TYPE)
 ;
 N SM1,SM2 S SM1=22 I $$MSL^W4PRM S SM1=5,SM2=20
 ;
 I $$MSL^W4PRM D ORDSKIND(LEFT+SM0+SM2,TOP,DOP)
 ;
 D TOTBOT(TOP+HG+5)
 ;
 W "<p style=""position:absolute;left:"_(WD+2)_"%;top:"_(TOP+HG+5)_"%"" >",!
   W $$^%W1DICT("DAYS")
 W " </p>",!
 ;
 W "<iframe src=""w1graph.jsp?JB="_$G(JB)_"&NG="_NG_"&COLG="_COLG_"&TYPE="_$G(%ARG("TYPE"))_"&PRINT="_+$G(%ARG("PRINT"))_""" "
  W " style=""position:absolute;left:"_(LEFT-1)_"%;top:"_(TOP+6)_"%;width:"_WD_"%;height:"_HG_"%"" "
 W " />",!
 Q
 ;
 ;
SELECTED(VL,PRM) ;
 I VL=PRM Q " selected=""selected"" " 
 Q ""
 ;
TOT(NG) ;
 N GLGR,DD,TOT S GLGR=$$GLGR
 S TOT=0
 S DD="" F  S DD=$O(@GLGR@("VL",NG,DD)) Q:DD=""  D
 .S TOT=TOT+$G(^(DD))
 Q TOT
 ;
NG(STAM) ;
 Q $$NG^W4GRPHYP
 ;
NIS(LEFT,TOP)
 W "<p style=""position:absolute;left:"_LEFT_"%;top:"_TOP_"%"">",!
  W $$^%W1DICT("NIS")
 W " </p>",!
 Q 
 ;
GRAPHKIND(TOP,TYPE) ;
 W "<p style=""position:absolute;left:14%;top:"_(TOP-2)_"%"">",!
  W $$^%W1DICT("KINDOFGRAPH")_" "
  W "<select id=""type"" onChange=""OnChangeType()"" >",!
   W "<option value=""bar"" "_$$SELECTED("bar",TYPE)_" >Bar</option>",!
   W "<option value=""line"" "_$$SELECTED("line",TYPE)_" >Line</option>",!
  W "</select>",!
 W " </p>",!
 Q
 ;
ORDSKIND(SM,TOP,DOP) ;
 W "<p style=""position:absolute;left:"_SM_"%;top:"_(TOP-2)_"%"">",!
  W $$^%W1DICT("KINDOFORDERS")_" "
  W "<select id=""dop"" onChange=""OnChangeOrdersType()"" >",!
   W "<option value="""" "_$$SELECTED("",DOP)_" >"_$$^%W1DICT("ALLORDERS")_"</option>",!
   W "<option value=""S"" "_$$SELECTED("S",DOP)_" >"_$$^%W1DICT("RESTORDERS")_"</option>",!
   W "<option value=""L"" "_$$SELECTED("L",DOP)_" >"_$$^%W1DICT("DLVORDERS")_"</option>",!
   W "<option value=""T"" "_$$SELECTED("T",DOP)_" >"_$$^%W1DICT("TAWORDERS")_"</option>",!
  W "</select>",!
 W " </p>",!
 Q
 ;
TOTBOT(TOPSM)
 W "<p style=""position:absolute;left:45%;top:"_TOPSM_"%;font-size:"_$$^W3FSZ(14)_";font-weight:bold"">",!
  ;
  D
  .W "<span style=""color:brown;font-size:"_$$^W3FSZ(12)_""">"_$$^%W1DICT("TOTAL")_" "_DATE1_"</span>",!
  .W $$NBSP^%L1FRM(2)
  .W "<span style=""color:green;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  . N TOT1,TOT2 S TOT1=$$TOT(1),TOT2=$$TOT(2)
  . W $J(TOT1,2,2)_" "_$$^%W1DICT("NIS")
  .W "</span>",!
  .W "<br>"
  .W "<span style=""color:brown;font-size:"_$$^W3FSZ(12)_""">"_$$^%W1DICT("TOTAL")_" "_DATE2_"</span>",!
  .W $$NBSP^%L1FRM(2)
  .W "<span style=""color:green;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  . W $J(TOT2,2,2)_" "_$$^%W1DICT("NIS")
  .W "</span>",!
  . W "<br>",!
  . N SIGN,AHUZ S SIGN="",CLR="",AHUZ=0
  . I TOT1 S AHUZ=$J((TOT2/TOT1)*100-100,2,2)
  . I AHUZ>0 S SIGN="+"
  . I AHUZ<0 S CLR="red"
  . W "<span dir=""LTR"" style=""color:"_CLR_";font-size:"_$$^W3FSZ(14)_""">"
  .  W SIGN_AHUZ_"%"
  . W "</span>"
 W "</p>",!
 Q
 ;
YY1 ; 
 W "<td>"_$$^%W1DICT("COMPAR")_"&nbsp;"
  W "<select id=""DATID1yy"">",!
   D SELYY^W4GRPHYY($$YYNOW^W4GRPHYY)
  W "</select>",!
 W "</td>",!
 Q
 ;
MM1 ;
 W "<td>"
  W "<select id=""DATID1mm"">",!
   N CURMM S CURMM=$ZD($H,"MM")
   D SELMM(CURMM)
  W "</select>",!
 W "</td>"
 Q
 ;
YY2 ; 
 W "<td>"_$$^%W1DICT("COMPARTO")_"&nbsp;"
  W "<select id=""DATID2yy"">",!
   D SELYY^W4GRPHYY($$YYNOW^W4GRPHYY)
  W "</select>",!
 W "</td>",!
 Q
 ; 
MM2 ;
 W "<td>"
  W "<select id=""DATID2mm"">",!
   N PREVMM
   S PREVMM=$ZD($H,"MM")-1
   I PREVMM<1 S PREVMM=1
   D SELMM(PREVMM)
  W "</select>",!
 W "</td>"
 Q
 ;
SELMM(MM) ;
 N I F I=1:1:12 D
 .W "<option value="""_I_""" "_$S(I=+MM:" selected=""selected"" ",1:"")_" >" 
 . W $TR($J(I,2)," ",0)_" "_$$H2U^%L1FRM($$TV^%W1DICT($$^%W1LNG,"MM"_I))
 .W "</option>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
