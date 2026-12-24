W4GRPHYD ; [ 12.10.21 09:47 ] [ 15.01.19 14:27 ] [ 02.02.18 18:16 ] 
 N (JB,%ARG,%REM)
 I $G(%ARG("SHOW"))=0 Q
 D ^%W1ARG
 S WHAT=$S($G(%ARG("KVZ"))'="":"KVZ",1:"DEP")
 I $G(%ARG("W4TOTYR"))=1 D
 .K @$$^W4MAIN("VRM")
 .M @$$^W4MAIN("VRM")=@$$^W4MAIN("VRMDEP")
 I $G(%ARG("W4TOTYR"))=2 D
 .K @$$^W4MAIN("VRM")
 .M @$$^W4MAIN("VRM")=@$$^W4MAIN("VRMKVZ")
 ;
 D VRM
 ;
 N I
 N GLGR S GLGR=$$GLGR
 K @GLGR
 ;
 S NG=1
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
 S I1=0
 F I=1:1:COLX D
 .S I1=I1+1
 .S @GLGR@("LAB",I1)=I
 .S @GLGR@("MDY",I)=I1
 ;
 D PREP($G(@WHAT),MM1,MM2,YY,WHAT)
 ;
 S COLG=1
 ;
 S @GLGR@("COLG")=COLG
 S @GLGR@("TYPE")="bar"
 ;
 S COLX=I1
 S @GLGR@("COLX")=COLX
 ;
 S @GLGR@("LB",1)=$$TV^%W1DICT($$^%W1LNG,"TOTSALES")
 S @GLGR@("BGC",1)="rgba(255,99,132,.4)" S @$$GLGR@("BRDC",1)="rgba(255,99,132,1)"
 S @GLGR@("BRDC",1)="rgba(255,99,132,1)" ;
 ;
 D SHOW
 ;
 Q
 ;
 ;
GLGR(STAM) ;
 Q $$GLGR^W1GRAPH
 ;
 ;
PREP(DEP,MM1,MM2,YY,WHAT) ;
 N (JB,%ARG,DEP,MM1,MM2,YY,WHAT)
 D VRM
 ;
 S GLGR=$$GLGR
 ;
 I DEP'="TOT" D
 .F MM=MM1:1:MM2 D
 ..D SUM(+DEP,MM) ; -- SSUM,TOT
 ..S @GLGR@("VL",1,MM)=$J(TOT,2,2)
 ;
 I DEP="TOT" D
 .S DP="" F  S DP=$O(@VRM@(DP)) Q:DP=""  D
 ..S SUM=0
 ..F MM=MM1:1:MM2 D
 ...D SUM(DP,MM)
 .
 .F MM=MM1:1:MM2 D
 ..S @GLGR@("VL",1,MM)=$J($G(SSUM("MM",MM)),2,2)
 ;
 Q
 ;
 ;
SUM(DEP,MM) ;
 N (JB,%ARG,DEP,MM,SSUM,TOT,WHAT)
 S YY=$G(%ARG("YY"))
 I $G(WHAT)="" S WHAT="DEP"
 Q:$G(DEP)=""
 D VRM
 S MM0=$TR($J(MM,2)," ",0)
 S SUM=$G(@VRM@(DEP,WHAT,MM0,"S"))-$G(@VRM@(DEP,WHAT,MM0,"HP"))
 S HNH=$G(@VRM@(DEP,WHAT,MM0,"HNH"))
 S DMS=$G(@VRM@(DEP,WHAT,MM0,"DMS"))
 S TOT=SUM-HNH+DMS
 I $G(%ARG("LMAM")) D
 .N DD,AHMAM S DD="01"_MM0_YY S AHMAM=$$MAMD^W4L(DD)
 .S TOT=$J(TOT*100/(100+AHMAM),2,2)
 S SSUM("DEP",DEP)=$G(SSUM(WHAT,DEP))+TOT
 S SSUM("MM",MM)=$G(SSUM("MM",MM))+TOT
 Q
 ;
PREPIN ;
 Q
 ;
 ;
SHOW ;
 N HG,WD,TOP,LEFT,NG
 S HG=70,WD=90,TOP=4,LEFT=6
 I $$1024^W4WDSCR S HG=60
 S NG=1
 N SM0 S SM0=60
 ;;I $$MSL^W4PRM S SM0=50
 ;
 W "<br>",!
 W " <span style=""font-size:"_$$^W3FSZ(16)_""" >",!
   W $$^%W1DICT("YY")_" "_$G(%ARG("YY"))_"</span>"
   ;
   I $G(@WHAT) D 
   .W $$NBSP^%L1FRM(5)
   .W " <span style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;color:green"" >"
   . I WHAT="DEP" W $$H2U^%L1FRM($G(@$$^W4GL("DEP")@(DEP)))
   . I WHAT="KVZ" W $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(KVZ)))
   .W "</span>"
   ;
   I $G(DAYS),DAYS'=1111111 D
   .W $$NBSP^%L1FRM(5)
   .W " [ " D HDDAYS^W4DEPREP(DAYS) W " ] "
 ;
 D NIS^W4GRPHMP(LEFT,TOP)
 ;
 D GRAPHKIND^W4GRPHMP(TOP,TYPE)
 ;
 N SM1,SM2 S SM1=22
 ;
 ;;I $$MSL^W4PRM S SM1=5,SM2=20
 ;
 ;;D SHOWTOT^W4GRPHMP(LEFT+SM0+SM1,TOP)
 ;
 ;;I $$MSL^W4PRM D ORDSKIND^W4GRPHMP(LEFT+SM0+SM2,TOP,DOP)
 ;
 D TOTBOT^W4GRPHMP(TOP+HG+5)
 ;
 W "<p style=""position:absolute;left:"_(WD+2)_"%;top:"_(TOP+HG+5)_"%"" >",!
   W $$^%W1DICT("MONTHS")
 W " </p>",!
 ;
 D DIVBUT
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
YY ;
 W "<td>"_$$^%W1DICT("YY")_"&nbsp;"
  W "<select id=""DATIDyy"">",!
   D SELYY^W4GRPHYY($$YYNOW^W4GRPHYY)
  W "</select>",!
 W "</td>",!
 Q
 ;
DIVBUT ;
 W "<div id=""divbut"" style=""position:absolute;left:48%;top:"_(TOP+HG+15)_"%"" >",!
  I '$$PRINT D
  .D ^W4BTN("PREPPRINT","PrepPrint('1')","blue")
  I $$PRINT D
  .D ^W4BTN("PRINT","Print()","blue")
  ;
  W $$NBSP^%L1FRM(5)
  D ^W4BTN("CLOSE","Close()","red")
 W " </div>",!
 Q
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
 ;
PRINT(STAM) ; 
 Q $G(%ARG("PRINT")) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
