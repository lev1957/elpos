W4GRPHYR ; [ 15.01.19 07:52 ] [ 14.01.19 22:59 ] [ 02.02.18 18:16 ] 
 N (JB,%ARG,%REM)
 I $G(%ARG("SHOW"))=0 Q
 D ^%W1ARG
 D VRMG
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
 D PREP(KIND,WHAT,MM1,MM2,YY)
 ;
 S COLG=1
 ;
 S @GLGR@("COLG")=COLG
 S @GLGR@("TYPE")="bar"
 ;
 S COLX=I1
 S @GLGR@("COLX")=COLX
 ;
 S @GLGR@("LB",1)=$$TV^%W1DICT($$^%W1LNG,"TOTAL")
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
PREP(KIND,WHAT,MM1,MM2,YY) ;
 N (JB,%ARG,MM1,MM2,YY,KIND,WHAT)
 D VRMG
 ;
 S GLGR=$$GLGR
 ;
 F MM=MM1:1:MM2 D
 .D SUM(KIND,WHAT,MM,GLGR)
 ;
 Q
 ;
 ;
SUM(KIND,WHAT,MM,GLGR) ;
 N (JB,%ARG,MM,KIND,WHAT,GLGR)
 I $G(KIND)="" Q
 I $G(WHAT)="" Q
 D VRMG
 S TOT=$G(@VRMG@(KIND,WHAT,+MM))
 S @GLGR@("VL",1,MM)=$J(TOT,2,2)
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
 ;
 W $$NBSP^%L1FRM(5)
 W " <span style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;color:green"" >"
  W $$KOT
 W "</span>"
   ;
 D NIS^W4GRPHMP(LEFT,TOP)
 ;
 I '$$PRINT D GRAPHKIND^W4GRPHMP(TOP,TYPE)
 ;
 N SM1,SM2 S SM1=22
 ;
 I $G(WHAT)'="AVG" D TOTBOT^W4GRPHMP(TOP+HG+5)
 ;
 W "<p style=""position:absolute;left:"_(WD+2)_"%;top:"_(TOP+HG+5)_"%"" >",!
   W $$^%W1DICT("MONTHS")
 W " </p>",!
 ;
 D DIVBUT
 ;
 W "<iframe id=""graph"" src=""w1graph.jsp?JB="_$G(JB)_"&NG="_NG_"&COLG="_COLG_"&TYPE="_$G(%ARG("TYPE"))_"&PRINT="_+$G(%ARG("PRINT"))_""" "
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
 . D ^W4BTN("PREPPRINT","PrepPrint('1')","blue")
 . W $$NBSP^%L1FRM(5)
 ;
 I $$PRINT D
 . D ^W4BTN("PRINT","Print()","blue")
 .  W $$NBSP^%L1FRM(5)
 ;
 D ^W4BTN("CLOSE","Close()","red")
 W " </div>",!
 Q
 ;
VRMG ;
 S VRMG=$$^W4MAIN("VRMG")
 Q
 ;
KOT(STAM) ; 
 N PRM1,PRM2 S (PRM1,PRM2)=""
 I $G(KIND)="A",WHAT="TOT" S PRM1="zexikn"
 I $G(KIND)="D" S PRM1="migelyn"
 I $G(KIND)="R" S PRM1="dcrqn"
 I $G(WHAT)="TOT" S PRM2=""
 I $G(WHAT)="ORDS" S PRM2="zepnfd itl"
 I $G(WHAT)="GUESTS" S PRM2="micreq itl"
 I $G(WHAT)="AVG" S PRM2="creq rvenn itl"
 Q $$^%W1DICT("GRAPHYEAR",PRM1_"<>"_PRM2_"<>"_$G(%ARG("YY"))_"<>"_$G(%ARG("MM1"))_"<>"_$G(%ARG("MM2")))
 ;
PRINT(STAM) ; 
 Q $G(%ARG("PRINT")) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
