W4MSDGRP ; [ 28.08.18 18:50 ] [ 17.08.18 22:27 ] [ 27.05.18 15:40 ] 
 N (JB,%ARG,%REM)
 I $G(%ARG("SHOW"))=0 Q
 D VRM
 D ^%W1ARG
 ;
 N I
 N GLGR S GLGR=$$GLGR
 K @GLGR
 ;
 S COLX=2
 ;
 S @GLGR@("COLX")=COLX
 ;
 S I=0
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  S I=I+1
 ;
 S COLG=I
 ;
 S @GLGR@("COLG")=COLG
 S TYPE=$G(%ARG("TYPE"))
 I TYPE="" S TYPE="bar"
 S @GLGR@("TYPE")=TYPE
 ;
 S @GLGR@("COLX")=COLX
 ;
 S I=0
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S I=I+1
 .S @$$GLGR@("LB",I)=$G(@VRM@(N))
 .S @$$GLGR@("BGC",I)=$G(@VRM@(N,"CV"))_" .6)"
 .S @$$GLGR@("BRDC",I)=$G(@VRM@(N,"CV"))_" 1)"
 .S @GLGR@("VL",I,1)=$G(@VRM@(N,"VL"))
 ;
 S @$$GLGR@("LAB",1)=$$H2UG^%L1FRM("zecrqn")
 ;
 D SHOW
 ;
 Q
 ;
 ;
GLGR(STAM) ;
 Q $$GLGR^W1GRAPH
 ;
SHOW ;
 N HG,WD,TOP,LEFT,NG
 S HG=65,WD=90,TOP=4,LEFT=6
 I $$1024^W4WDSCR S HG=60
 S NG=1
 N SM0 S SM0=60
 ;
 W "<br>",!
 S SMLEFT=45
 I $$1024^W4WDSCR S SMLEFT=40
 ;
 W "<p style=""position:absolute;left:"_SMLEFT_"%;top:0;font-size:"_$$^W3FSZ(16)_";font-weight:bold"">",!
   W $$^%W1DICT("RESTSSTATUS",DAT)
 ;
 D NIS^W4GRPHMP(LEFT,TOP+2)
 ;
 S TYPE=$G(@GLGR@("TYPE"))
 I TYPE="" S TYPE="bar"
 ;
 D GRAPHKIND^W4GRPHMP(TOP+3,TYPE)
 ;
 N SM1,SM2 S SM1=22
 ;
 D TOTBOT(TOP+HG+7)
 ;
 D DIVBUT
 ;
 W "<iframe src=""w1graph.jsp?JB="_$G(JB)_"&NG="_NG_"&COLG="_COLG_"&TYPE="_TYPE_"&PRINT="_+$G(%ARG("PRINT"))_""" "
  W " style=""position:absolute;left:"_(LEFT-1)_"%;top:"_(TOP+9)_"%;width:"_WD_"%;height:"_HG_"%"" "
 W " />",!
 Q
 ;
 ;
DIVBUT ;
 W "<div id=""divbut"" style=""position:absolute;left:48%;top:"_(TOP+HG+19)_"%"" >",!
  D ^W4BTN("CLOSE","Close()","red")
 W " </div>",!
 Q
 ;
RKVTOT(VL,COLOR) ;
 I $G(COLOR)="" S COLOR="darkgreen"
 I VL<0 S COLOR="red"
 N ST S ST="<span dir=""LTR"" style=""color:"_COLOR_";font-size:"_$$^W3FSZ(16)_";font-weight:bold"">"
  S ST=ST_VL_"</span>"
 Q ST
 ;
 ;
TOTBOT(TOPSM) ;
 N SMLEFT S SMLEFT=47
 I $$1024^W4WDSCR S SMLEFT=42
 ;
 N N,TOT S TOT=0
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  S TOT=TOT+$G(@VRM@(N,"VL"))
 ;
 W "<p style=""position:absolute;left:"_SMLEFT_"%;top:"_TOPSM_"%;font-size:"_$$^W3FSZ(14)_";font-weight:bold"">",!
  W $$^%W1DICT("TOTAL")_" : "_$$RKVTOT($J(TOT,2,2)_" "_$$^%W1DICT("NIS"))
 W "</p>",!
 Q
 ;
VRM ; 
 S VRM=$$^W4MAIN("VRM") 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
