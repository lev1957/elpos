W4GRPHYS ; [ 14.04.26 02:39 ] [ 09.05.18 12:54 ] [ 07.05.18 12:17 ] 
 N (JB,%ARG,%REM,Z,SZ)
 I $G(%ARG("SHOW"))=0 Q
 D ^%W1ARG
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
 S YY1=$G(%ARG("YY1")) I 'YY1 W "A FIRST YEAR NOT DEFINED !" Q 
 I $L(YY1)=4 S YY1=$E(YY1,3,4)
 S YYYY1="20"_YY1
 ;
 S YY2=$G(%ARG("YY2")) I 'YY2 W "A SECOND YEAR NOT DEFINED !" Q 
 I $L(YY2)=4 S YY2=$E(YY2,3,4)
 S YYYY2="20"_YY2
 ;
 S COLX=12 ; MM2-MM1+1
 S @GLGR@("COLX")=COLX
 ;
 I $L(MM1)<2 S MM1="0"_MM1
 I $L(MM2)<2 S MM2="0"_MM2
 ;
 S LM1=$$MDAYS^W4GRPHMS(YY1,MM2)
 S LM2=$$MDAYS^W4GRPHMS(YY2,MM2)
 ;
 S DAT11="01"_MM1_YY1
 S DAT12=LM1_MM2_YY1
 ;
 S DAT21="01"_MM1_YY2
 S DAT22=LM2_MM2_YY2
 ;
 S I1=0
 F I=1:1:COLX D
 .S I1=I1+1
 .S @GLGR@("LAB",I1)=I
 .S @GLGR@("MDY",I)=I1
 ;
 ;;W "DAT11="_DAT11_"  DAT12="_DAT12_"  DAT21="_DAT21_"  DAT22="_DAT22,! ;
 ;
 D PREP(DAT11,DAT12,2)
 D PREP(DAT21,DAT22,1)
 ;
 S COLG=2
 ;
 S @GLGR@("COLG")=COLG
 S @GLGR@("TYPE")="bar"
 ;
 S COLX=I1
 S @GLGR@("COLX")=COLX
 ;
 S @$$GLGR@("LB",2)=YYYY1
 S @$$GLGR@("BGC",2)="rgba(255,99,132,.4)" S @$$GLGR@("BRDC",1)="rgba(255,99,132,1)"
 S @$$GLGR@("BRDC",2)="rgba(255,99,132,1)" ;
 ;
 S @$$GLGR@("LB",1)=YYYY2
 S @$$GLGR@("BGC",1)="rgba(54, 162, 235, .4)"
 S @$$GLGR@("BRDC",1)="rgba(54, 162, 235, 1)"
 ;
 ;S @$$GLGR@("LB",3)=$$TV^%W1DICT($$^%W1LNG,"TOTCREDIT")
 ;S @$$GLGR@("BGC",3)="rgba(255, 206, 86, .4)"
 ;S @$$GLGR@("BRDC",3)="rgba(255, 206, 86, 1)"
 ;
 D SHOW
 Q
 ;
 ;
GLGR(STAM) ;
 Q $$GLGR^W1GRAPH
 ;
 ;
PREP(DAT1,DAT2,NG) ;
 N (JB,%ARG,DAT1,DAT2,MM1,MM2,NG,SZ)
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
 ..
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
 .S @GLGR@("VL",NG,MM)=$G(Z(MM,"A"_DOP))+$G(Z(MM,"H"_DOP))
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
 ;
 D NIS^W4GRPHMP(LEFT,TOP)
 ;
 D GRAPHKIND^W4GRPHMP(TOP,TYPE)
 ;
 N SM1,SM2 S SM1=22 I $$MSL^W4PRM S SM1=5,SM2=20
 ;
 I $$MSL^W4PRM D ORDSKIND^W4GRPHMP(LEFT+SM0+SM2,TOP,DOP)
 ;
 D TOTBOT(TOP+HG+5)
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
YY1 ;
 W "<td>"_$$^%W1DICT("COMPAR")_"&nbsp;"
  W "<select id=""DATID1yy"">",!
   D SELYY^W4GRPHYY($$YYNOW^W4GRPHYY)
  W "</select>",!
 W "</td>",!
 Q
 ;
YY2 ;
 W "<td>"_$$^%W1DICT("COMPARTO")_"&nbsp;"
  W "<select id=""DATID2yy"">",!
   D SELYY^W4GRPHYY($ZD($H,"YY")-1)
  W "</select>",!
 W "</td>",!
 Q
 ;
MEADMM ;
 D MEADMM^W4GRPHYY
 Q
 ;
TOTBOT(TOPSM) ; 
 N DATE1,DATE2
 S DATE1=YYYY2
 S DATE2=YYYY1
 D TOTBOT^W4GRPHMS(TOPSM)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
