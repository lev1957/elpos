W4BONKOT(IND) ; [ 29.12.22 18:19 ] [ 22.12.22 18:26 ] [ 12.12.22 17:23 ] 
 N (JB,%ARG,%REM,IND)
 ;
 D PRS^W4BONWND
 S IMG=""
 D
 .I $$TAW(HZ) S IMG="w4bontaw.png" Q
 .I $$MSD(HZ) S IMG="w4bonkup.png" Q
 .S IMG="w4bondlv.png"
 ;
 W !,"<table border=""0"" cellspacing=""0"" "
  W "class=""txtnorm"" "
  ;
  I '$$BIG D
  .W " style=""position:relative;left:0;top:0;width:100%;font-size:16px;"
  ;
  I $$BIG D
  .W " style=""left:0;top:0;width:100%;font-size:16px;"
  ;
  W """  dir="""_$$^%W1DIR_""" "
 W "> <!-- BEG KOT TBL -->",!
 D KOTIMG
 ;
 D STR1
 ;
 D STR2
 ;
 I $$READY^W4BONVW(IND) D STR3
 ;
 W "</table> <!-- END KOT TBL -->",!
 Q
 ;
 ;
KOTIMG ;
 S HGLN=$S($$1024^W4WDSCR:30,1:40)
 I $$BIG S HGLN=70
 W !,"<tr style=""height:"_HGLN_"px"">" 
  W "<td colspan=""3"">"
   I HZ>0 D
   .W "<img src="""_IMG_""" style=""position:absolute;top:0;left:0;width:100%;height:"_HGLN_""">",!
   .I $$BIG D
   ..W "<img src=""w4bonrndx.png"" "_$$^W4TOUCH_"='CloseBigOrder()' class=""closebigorder"" />"
  W "</td>"
 W "</tr>",!
 Q
 ;
 ;
STR1 ;
 W !,"<tr "
  I HZ>0 D
  .W "style=""height:"_(HGLN+$S($$BIG:-25,1:5))_"px;background: linear-gradient(white ,rgb( 235, 235, 235) )"" "
 W ">"
 W "<td colspan=""3"" >"
  W !,"<table class=""tbl"" cellspacing=""0"" border=""0"" ",!
   ;;W "style=""border-left:8px solid #EDEDED;border-right:8px solid #EDEDED;"""
  W ">"
   W !,"<tr>"
    D TDREADY^W4BONVW(IND)
    ;
    S NAME="&nbsp;"
    I $$HZM^W4MSL(HZ) S NAME=$$H2U^%L1FRM($$NAME^W4HZMST(HZ))
    I $$HZM^W4MSD(HZ) D
    . S NAME=$$MZMNM^W4HZMST(HZ) I NAME'="" S NAME=$$H2U^%L1FRM(NAME) Q
    . S NAME=$$^%W1DICT("TABLE")_" "_$$NMB^W4HZMST(HZ)
    ;
    N WDNM S WDNM=$S($$1024^W4WDSCR:75,1:70)-$$WDFIRE(IND)
    I $$BIG S WDNM=WDNM+15
    W "<td width="""_WDNM_"%"" class=""ordhd"">"
     W NAME
    W "</td>"
    ;
    I TIME'>$$TIMEFIRE(HZ) D
    .W "<td>"
    . N WDFR,HGFR S WDFR=22,HGFR=26
    . I $$1024^W4WDSCR S WDFR=WDFR*.9,HGFR=HGFR*.9
    . W "<img src=""w4fire.png"" style=""width:"_WDFR_"px;height:"_HGFR_"px;padding:0"" >"
    .W "</td>",!
    .W "<td width=""1px""></td>"  
    ;
    I $$BIG D
    .N DATCB S DATCB=$$DATCB^W4HZMST(HZ)
    .N TMCB S TMCB=$P(DATCB,"  ",2)
    .S TIME=$$^%L1DC($P(DATCB,"  "),3)_(TMCB*3600+($P(TMCB,":",2)*60))
    ;
    D
    .N TIME1,PR S TIME1=TIME,PR=0
    .W "<td "
    . I HZ>0 D
    . .I $$READY^W4BONVW(IND) D
    . . .N DT,PRN,HZ
    . . .D PRS^W4BONWND
    . . .I $D(@$$^W4BON(1)@(DT,PRN,TIME,HZ)) D
    . . . .N TMRD S TMRD=$G(^(HZ))
    . . . .N TIMEPC S TIMEPC=$G(@$$^W4ORD@(HZ,"PCAFTPAY"))
    . . . .S TIME1=$$DIF^%L1TIME(TMRD,TIMEPC),PR=1
    . .;
    . .W "class=""timeord"" "
    . .W "style=""background-color:"_$$TIMECOLOR^W4BONWND(TIME1,PR)_";color:white"" "
    .W ">"
    .D
    ..;;I $G(TIME1)>200 W "&nbsp;" Q 
    ..I HZ>0 D
    ...I $$READY^W4BONVW(IND) W "&nbsp;&nbsp;"_TIME1_"&nbsp;&nbsp;" Q
    ...D RCVTIME^W4BONWND(TIME)
    .W "</td>"
     ;
   W "</tr>",!
  W "</table>",! 
  W "</td>",!
 W "</tr>",!
 Q
 ;
 ;
STR2 ;
 W !,"<tr> "
  W "<td colspan=""3"" "
  W "style=""border-bottom:8px solid #EDEDED;"
  W "border-left:8px solid #EDEDED;"
  W "border-right:8px solid #EDEDED;"
  W """> "
  ;
  N HZ1 S HZ1=HZ
  I $$MSPYOM^W4PRM S HZ1=$$^W4MSPYOM(HZ)
  ;
  W !,"<table class=""tbl"" >"
   W !,"<tr>"
    I '$$BIG,'$$ORD W "<td width=""15%"">&nbsp;</td>"
    I $$BIG!$$ORD W "<td width=""20%"">"_$S(HZ1>0&(HZ1'=HZ):HZ1,1:"&nbsp;")_"</td>"
    ;
    W "<td style=""text-align:center;font-size:19px"" width=""60%"">"
    I HZ1>0 D
    .I '$$MSPYOM^W4PRM D  Q ;; $$BIG!$$ORD D  Q
    ..W "<button "_$$^W4TOUCH_"=""ShowFullOrd('"_HZ_"')"" style=""width:100%;padding:5px;font-size:15px"">"
    .. W $$^%W1DICT("ORDER")_" "_HZ
    ..W "</button>",! 
    .
    .W $$^%W1DICT("ORDER")_" "_HZ1
    .I HZ1'=HZ D
    ..W "<br><span style=""color:grey""> [ "_HZ_" ] </span>",!
    W "</td>"
    ;
    W "<td class=""txttime"" " 
    W ">"
    S TX="&nbsp;"
    I HZ>0,$$HZM^W4MSL(HZ) D
    .S TX=$$SHAA^W4HZMST(HZ)
    .W $$H2U^%L1FRM("-l")_TX
    W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</tr>",!
 Q
 ;
STR3 ;
 W !,"<tr> "
  W "<td colspan=""3"" "
  W "style=""border-bottom:8px solid #EDEDED;"
  W "border-left:8px solid #EDEDED;"
  W "border-right:8px solid #EDEDED;"
  W """> "
  W !,"<table class=""tbl"" >"
   W !,"<tr>"
    W "<td style=""text-align:center"" width=""60%"">"
     N TIMEND S TIMEND=$$TMRDY^W4BONVW(IND)
     W $$^%W1DICT("ENDPREPARINGTIME")_" "_$$T^%L1TIME(TIMEND)
    W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</tr>",!
 Q
 ;
 ;
WDFIRE(IND) ; 
 N READY,DT,PRN,TIME,HZ
 S READY=$$READY^W4BONVW(IND)
 I $G(READY) Q 0
 ;
 D PRS^W4BONWND
 N TIMEFIRE S TIMEFIRE=$$TIMEFIRE(HZ)
 I 'TIMEFIRE Q 0
 Q $S($$1024^W4WDSCR:10,1:10)
 ;
 ;
TIMEFIRE(HZ) ;
 Q $O(@$$^W4ORD@(HZ,"FIRE","TIME",9999999999),-1)
 ;
BIG() ;
 Q $G(%ARG("BIG"))
 ;
ORD() ;
 Q $G(%ARG("ORD"))
 ;
 ;
TAW(HZ)
 N OK S OK=0
 I $$HZM^W4MSL(HZ)!$$PAPJ^W4PRM D
 .I $$TAKEAWAY^W4HZMST(HZ)!$$TAW^W4DLPK($$NMB^W4HZMST(HZ)) S OK=1
 .I $$HZM^W4MSD(HZ),$$TAW^W4PRM!$$PAPJ^W4PRM S OK=1
 ;
 I HZ,$$HZM^W4MSD(HZ),'$$PAPJ^W4PRM D
 .I $$LL^W4HZMST(HZ)=2 S OK=1
 Q OK 
 ; 
 ;
MSD(HZ)
 N OK S OK=0
 I $$HZM^W4MSL(HZ)!$$PAPJ^W4PRM D
 .I $$HZM^W4MSD(HZ) S OK=1
 ;
 I HZ,$$HZM^W4MSD(HZ),'$$PAPJ^W4PRM D
 .S OK=1
 .I $$LL^W4HZMST(HZ)=2 S OK=0
 Q OK 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
