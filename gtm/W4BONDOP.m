W4BONDOP ; [ 12.12.22 17:32 ] [ 29.11.22 18:07 ] [ 27.11.22 10:33 ] 
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
  W "<img src=""w4bonrndx.png"" "_$$^W4TOUCH_"=""CloseDop()"" >",!
  W "<br><br>",!
  ;
  I $G(%ARG("HIST")) G HIST
  ;
  W "<table id=""tbldop"" align=""center"" cellspacing=""0"" cellpadding=""10"" >",!
   W "<tr>"
    W "<td>"
     D HISTORY
    W "</td>"
   W "</tr>",!
   ; 
   W "<tr>"
    W "<td>"
     D CHOICEWAITER
    W "</td>"
   W "</tr>",!
   ; 
   W "<tr>"
    W "<td>"
     D CHOICEGROUP
    W "</td>"
   W "</tr>",!
   ;
   I '$$KVZRKZ^W4BONNEW D
   .W "<tr>"
   . W "<td>" D TBCONC W "</td>"
   .W "</tr>",!
   ; 
   W "<tr>"
    W "<td>" D TBRESET W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 ;
 D CMB("waiter","PROC=Show4Waiter")
 D CMB("group","PROC=Show4Group")
 Q
 ;
 ;
HISTORY ;
 W "<button "_$$^W4TOUCH_"='History()'"
  W " class=""hddop"" style=""width:100%;padding:12px;"" "
 W ">" 
  W $$^%W1DICT("ORDHISTORY")
 W "</button>",!
 Q
 ;
 ;
CHOICEWAITER ;
 N NM S NM="waiter"
 D TMP
 S @TMP@(NM,0)=$$TV^%W1DICT($$^%W1LNG,"CHOICEWRKR")
 ;
 N N S N="" F  S N=$O(@$$^W4GL("FILE")@(N)) Q:N=""  D
 .I $G(@$$^W4GL("FILE")@(N,"CIO"))'="I" Q
 .I '$$GET1^W4LEVPR(N,"PAIL") Q
 .I '$$GET1^W4LEVPR(N,"MTIP") Q
 .S @TMP@(NM,N)=$$^W4NAME(N)
 ;
 W "<p class=""hddop"">"_$$^%W1DICT("CHOICEWRKR")_"</p>",!
 W "<table id=""tb"_NM_""" class=""tbcmb"" cellspacing=""0"" cellpadding=""14"" "
  W "style=""width:"_$$WDCMB_"px"" >",!
  W "<tr "_$$^W4TOUCH_"=""CmbHdClick('"_NM_"')"">"
   W "<td id=""td"_NM_""" width=""90%"" >"
     N CUR S CUR=$$CUR(NM)
     I 'CUR W $$^%W1DICT("ALLWORKERS")
     I CUR D
     .W $$H2U^%L1FRM($$^W4NAME(CUR))
   W "</td>" 
   ;
   D TDARROW("td"_NM)
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
CHOICEGROUP ;
 N NM S NM="group"
 D TMP
 S @TMP@(NM,0)=$$TV^%W1DICT($$^%W1LNG,"CHOICEGRIT")
 ;
 N N S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
 .I '$$^W4VWGR(N) Q
 .S @TMP@(NM,N)=$G(@$$^W4GL("PARSUG")@(N))
 ;
 W "<p class=""hddop"">"_$$^%W1DICT("CHOICEGRIT")_"</p>",!
 W "<table id=""tb"_NM_""" class=""tbcmb"" cellspacing=""0"" cellpadding=""14"" "
  W "style=""width:"_$$WDCMB_"px"" "
 W ">",!
  W "<tr "_$$^W4TOUCH_"=""CmbHdClick('"_NM_"')"">"
   W "<td id=""td"_NM_""" width=""90%"" >"
     N CUR S CUR=$$CUR(NM)
     I 'CUR W $$^%W1DICT("ALLGROUPS")
     I CUR D
     .W $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(CUR)))
   W "</td>" 
   ;
   D TDARROW("td"_NM)
  W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
TDARROW(PRM) ;
 W "<td>",!
 W "<img src=""w4boncmbdown.png"">"
 W "</td>",!
 Q
 ;
CMB(TO,PRM) ;
 D ^W4CMBBOX(TO,$G(PRM)) ; 
 Q
 ;
TMP ;
 D TMP^W4CMBBOX
 Q
 ;
CUR(NM) ;
 I $G(NM)="" Q ""
 N TMP D TMP
 Q $G(@TMP@(NM))
 ;
INIT(NM) ;
 S @TMP@(NM,1)="``` `````"
 S @TMP@(NM,2)="aaaaa aaa"
 S @TMP@(NM,3)="bbbb bbb"
 S @TMP@(NM,4)="ccccc ccc"
 S @TMP@(NM,5)="ddddd ddd"
 S @TMP@(NM,6)="eeeee eee"
 S @TMP@(NM,7)="hhhhhh hhh"
 S @TMP@(NM,8)="ggggg ggg"
 Q
 ;
TBCONC ;
  W "<table class=""tblbon"">",!
   W "<tr>"
     W "<td id=""tdconc"" width=""16%"" "_$$^%W1ALIGN_" >" D KINDSHOW("conc") W "</td>"
     W "<td class=""txtnorm"" "_$$^%W1ALIGN_" >"_$$^%W1DICT("ITCNC")_"</td>"
    W "</tr>",! 
   W "</table>",!
 Q  ;
 ; 
TBRESET ;
  W "<table class=""tblbon"">",!
   W "<tr>"
     W "<td id=""tdreset"" width=""16%"">" D KINDSHOW("reset") W "</td>"
     W "<td class=""txtnorm"">"_$$^%W1DICT("RESETPARAMETERS")_"</td>"
    W "</tr>",! 
   W "</table>",!
 Q  ;
 ;
 ;
KINDSHOW(PRM) ;
 W "<input id=""chk"_PRM_""" type=""checkbox"" "
  W "style=""display:none"""
  ;
  I PRM="reset" D
  .I $$RESET W "  checked=""checked"" "
  .W "  onClick=""ClickReset()"" />",!
  ;
  I PRM="conc" D
  .I $$CONC W "  checked=""checked"" "
  .W "  onClick=""ClickConc()"" />",!
  ;
 W "<label id =""lb"_PRM_""" for=""chk"_PRM_""">",!
  D
  .I PRM="reset",$$RESET D IMGRNDFULL Q
  .I PRM="conc",$$CONC D IMGRNDFULL Q
  .
  .D IMGRND
 W "</label>",!
 Q
 ;
 ;
RESET(STAM) ;
 D TMP
 N OK S OK=1
 N NM F NM="waiter","group" D
 .I $G(@TMP@(NM)) S OK=0
 Q OK
 ;
SETRESET ;
 D TMP
 N OK S OK=1
 N NM F NM="waiter","group" S @TMP@(NM)=0
 Q
 ;
CONC() ;
 Q $G(%ARG("CONC"))
 ;
IMGRNDFULL ;
 D IMGRNDFULL^W4BONHD
 Q
 ;
IMGRND ;
 D IMGRND^W4BONHD
 Q
 ;
WDCMB() ; 
 I $$1024^W4WDSCR Q 200
 Q 250
 ;
 ; 
HIST ; 
 N (JB,%ARG,%REM) ; 
 D DEVLIST^W4BONVW($$^W4MYDVN) ; --> MPRN()
 ; 
 S DT=$$^W4DZ
 D TMPHST K @TMPHST
 D HISTM(DT,1)
 D HISTM(DT,0)
 ;
 W "<div align=""center"" width=""100%"" dir="""_$$^%W1DIR_""">",!
  W "<table width=""100%"">",! 
  S TIM="" F  S TIM=$O(@TMPHST@(TIM)) Q:TIM=""  D
  .S ORD="" F  S ORD=$O(@TMPHST@(TIM,ORD)) Q:ORD=""  D
  ..S PRN="" F  S PRN=$O(@TMPHST@(TIM,ORD,PRN)) Q:PRN=""  D
  ...S RD=$G(^(PRN)) 
  ...S IND=$$^W4DZ_"~"_PRN_"~"_TIM_"~"_ORD
  ...W "<tr "_$$^W4TOUCH_"=""ShowBigOrd('"_IND_"','"_RD_"')"" style=""cursor:pointer"">"
  ... S IMG="w4bonrnd.png"
  ... I RD S IMG="w4bonrndfull.png"
  ... W "<td width=""5%""><img src="""_IMG_""" width=""25"" height=""25"" /></td>"
  ... W "<td width=""5%"">"_$S($$TAW^W4BONKOT(ORD)!$$MSD^W4BONKOT(ORD):"&nbsp;",1:"<img src=""w4dlvry.png"" width=""20"" height=""20"" />")_"</td>"
  ... W "<td>"_$$T^%L1TIME($E(TIM,6,10))_"</td>"
  ... W "<td>"_ORD_"</td>"
  ... S A=$G(@$$^W4ORD@(ORD))
  ... S NMB=$P(A,"\")
  ... S LK1=$$H2U^%L1FRM($P(A,"\",2))
  ... I $$^W4MSD(NMB) D
  .... S LK1=$$MZMNM^W4HZMST(ORD) I LK1'="" S LK1=$$H2U^%L1FRM(LK1) Q
  .... S LK1=$$H2U^%L1FRM("ogley")_" "_NMB
  ... W "<td style=""color:"_$$COLORV^W4BONCSS_""">"_LK1_"</td>"
  ...W "</tr>",!
  ...W "<tr><td colspan=""5"" ><hr style=""border:1px lightgrey dotted""></td></tr>",!
  W "</table>",!
 W "</div>",!
 Q 
 ;
HISTM(DT,PR)
 N (JB,%ARG,DT,PR,MPRN)
 D TMPHST
 S GL=$$^W4BON(PR)
 S PRN="" F  S PRN=$O(@GL@(DT,PRN)) Q:PRN=""  D
 .S TIM="" F  S TIM=$O(@GL@(DT,PRN,TIM)) Q:TIM=""  D
 ..S ORD="" F  S ORD=$O(@GL@(DT,PRN,TIM,ORD)) Q:ORD=""  D
 ...I PRN,'$D(MPRN(PRN)) Q
 ...S @TMPHST@(TIM,ORD,PRN)=PR
 Q 
 ;
TMPHST ; 
 S TMPHST=$$^W4MAIN("TMPHST") 
 Q 
 ;
SHOWORD(IND,READY) ;
 N READY
 
 D SHOWORD1^W4BONNEW 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
