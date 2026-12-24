W4CSHLV1 ; [ 05.10.26 11:56 ] [ 16.01.26 22:25 ] [ 15.01.26 10:57 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S WORD="CASHLEVELS"
 D ^%W1HD(WORD)
 ;
 W "<br>",!
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" style=""overflow-y:hidden"" >",!
  D ^W4BCK
  W "<p></p>",!
  W "<select id=""DAT"" onChange=""ChoiceDat()"" style=""font-size:"_$$^W3FSZ(24)_""">",!
   W "<option value=""0"">"_$$^%W1DICT("CHOICEDAT")_"</option>",!  
   F I=0:1:500 D
   .W "<option value="""_($H-I)_""" "
   .I ($H-I)=$G(%ARG("DAT")) W " selected=""selected"" " 
   .W ">&nbsp;&nbsp;"_$ZD($H-I,"DD.MM.YY")_"&nbsp;&nbsp;</option>",!
  W "</select>",! 
  W "<p></p>",!
  ;
  I '$G(%ARG("DAT")) W $$NBSP^%L1FRM(2) G END
  ;
  D TBL
  W "<p></p>",!
    ;
END ;
   D ^W4BCK
  W "</div>",!
  Q
  ;
  ;
SHAA(SEC) ;
 I SEC?10N S SEC=$E(SEC,6,10)
 Q $$T^%L1TIME(SEC)
 ;
SUM(A) ;
 D PRS(A)
 Q (S100*100)+(S50*50)+(S20*20)+(M10*10)+(M05*5)+(M02*2)+M01+(0.5*M050)+(0.1*M010)
 ;
 ;
TBL ;
 W $$^W4DVTBFX("70%")
 ;
 W "<table id=""TblCash"" style=""font-size:"_$$^W3FSZ(16)_""" dir="""_$$^%W1DIR_""" cellspacing=""1"" cellpadding=""10"" border=""1"" >"
  W "<thead class=""hdfix"" >",! 
   W "<tr>"
    W "<th>"_$$^%W1DICT("DATE")_"</th>"
    W "<th>"_$$^%W1DICT("TIME")_"</th>"
    W "<th width=""20%"">"_$$^%W1DICT("SUM")_"</th>"
    W "<th>"_$$^%W1DICT("CASHSTACKLEVEL")_"</th>"
    W "<th>"_$$^%W1DICT("CASHDRAWERLEVEL")_"</th>"
    W "<th>"_$$^%W1DICT("CASHPRINCIPAL")_"</th>"
    W "<th>"_$$^%W1DICT("CASHNETTO")_"</th>"
    W "<th>"_$$^%W1DICT("CASHCOMP")_"</th>"
    W "<th>"_$$^%W1DICT("DIF")_"</th>"
   W "</tr>",!
  W "</thead>",!
   ;
   S GL=$$GL
   ;
   S K=0,SUMDT=0
   S DT=$$^%L1DC($G(%ARG("DAT")),3) 
   ;
   S TIM="" F  S TIM=$O(@GL@(DT,TIM),-1) Q:TIM=""  D
   .S A=$G(^(TIM))
   .S K=K+1
   .W "<tr "_$$^W4TOUCH_"=""Click('"_DT_"','"_TIM_"','"_K_"')"" style=""cursor:pointer"">"
   . W "<td id=""td"_K_""">"_$ZD(DT,"DD.MM.YY")_"</td>"
   . W "<td>"_$$T^%L1TIME(TIM)_"</td>"
   . D PRS(A)
   . N SUM S SUM=SUMC+SUMS
   . W "<td style=""color:green;font-size:"_$$^W3FSZ(14)_""">"_$J(SUM,2,2)_"</td>"
   . W "<td>"_$J(STACK,2,2)_"</td>"
   . W "<td>"_$J(DRAWER,2,2)_"</td>"
   . W "<td>"_$J(PRINCIPAL,2,2)_"</td>"
   . W "<td style=""color:brown;font-size:"_$$^W3FSZ(14)_""" >"_$J(SUM-PRINCIPAL,2,2)_"</td>"
   . W "<td style=""color:blue;font-size:"_$$^W3FSZ(14)_""" >"_$S(SUMMZ:$J(SUMMZ,2,2),1:"")_"</td>"
   . N DIF S DIF=$J(SUM-PRINCIPAL-SUMMZ,2,2)
   . I DIF<0 S DIF="<span style=""font-size:"_$$^W3FSZ(14)_";color:red"">"_DIF_"</span>"
   . I DIF>0 S DIF="<span style=""font-size:"_$$^W3FSZ(14)_";color:green"">+"_DIF_"</span>"
   . I 'SUMMZ S DIF=""
   . W "<td dir=""LTR"">"_DIF_"</td>"
   .W "</tr>",!
  ; 
 W "</table>",!
 W "</div>",! 
 Q
 ;
 ; 
GL(STAM) ;
 N GL
 S GL=$$^W4GL("W4CSHLVL")
 Q GL
 ;
PRS(A) ; 
 D PRS^%L1FRM(A,$$STR,"\")
 Q 
 ;
STR() 
 Q "SUMC\SUMS\STACK\DRAWER\PRINCIPAL\M010\M050\M01\M02\M05\M10\S20\S50\S100\\P010\P050\P01\P02\P05\P10\P20\P50\P100\SUMMZ"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
