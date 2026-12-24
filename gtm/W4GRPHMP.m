W4GRPHMP ; [ 18.11.26 10:48 ] [ 14.04.26 02:39 ] [ 16.09.25 12:01 ] 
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
 S DAYS=$G(%ARG("DAYS"))
 ;
 S YY=$G(%ARG("YY")) I 'YY W "A YEAR NOT DEFINED !" Q 
 I $L(YY)=4 S YY=$E(YY,3,4)
 S MM=$G(%ARG("MM")) I 'MM W "A MONTH NOT DEFINED !" Q
 ;
 S COLX=$$MDAYS(YY,MM)
 S @GLGR@("COLX")=COLX
 ;
 S DAT1="01"_MM_YY
 S DAT2=COLX_MM_YY
 ;
 S I1=0
 F I=1:1:COLX D
 .N D,DAY,DAY0 S DAY0=$$^%L1DC($TR($J(I,2)," ",0)_MM_YY,3)
 .S DAY=$$^%L1DC(DAY0,9)
 .S D=$$^%L1DC(DAY0,8)
 .;
 .I DAYS,'$E(DAYS,D) Q
 .S I1=I1+1
 .S @GLGR@("LAB",I1)=I_$$H2UG^%L1FRM(DAY)
 .S @GLGR@("MDY",I)=I1
 ;
 D PREP(DAT1,DAT2,NG)
 ;
 S COLG=1
 I NG=4!(NG=7) S COLG=3
 ;
 S @GLGR@("COLG")=COLG
 S @GLGR@("TYPE")="bar"
 ;
 S COLX=I1
 S @GLGR@("COLX")=COLX
 ;
 S @$$GLGR@("LB",1)=$$TV^%W1DICT($$^%W1LNG,"TOTSALES")
 S @$$GLGR@("BGC",1)="rgba(255,99,132,.4)" S @$$GLGR@("BRDC",1)="rgba(255,99,132,1)"
 S @$$GLGR@("BRDC",1)="rgba(255,99,132,1)" ;
 ;
 S @$$GLGR@("LB",2)=$$TV^%W1DICT($$^%W1LNG,"TOTNETTO")
 S @$$GLGR@("BGC",2)="rgba(54, 162, 235, .4)"
 S @$$GLGR@("BRDC",2)="rgba(54, 162, 235, 1)"
 ;
 S @$$GLGR@("LB",3)=$$TV^%W1DICT($$^%W1LNG,"TOTCREDIT")
 S @$$GLGR@("BGC",3)="rgba(255, 206, 86, .4)"
 S @$$GLGR@("BRDC",3)="rgba(255, 206, 86, 1)"
 ;
 S @$$GLGR@("LB",4)=$$TV^%W1DICT($$^%W1LNG,"TOTREST")
 S @$$GLGR@("BGC",4)="rgba(255,99,132,.4)" S @$$GLGR@("BRDC",1)="rgba(255,99,132,1)"
 S @$$GLGR@("BRDC",4)="rgba(255,99,132,1)" ;
 ;
 S @$$GLGR@("LB",5)=$$TV^%W1DICT($$^%W1LNG,"TOTDLV")
 S @$$GLGR@("BGC",5)="rgba(54, 162, 235, .4)"
 S @$$GLGR@("BRDC",5)="rgba(54, 162, 235, 1)"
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
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 S SH=0,SHD=0,PRKBL=0
 ;
 D M^W4CAJ
 S V("F"_DOP)="onefn",V("G"_DOP)="d`gnd",V("H"_DOP)="dtwd",V("T"_DOP)=$$TIPPS
 N AA,JJ S AA="IJKLMNOPQ"
 F JJ=1:1:$L(AA) D
 .N LET S LET=$E(AA,JJ) Q:LET=""
 .S V(LET_DOP)=$$U^W4VT(LET)
 ;
 S V("V"_DOP)="`""k k""dq"
 S V("Z"_DOP)="yelz",V("A"_DOP)="oeict",V("MAM"_DOP)="n""rn"
 ;
 S GLOB=$$^W4GL("Z1")_"(DAT)"
 Q
 ;
 ;
PREP(DAT1,DAT2,NG) ;
 N (JB,%ARG,DAT1,DAT2,NG,Z,SZ)
 ;
 D PREPIN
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
 ...;;I J=$$GFC^W4VT,$$PAPJ^W4PRM Q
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
 ..S SZ(N2)=$G(SZ(N2))+Z(N,N2)
 ;
 S GLGR=$$GLGR
 ;
 ;
 S DAYS=$G(%ARG("DAYS")) 
 S N="" F  S N=$O(Z(N)) Q:N=""  D
 .S DD=+$ZD(N,"DD")
 .S DAY=$$^%L1DC(N,8)
 .I DAYS,'$E(DAYS,DAY) Q
 .;
 .N DD1 I '$D(@GLGR@("MDY",DD)) Q
 .S DD1=@GLGR@("MDY",DD)
 .I NG=1!(NG=4) S @GLGR@("VL",1,DD1)=$G(Z(N,"A"_DOP))+$G(Z(N,"H"_DOP))
 .I NG=2!(NG=4) S @GLGR@("VL",2,DD1)=$G(Z(N,"A"_DOP))
 .I NG=3!(NG=4) S @GLGR@("VL",3,DD1)=$G(Z(N,"H"_DOP))
 .
 ;
 Q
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
   W $$^%W1DICT("MM")_" "_$G(%ARG("MM"))_" "_$$^%W1DICT("YY")_" "_$G(%ARG("YY"))
 W "</span>",!
 ;
 D NIS(LEFT,TOP)
 ;
 D GRAPHKIND(TOP,TYPE)
 ;
 N SM1,SM2 S SM1=22 I $$MSL^W4PRM S SM1=5,SM2=20
 ;
 D SHOWTOT(LEFT+SM0+SM1,TOP)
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
DAYS ;
 I $$^W4TABLET=2 Q
 N J F J=1:1:7 D
 .W $$^%W1DICT("DAY"_J)
 .W "<input type=""checkbox"" name=""days"" id=""day"_J_""" checked=""checked"" >",!
 .W "&nbsp;"
 Q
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
SHOWTOT(SM,TOP)
 W "<p style=""position:absolute;left:"_SM_"%; top:"_(TOP-2)_"%"">",!
  W "<select id=""NG"" onChange=""OnChangeNG()"" >",!
   W "<option value=""1"" "_$$SELECTED(1,NG)_" >"_$$^%W1DICT("TOTSALES")_"</option>",!
   W "<option value=""2"" "_$$SELECTED(2,NG)_" >"_$$^%W1DICT("TOTNETTO")_"</option>",!
   W "<option value=""3"" "_$$SELECTED(3,NG)_" >"_$$^%W1DICT("TOTCREDIT")_"</option>",!
   W "<option value=""4"" "_$$SELECTED(4,NG)_" >"_$$^%W1DICT("UNITEDGRAPH")_"</option>",!
  W "</select>",!
 W " </p>",!
 Q
 ;
TOTBOT(TOPSM)
 W "<p style=""position:absolute;left:45%;top:"_TOPSM_"%;font-size:"_$$^W3FSZ(14)_";font-weight:bold"">",!
  W $$^%W1DICT("TOTAL")
  W $$NBSP^%L1FRM(2)
  W "<span style=""color:darkgreen;font-size:"_$$^W3FSZ(16)_";font-weight:bold"">"
   W $J($$TOT($S(NG=1!(NG=4):1,1:NG)),2,2)_" "_$$^%W1DICT("NIS")
  W "</span>",!
  ;
  I NG=4 D
  .W "<br>"
  .W "<span style=""color:brown;font-size:"_$$^W3FSZ(12)_""">"_$$^%W1DICT("TOTNETTO")_"</span>",!
  .W $$NBSP^%L1FRM(2)
  .W "<span style=""color:green;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  . W $J($$TOT(2),2,2)_" "_$$^%W1DICT("NIS")
  .W "</span>",!
  .W "<br>"
  .W "<span style=""color:brown;font-size:"_$$^W3FSZ(12)_""">"_$$^%W1DICT("TOTCREDIT")_"</span>",!
  .W $$NBSP^%L1FRM(2)
  .W "<span style=""color:green;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  . W $J($$TOT(3),2,2)_" "_$$^%W1DICT("NIS")
  .W "</span>",!
  .
 W "</p>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

