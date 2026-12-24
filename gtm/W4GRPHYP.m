W4GRPHYP ; [ 14.04.26 02:39 ] [ 03.01.18 13:25 ] [ 06.11.17 15:04 ] 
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
 S YY=$G(%ARG("YY")) I 'YY W "A YEAR NOT DEFINED !" Q 
 I $L(YY)=4 S YY=$E(YY,3,4)
 ;
 S COLX=12
 S @GLGR@("COLX")=COLX
 ;
 S DAT1="0101"_YY
 S DAT2="3112"_YY
 ;
 S I1=0
 F I=1:1:COLX D
 .S I1=I1+1
 .S @GLGR@("LAB",I1)=I
 .S @GLGR@("MDY",I)=I1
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
 D PREPIN
 ;
 ; --------------------- ^Z1 --> Z() ( LOCAL ARRAY FOR DAY'S Z )
 K Z
 F N=DT1:1:DT2 D
 .S D=$$^%L1DC(N,8)
 .S DAT=$ZD(N,"YYMMDD")
 .S MM=+$E(DAT,3,4) Q:'MM
 .I $G(%ARG("DAYS")),'$E(%ARG("DAYS"),D) Q
 .S N1="" F  S N1=$O(@GLOB@(N1)) Q:N1=""  D  ; -- N1 - NP OF ^Z1
 ..S NZ=N1
 ..S N2="" F  S N2=$O(@GLOB@(N1,N2)) Q:N2=""  D  ; -- N2 - SUG TS
 ...I N2'="MTB" S Z(MM,N2)=$G(Z(MM,N2))+$G(^(N2,1))
 ...I N2="MTB" D
 ....S N3="" F  S N3=$O(@GLOB@(N1,N2,N3)) Q:N3=""  S Z(MM,"MTB",N3)=$G(Z(MM,"MTB",N3))+$G(^(N3))
 ..
 ..S Z(MM,"V"_DOP)=0 F J=1:1:9 D
 ...I J=$$GFC^W4VT,$$PAPJ^W4PRM Q
 ...S Z(MM,"V"_DOP)=Z(MM,"V"_DOP)+$G(@("Z("_MM_",""V"_J_DOP_""")"))
 ..S Z(MM,"A"_DOP)=$G(Z(MM,"F"_DOP))+$G(Z(MM,"G"_DOP))+$G(Z(MM,"V"_DOP))+$G(Z(MM,"MP"_DOP))
 ..
 ..I '$$SHOWTIP(N) S Z(MM,"T"_DOP)="" ; -- ???
 ..I '$$^W4TIPPD(N) D
 ...S Z(MM,"A"_DOP)=Z(MM,"A"_DOP)-$G(Z(MM,"T"_DOP))
 ..
 ..S N2="" F  S N2=$O(Z(MM,N2)) Q:N2=""  D
 ...I N2'="MTB" S Z(MM,N2)=$S(Z(MM,N2):$J(Z(MM,N2),2,2),1:"")
 ;
 K SZ
 S MM="" F  S MM=$O(Z(MM)) Q:MM=""  D
 .S N2="" F  S N2=$O(Z(MM,N2)) Q:N2=""  D
 ..S SZ(N2)=$G(SZ(N2))+Z(MM,N2)
 ;
 S GLGR=$$GLGR
 ;
 S MM="" F  S MM=$O(Z(MM)) Q:MM=""  D
 .I NG=1!(NG=4) S @GLGR@("VL",1,MM)=$G(Z(MM,"A"_DOP))+$G(Z(MM,"H"_DOP))
 .I NG=2!(NG=4) S @GLGR@("VL",2,MM)=$G(Z(MM,"A"_DOP))
 .I NG=3!(NG=4) S @GLGR@("VL",3,MM)=$G(Z(MM,"H"_DOP))
 ;
 Q
 ;
 ;
PREPIN ;
 D PREPIN^W4GRPHMP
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
   W $$^%W1DICT("YY")_" "_$G(%ARG("YY"))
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
   W $$^%W1DICT("MONTHS")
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
 N GLGR,MM,TOT S GLGR=$$GLGR
 S TOT=0
 S MM="" F  S MM=$O(@GLGR@("VL",NG,MM)) Q:MM=""  D
 .S TOT=TOT+$G(^(MM))
 Q TOT
 ;
NG(STAM) ;
 N NG
 S NG=$G(%ARG("NG")) I NG<1 S NG=1
 Q NG
 ;
YY ;
 W "<td>"_$$^%W1DICT("YY")_"&nbsp;"
  W "<select id=""DATIDyy"">",!
   D SELYY^W4GRPHYY($$YYNOW^W4GRPHYY)
  W "</select>",!
 W "</td>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
