W4GRPHYY ; [ 14.04.26 02:40 ] [ 02.11.25 14:33 ] [ 09.05.18 11:45 ] 
 N (JB,%ARG,%REM,Z,SZ)
 I $G(%ARG("SHOW"))=0 Q
 ;
 N I
 N GLGR S GLGR=$$GLGR
 K @GLGR
 ;
 S NG=$$NG
 ;
 S TYPE=$G(%ARG("TYPE"))
 I TYPE="" S TYPE="bar"
 ;
 S DOP=$G(%ARG("DOP"))
 ;
 S YY1=$G(%ARG("YY1")) I 'YY1 W "A YEAR1 NOT DEFINED !" Q 
 I $L(YY1)=4 S YY1=$E(YY1,3,4)
 S YY2=$G(%ARG("YY2")) I 'YY2 W "A YEAR2 NOT DEFINED !" Q 
 I $L(YY2)=4 S YY2=$E(YY2,3,4)
 ;
 S COLX=YY2-YY1+1
 S @GLGR@("COLX")=COLX
 ;
 S DAT1="0101"_YY1
 S DAT2="3112"_YY2
 ;
 S I1=0
 F I=1:1:COLX D
 .S I1=I1+1
 .S @GLGR@("LAB",I1)=I+YY1-1
 .S @GLGR@("MDY",I+YY1-1)=I1
 ;
 D PREP(DAT1,DAT2,NG)
 ;
 S COLG=1
 I NG=4 S COLG=3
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
 D SHOW
 Q
 ;
GLGR(STAM) ;
 Q $$GLGR^W1GRAPH
 ;
 ;
PREP(DAT1,DAT2,NG) ;
 N (JB,%ARG,DAT1,DAT2,NG,Z,SZ)
 D PREPIN^W4GRPHMP
 ;
 ; --------------------- ^Z1 --> Z() ( LOCAL ARRAY FOR DAY'S Z )
 K Z
 F N=DT1:1:DT2 D
 .S DAT=$ZD(N,"YYMMDD")
 .S YY=+$E(DAT,1,2) Q:'YY
 .S MM=$ZD(N,"MM")
 .I $G(%ARG("MM1")),MM<%ARG("MM1") Q
 .I $G(%ARG("MM2")),MM>%ARG("MM2") Q
 .
 .S N1="" F  S N1=$O(@GLOB@(N1)) Q:N1=""  D  ; -- N1 - NP OF ^Z1
 ..S NZ=N1
 ..S N2="" F  S N2=$O(@GLOB@(N1,N2)) Q:N2=""  D  ; -- N2 - SUG TS
 ...I N2'="MTB" S Z(YY,N2)=$G(Z(YY,N2))+$G(^(N2,1))
 ...I N2="MTB" D
 ....S N3="" F  S N3=$O(@GLOB@(N1,N2,N3)) Q:N3=""  S Z(YY,"MTB",N3)=$G(Z(YY,"MTB",N3))+$G(^(N3))
 ..
 ..S Z(YY,"V"_DOP)=0 F J=1:1:9 D
 ...I J=$$GFC^W4VT,$$PAPJ^W4PRM Q
 ...S Z(YY,"V"_DOP)=Z(YY,"V"_DOP)+$G(@("Z("_YY_",""V"_J_DOP_""")"))
 ..
 ..S Z(YY,"A"_DOP)=$G(Z(YY,"F"_DOP))+$G(Z(YY,"G"_DOP))+$G(Z(YY,"V"_DOP))+$G(Z(YY,"MP"_DOP))
 ..
 ..I '$$SHOWTIP(N) S Z(YY,"T"_DOP)="" ; -- ???
 ..I '$$^W4TIPPD(N) D
 ...S Z(YY,"A"_DOP)=Z(YY,"A"_DOP)-$G(Z(YY,"T"_DOP))
 ..
 ..S N2="" F  S N2=$O(Z(YY,N2)) Q:N2=""  D
 ...I N2'="MTB" S Z(YY,N2)=$S(Z(YY,N2):$J(Z(YY,N2),2,2),1:"")
 ;
 K SZ
 S YY="" F  S YY=$O(Z(YY)) Q:YY=""  D
 .S N2="" F  S N2=$O(Z(YY,N2)) Q:N2=""  D
 ..S SZ(N2)=$G(SZ(N2))+Z(YY,N2)
 ;
 S GLGR=$$GLGR
 ;
 S YY="" F  S YY=$O(Z(YY)) Q:YY=""  D
 .S YY1=$G(@GLGR@("MDY",YY)) Q:'YY1
 .I NG=1!(NG=4) S @GLGR@("VL",1,YY1)=$G(Z(YY,"A"_DOP))+$G(Z(YY,"H"_DOP))
 .I NG=2!(NG=4) S @GLGR@("VL",2,YY1)=$G(Z(YY,"A"_DOP))
 .I NG=3!(NG=4) S @GLGR@("VL",3,YY1)=$G(Z(YY,"H"_DOP))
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
 S DOP=$G(%ARG("DOP"))
 N SM0 S SM0=60 I $$MSL^W4PRM S SM0=50
 ;
 W "<br>",!
 W " <span style=""font-size:"_$$^W3FSZ(16)_""" >",!
   W $$^%W1DICT("YY1")_" "_$G(%ARG("YY1"))_" "_$$^%W1DICT("YY2")_" "_$G(%ARG("YY2"))
 W "</span>",!
 ;
 D NIS^W4GRPHMP(LEFT,TOP)
 ;
 D GRAPHKIND^W4GRPHMP(TOP,TYPE)
 ;
 N SM1,SM2 S SM1=22 I $$MSL^W4PRM S SM1=5,SM2=20
 ;
 D SHOWTOT^W4GRPHMP(LEFT+SM0+SM1,TOP)
 ;
 I $$MSL^W4PRM D ORDSKIND^W4GRPHMP(LEFT+SM0+SM2,TOP,DOP)
 ;
 D TOTBOT^W4GRPHMP(TOP+HG+5)
 ;
 W "<p style=""position:absolute;left:"_(WD+2)_"%;top:"_(TOP+HG+5)_"%"" >",!
   W $$^%W1DICT("YEARS")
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
 N GLGR,YY,TOT S GLGR=$$GLGR
 S TOT=0
 S YY="" F  S YY=$O(@GLGR@("VL",NG,YY)) Q:YY=""  D
 .S TOT=TOT+$G(^(YY))
 Q TOT
 ;
NG(STAM) ;
 N NG
 S NG=$G(%ARG("NG")) I NG<1 S NG=1
 Q NG
 ;
 ;
MEAD ;
 W "<td>"_$$^%W1DICT("YY1")_"&nbsp;"
  W "<select id=""DATID1yy"">",!
   D SELYY($$YYNOW-1)
  W "</select>",!
 W "</td>",!
 ;
 W "<td>"
  W $$^%W1DICT("YY2")_"&nbsp;"
  W "<select id=""DATID2yy"">",!
   D SELYY($$YYNOW)
  W "</select>",!
 W "</td>"
 ;
 W "<td>&nbsp;</td>"
 ;
 D MEADMM
 Q
 ;
 ;
MEADMM ;
 W "<td>"
  W $$^%W1DICT("FROMMONTH")_"&nbsp;"
  W "<select id=""DATID1mm"">",!
   D SELMM(1)
  W "</select>",!
 W "</td>"
 ;
 W "<td>"
  W $$^%W1DICT("TOMONTH")_"&nbsp;"
  W "<select id=""DATID2mm"">",!
   D SELMM(12)
  W "</select>",!
 W "</td>"
 ;
 Q
 ;
 ;
SELYY(GG) ;
 N I,YY S YY=$$YYNOW
 I $G(%ARG("YY")) S YY=%ARG("YY")
 F I=YY-15:1:YY D
 .W "<option value="""_(2000+I)_""" "_$S(I=+GG:" selected=""selected"" ",1:"")_" >" 
 . W (2000+I) 
 .W "</option>",!
 Q
 ;
SELMM(MM) ;
 N I F I=1:1:12 D
 .W "<option value="""_I_""" "_$S(I=+MM:" selected=""selected"" ",1:"")_" >" 
 . W $TR($J(I,2)," ",0)_" "_$$H2U^%L1FRM($$TV^%W1DICT($$^%W1LNG,"MM"_I))
 .W "</option>",!
 Q
 ;
YYNOW(STAM) ;
 Q $ZD($H,"YY")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
