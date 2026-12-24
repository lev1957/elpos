W4GRPHDD ; [ 27.05.18 15:40 ] [ 26.05.18 17:16 ] [ 02.02.18 18:16 ] 
 N (JB,%ARG,%REM)
 I $G(%ARG("SHOW"))=0 Q
 D ^%W1ARG
 D VRM
 ;
 N I
 N GLGR S GLGR=$$GLGR
 K @GLGR
 ;
 K MDAY S K=0
 F J=1:1:$$LMM^%L1DC($$^%L1DC("01"_MM1_YY1,3)) D
 .S DAT=$TR($J(J,2)," ",0)_"."_MM1_"."_YY1
 .I $$^%L1DC(DAT,8)=D S K=K+1,MDAY(K)=DAT
 ;
 S TYPE=$G(%ARG("TYPE"))
 I TYPE="" S TYPE="bar"
 ;
 S DOP=$G(%ARG("DOP"))
 ;
 S MM1=$G(%ARG("MM1")) I 'MM1 W "A FIRST MONTH NOT DEFINED !" Q 
 S YY1=$G(%ARG("YY1")) I 'YY1 W "A FIRST YEARM NOT DEFINED !" Q 
 I $L(YY1)=4 S YY1=$E(YY1,3,4)
 ;
 S MM2=$G(%ARG("MM2")) I 'MM2 W "A SECOND MONTH NOT DEFINED !" Q 
 S YY2=$G(%ARG("YY2")) I 'YY2 W "A SECOND YEARM NOT DEFINED !" Q 
 I $L(YY2)=4 S YY2=$E(YY2,3,4)
 ;
 S TKF1=MM2_".20"_YY2
 S TKF2=MM1_".20"_YY1
 ;
 S COLX=5
 S @GLGR@("COLX")=COLX
 ;
 S I1=0
 F I=1:1:COLX D
 .S I1=I1+1
 .S @GLGR@("LAB",I1)=$G(MDAY(I))
 ;
 D PREP(D,IND)
 ;
 S COLG=2
 ;
 S @GLGR@("COLG")=COLG
 S @GLGR@("TYPE")="bar"
 ;
 S COLX=I1
 S @GLGR@("COLX")=COLX
 ;
 S @GLGR@("LB",2)=TKF2
 S @GLGR@("BGC",2)="rgba(255,99,132,.4)"
 S @GLGR@("BRDC",2)="rgba(255,99,132,1)" ;
 ;
 S @$$GLGR@("LB",1)=TKF1
 S @$$GLGR@("BGC",1)="rgba(54, 162, 235, .4)"
 S @$$GLGR@("BRDC",1)="rgba(54, 162, 235, 1)"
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
PREP(D,IND) ;
 N (JB,%ARG,D,IND,MM1,MM2,YY1,YY2)
 D VRM
 ;
 S GLGR=$$GLGR
 ;
 F K=1:1:5 D
 .S @GLGR@("VL",2,K)=$G(@VRM@(D,1,K,IND))
 .S @GLGR@("VL",1,K)=$G(@VRM@(D,2,K,IND))
 ;
 Q
 ;
 ;
PREPIN ;
 Q
 ;
 ;
SHOW ;
 N HG,WD,TOP,LEFT,NG
 S HG=65,WD=90,TOP=4,LEFT=6
 I $$1024^W4WDSCR S HG=60
 S NG=1
 N SM0 S SM0=60
 ;
 W "<br>",!
 S SMLEFT=30
 I $$1024^W4WDSCR S SMLEFT=22
 W "<p style=""position:absolute;left:"_SMLEFT_"%;top:0;font-size:"_$$^W3FSZ(16)_";font-weight:bold"">",!
   W $$^%W1DICT("COMPAREDD",$$IND(IND)_"<>"_$$^%W1DICT("DAY"_D)_"<>"_MM1_"<>"_YY1_"<>"_MM2_"<>"_YY2)
 ;
 I $G(MESHAA)!$D(ADSHAA) D
 .W "<br>"
 .W " <span style=""font-size:"_$$^W3FSZ(12)_";font-weight:normal"" >",!
 .  W $$^%W1DICT("HOURSRNG",MESHAA_"<>"_ADSHAA)
 .W "</span>",!
 W "</p>",!
 ;
 D NIS^W4GRPHMP(LEFT,TOP+2)
 ;
 D GRAPHKIND^W4GRPHMP(TOP+3,TYPE)
 ;
 N SM1,SM2 S SM1=22
 ;
 D TOTBOT(TOP+HG+7)
 ;
 D DIVBUT
 ;
 W "<iframe src=""w1graph.jsp?JB="_$G(JB)_"&NG="_NG_"&COLG="_COLG_"&TYPE="_$G(%ARG("TYPE"))_"&PRINT="_+$G(%ARG("PRINT"))_""" "
  W " style=""position:absolute;left:"_(LEFT-1)_"%;top:"_(TOP+9)_"%;width:"_WD_"%;height:"_HG_"%"" "
 W " />",!
 Q
 ;
TOTBOT(TOPSM)
 N SMLEFT S SMLEFT=26
 I $$1024^W4WDSCR S SMLEFT=20
 W "<p style=""position:absolute;left:"_SMLEFT_"%;top:"_TOPSM_"%;font-size:"_$$^W3FSZ(14)_";font-weight:bold"">",!
  I IND'="AVMSD" D
  .W $$NBSP^%L1FRM(2)
  . N TOT1,TOT2
  . S TOT1=$$TOT(1)
  . S TOT2=$$TOT(2)
  . W $$^%W1DICT("TOTAL")_" "_TKF1_" : "_$$RKVTOT($J(TOT1,2,2)_" "_$$^%W1DICT("NIS"))
  . W $$NBSP^%L1FRM(10) 
  . W $$^%W1DICT("TOTAL")_" "_TKF2_" : "_$$RKVTOT($J(TOT2,2,2)_" "_$$^%W1DICT("NIS"))
  . W $$NBSP^%L1FRM(10) 
  . S AHUZ=100
  . I TOT1 S AHUZ=TOT2/TOT1*100-100
  . W $$RKVTOT($S(AHUZ>0:"+",1:"")_$J(AHUZ,2,2)_"%","brown")
 W "</p>",!
 Q
 ;
TOT(NG) ;
 N GLGR,MM,TOT S GLGR=$$GLGR
 S TOT=0
 S K="" F  S K=$O(@GLGR@("VL",NG,K)) Q:K=""  D
 .S TOT=TOT+$G(^(K))
 Q TOT
 ;
DIVBUT ;
 W "<div id=""divbut"" style=""position:absolute;left:48%;top:"_(TOP+HG+19)_"%"" >",!
  D ^W4BTN("CLOSE","Close()","red")
 W " </div>",!
 Q
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
 ;
RKVTOT(VL,COLOR) ;
 I $G(COLOR)="" S COLOR="darkgreen"
 I VL<0 S COLOR="red"
 N ST S ST="<span dir=""LTR"" style=""color:"_COLOR_";font-size:"_$$^W3FSZ(16)_";font-weight:bold"">"
  S ST=ST_VL_"</span>"
 Q ST
 ;
IND(IND) ; 
 I IND="SD" Q "micerq xtqn" 
 I IND="SMSD" Q "dcrqn zexikn" 
 I IND="SMSH" Q "migelyn zexikn" 
 I IND="SH" Q "zexikn" 
 I IND="AVMSD" Q "creql rvenn" 
 Q ""
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
