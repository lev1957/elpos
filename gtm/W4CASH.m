W4CASH ; [ 29.12.25 14:18 ] [ 28.12.25 02:59 ] [ 25.08.25 10:09 ] 
 N (JB,%ARG,%REM)
 S WORD="CASHCOUNTING"
 I $$HFKD=1 S WORD="CASHINVST2CSR"
 I $$HFKD=2 S WORD="CASHFOND"
 I $$HFKD=3 S WORD="SMARTCASH4CSRARM"
 D ^%W1HD(WORD)
 ;
 W "<br>",!
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  S WORD="NEWCOUNTING"
  I $$HFKD=1 S WORD="NEWINVEST"
  I $$HFKD=2 S WORD="NEWCASHFOND"
  I $$HFKD=3 S WORD="NEWSMARTCASH4CSRARM"
  D ^W4BTN($$^%W1DICT(WORD),"NewCounting()","Blue")
  ;
  S TOP=150,HG=520
  W "<div "
   W "style=""position:absolute;left:5%;top:"_TOP_"px;width:90%;height:"_HG_"px;overflow:auto"" "
  W ">",!
   D TBLCOUNT
  W "</div>",!
    ;
  S TOP=TOP+HG+20
  W "<div "
   W "style=""position:absolute;left:46%;top:"_TOP_"px;width:10%;height:150px"" "
  W ">",!
   D ^W4BTN("BACK","Back()","red","","22")
  W "</div>",!
  Q
  ;
SHAA(SEC) ;
 I SEC?10N S SEC=$E(SEC,6,10)
 Q $$T^%L1TIME(SEC)
 ;
SUM(A) ;
 D PRS^W4CASHC(A,"\")
 I $$HFKMZM1^W4PRM Q ITRA
 Q (S200*200+(S100*100)+(S50*50)+(S20*20)+(M10*10)+(M05*5)+(M02*2)+M01+(0.5*M050)+(0.1*M010))
 ;
 ;
TBLCOUNT ;
 I $$CSHPOS^W4PRM,'$$HFKD G TBLCOUNTPOS
 ;
 W "<table id=""TblCash"" style=""font-size:"_$$^W3FSZ(16)_""" cellspacing=""1"" cellpadding=""10"" border=""1"" >"
   W "<tr>"
    W "<th>"_$$^%W1DICT("DATE")_"</th>"
    W "<th>"_$$^%W1DICT("POSNUMBER")_"</th>"
    W "<th>"_$$^%W1DICT("TIME")_"</th>"
    I '$$HFKMZM1^W4PRM W "<th>"_$$^%W1DICT("WHOCOUNT")_"</th>"
    W "<th>"_$$^%W1DICT("SUM")_"</th>"
    I '$$HFKMZM1^W4PRM W "<th>"_$$^%W1DICT("COMMENT")_"</th>"
   W "</tr>",!
   ;
   S GL=$$GL
   ;
   S K=0,SUMDT=0
   S DT="" F  S DT=$O(@GL@(DT),-1) Q:DT=""  D
   .S POS="" F  S POS=$O(@GL@(DT,POS)) Q:POS=""  D
   ..S SEC="" F  S SEC=$O(@GL@(DT,POS,SEC),-1) Q:SEC=""  D
   ...S A=$G(^(SEC))
   ...S K=K+1
   ...I '$$HFKMZM1^W4PRM W "<tr "_$$^W4TOUCH_"=""Click('"_K_"','"_DT_"','"_POS_"','"_SEC_"')"" style=""cursor:pointer"">"
   ...I $$HFKMZM1^W4PRM W "<tr>"
   ... W "<td id=""td"_K_""">"_$ZD(DT,"DD.MM.YY")_"</td>"
   ... W "<td>"_POS_"</td>"
   ... W "<td>"_$$SHAA(SEC)_"</td>"
   ... D PRS^W4CASHC(A,"\")
   ... I '$$HFKMZM1^W4PRM W "<td>"_$$H2U^%L1FRM(WHO)_"</td>"
   ... N SUM S SUM=$$SUM(A),SUMDT=SUMDT+SUM
   ... W "<td>"_$J(SUM,2,2)_"</td>"
   ... I '$$HFKMZM1^W4PRM W "<td>"_$$H2U^%L1FRM($G(HRA))_"</td>"
   ...W "</tr>",!
   .
   .W "<tr style=""background-color:yellow"">",!
   . W "<td>"_$ZD(DT,"DD.MM.YY")_"</td>" 
   . W "<td>&nbsp;</td>"
   . W "<td>&nbsp;</td>"
   . I '$$HFKMZM1^W4PRM W "<td>&nbsp;</td>"
   . W "<td>"_$J(SUMDT,2,2)_"</td>"
   . I '$$HFKMZM1^W4PRM W "<td>&nbsp;</td>"
   . S SUMDT=0 
   .W "</tr>",! 
 ; 
 W "</table>",!
 Q
 ;
 ; 
TBLCOUNTPOS ;
 N FSZ S FSZ=20 I $$1024^W4WDSCR S FSZ=14
 W "<table id=""TblCash"" style=""font-size:"_$$^W3FSZ(FSZ)_""" cellspacing=""1"" cellpadding=""10"" border=""1"" >"
   W "<tr>"
    W "<th>"_$$^%W1DICT("DATE")_"</th>"
    W "<th>"_$$^%W1DICT("POSNUMBER")_"</th>"
    W "<th>"_$$^%W1DICT("TIME")_"</th>"
    W "<th>"_$$^%W1DICT("WHOCOUNT")_"</th>"
    W "<th>"_$$^%W1DICT("COUNTING")_"</th>"
    W "<th>"_$$^%W1DICT("CASHBEFORE")_"</th>"
    W "<th>"_$$^%W1DICT("SOLD")_"</th>"
    W "<th>"_$$^%W1DICT("DIFFERENCE")_"</th>"
    W "<th>"_$$^%W1DICT("CASHTAKED")_"</th>"
    W "<th>"_$$^%W1DICT("CASHADDED")_"</th>"
    W "<th>"_$$^%W1DICT("COMMENT")_"</th>"
   W "</tr>",!
   ;
   S GL=$$GL
   N K,DT0,SSUM,SCASH0,SSOLD,STAKED,SADDED
   S K=0,DT0="" S (SSUM,SCASH0,SSOLD,STAKED,SADDED)=0
   N VRM S VRM=$$^W4MAIN("VRM") K @VRM 
   ;
   S POS="" F  S POS=$O(@GL@(POS)) Q:POS=""  D
   .S SEC="" F  S SEC=$O(@GL@(POS,SEC)) Q:SEC=""  D
   ..S DT=$E(SEC,1,5) Q:DT=""
   ..S @VRM@(DT,POS,SEC)=$G(@GL@(POS,SEC))
   ;
   S DT="" F  S DT=$O(@VRM@(DT),-1) Q:DT=""  D
   .S POS="" F  S POS=$O(@VRM@(DT,POS)) Q:POS=""  D
   ..S SEC="" F  S SEC=$O(@VRM@(DT,POS,SEC),-1) Q:SEC=""  D
   ...S A=$G(^(SEC))
   ...D CSHPOS(POS,SEC,A)
   ;
   D TOT
  ; 
 W "</table>",!
 K @VRM
 Q
 ;
 ;
GL(STAM) ;
 N GL
 I $$HFKD=1 S GL=$$^W4GL("W4CSH2CSR") Q GL
 I $$HFKD=2 S GL=$$^W4GL("W4MZ2SM") Q GL
 I $$HFKD=3 S GL=$$^W4GL("W4MZ4SM") Q GL
 ;
 S GL=$$^W4GL("W4CASHC")
 I $$CSHPOS^W4PRM S GL=$$^W4GL("W4CSHPOS")
 Q GL
 ;
TOT ; 
  W "<tr style=""background-color:yellow;font-weight:bold"" >"
    W "<td >"_$ZD(DT0,"DD.MM.YY")_"</td>"
    W "<td colspan=""3"">&nbsp;</td>"
    W "<td >"_$J(SSUM,2,2)_"</td>"
    W "<td >"_$J(SCASH0,2,2)_"</td>"
    W "<td >"_$J(SSOLD,2,2)_"</td>"
    W "<td>"_$J(SSUM-SCASH0-SSOLD,2,2)_"</td>"
    W "<td>"_$J(STAKED,2,2)_"</td>"
    W "<td>"_$J(SADDED,2,2)_"</td>"
    W "<td>&nbsp;</td>"
   W "</tr>"
  S (SSUM,SCASH0,SSOLD,STAKED,SADDED)=0
 Q
 ;
CSHPOS(POS,SEC,A) ; 
 S K=K+1
 N DT S DT=$E(SEC,1,5) I $E(SEC,6,10)<(6*3600) S DT=DT-1
 I DT'=DT0,DT0 D TOT
 S DT0=DT
 W "<tr "_$$^W4TOUCH_"=""ClickPos('"_K_"','"_POS_"','"_SEC_"')"" style=""cursor:pointer"">"
  W "<td id=""td"_K_""">"_$ZD($E(SEC,1,5),"DD.MM.YY")_"</td>"
  W "<td>"_POS_"</td>"
  W "<td>"_$$SHAA(SEC)_"</td>"
  D PRS^W4CASHC(A,"\")
  W "<td>"_$$H2U^%L1FRM(WHO)_"</td>"
  N SUM S SUM=$$SUM(A),SSUM=SSUM+SUM
  S SCASH0=SCASH0+CASH0  
  S SSOLD=SSOLD+SOLD
  S STAKED=STAKED+TAKED
  S SADDED=SADDED+ADDED
  W "<td>"_$J(SUM,2,2)_"</td>"
  W "<td>"_$J(CASH0,2,2)_"</td>"
  W "<td>"_$J(SOLD,2,2)_"</td>"
  W "<td>"_$J(SUM-CASH0-SOLD,2,2)_"</td>"
  W "<td>"_$J(TAKED,2,2)_"</td>"
  W "<td>"_$J(ADDED,2,2)_"</td>"
  W "<td>"_$$H2U^%L1FRM(CMNT)_"</td>"
 W "</tr>",!
 Q 
 ;
HFKD(STAM) ; 
 I $G(%ARG("HFKD")) Q $G(%ARG("HFKD"))
 I $$GETP^%W1PRM("CSH2CSR") Q $$GETP^%W1PRM("CSH2CSR")
 Q 0 
 ;
 ;
HFKDSUM(NZ,KP,DT) ; 
 I '$G(NZ) Q 0
 N A,DT0,DT2,DTC,SUM,GLZ,KUP,NZC,TIM
 S GLZ=$$^W4GL("Z") 
 S GLCSH=$$^W4GL("W4CSH2CSR") 
 S DT=$G(DT)
 I 'DT D
 .I NZ>$G(@GLZ) S DT=$$^W4DZ Q
 .N N S N="" F  S N=$O(@GLZ@(N)) Q:N=""  I $D(@GLZ@(N,NZ)) S DT=N Q
 ;
 S DT0=$O(@GLZ@(DT),-1)
 S DT2=$O(@GLZ@(DT))
 I DT2="" S DT2=+$H
 ;;S DTC=$S(DT0:DT0-1,1:""); -- 15.07.25
 S DTC=$S(DT0:DT0,1:""); -- 15.07.25
 S SUM=0
 ;
 F  S DTC=$O(@GLCSH@(DTC)) Q:DTC=""  Q:DTC>DT2  D
 .S KUP="" F  S KUP=$O(@GLCSH@(DTC,KUP)) Q:KUP=""  D
 ..I $G(KP),KUP'=KP Q
 ..S TIM="" F  S TIM=$O(@GLCSH@(DTC,KUP,TIM)) Q:TIM=""  S A=$G(^(TIM)) D
 ...S NZC=$$^W4NZ(DTC,TIM) I NZ'=+NZC Q
 ...S SUM=SUM+$P(A,"\",17)
 ;
 Q SUM
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
