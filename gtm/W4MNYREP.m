W4MNYREP ; [ 08.07.24 11:21 ] [ 29.12.22 09:14 ] [ 03.07.22 09:45 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 ;
 I $G(%ARG("SHOW"))'=1 Q
 ;
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<span style=""font-size:"_$$^W3FSZ(14)_""">"
    W $$^%W1DICT("MNYREPORT",MEDAT_"<>"_ADDAT)
  W "</span>",!
  W "<br><br>",! 
  ;
  W "<table width=""90%"" >",!
   W "<tr>",!
    W "<th>"_$$^%W1DICT("DATE")_"</th>",!
    W "<th>"_$$^%W1DICT("MANYREPPD")_"</th>",!
    W "<th>"_$$^%W1DICT("ZREPPD")_"</th>",!
    W "<th>"_$$^%W1DICT("DIF")_"</th>",!
    W "<th>"_$$^%W1DICT("MANYREPCR")_"</th>",!
    W "<th>"_$$^%W1DICT("ZREPCR")_"</th>",!
    W "<th>"_$$^%W1DICT("DIF")_"</th>",!
    ;
    W "<th>"_$$^%W1DICT("ALLSALES")_"</th>",!
    W "<th>"_$$^%W1DICT("DIF")_"</th>",!
    ;
    W "<th>"_$$^%W1DICT("RSTGPD")_"</th>",!
    W "<th>"_$$^%W1DICT("DIF")_"</th>",!
    I '$$RSTGNEW D
    .W "<th>"_$$^%W1DICT("RSTGCR")_"</th>",!
    .W "<th>"_$$^%W1DICT("DIF")_"</th>",!
    ;
    W "<th>"_$$^%W1DICT("CA")_"</th>",!
    W "<th>"_$$^%W1DICT("SENDED")_"</th>",!
    W "<th>"_$$^%W1DICT("CAJ")_"</th>",!
    W "<th>"_$$^%W1DICT("DIF")_"</th>",!
  W "</tr>",!
  ;
  S GL=$$^W4GL("W4MNYPR")_"("""_$$IND^W4MNYHSV_""")"
  ;
  S (SPD1,SCR1,SPD2,SCR2,SPD3,SCR3,SCA,SCAS,SCAJ)=0
  ;
  F DT=DT1:1:DT2 D
  .W "<tr>"
  . S A=$G(@GL@(DT))
  . D PRS^%L1FRM(A,"PD1\CR1\PD2\CR2\PD3\CR3\CA\CAS\CAJ","\")
  . W "<td align=""center"">"
  .  W $ZD(DT,"DD.MM.YY")
  . W "</td>"
  . W "<td>"
  .  W $J(PD1,2,2) S SPD1=SPD1+PD1
  . W "</td>"
  . W "<td style=""cursor:pointer"" "_$$SHOWZ(DT)_">"
  .  W $J(PD2,2,2) S SPD2=SPD2+PD2
  . W "</td>"
  . W "<td>"
  .  W $$DIF(PD2-PD1)
  . W "</td>"
  .
  . W "<td>"
  .  W $J(CR1,2,2) S SCR1=SCR1+CR1
  . W "</td>"
  . W "<td style=""cursor:pointer"" "_$$SHOWZ(DT)_" >"
  .  W $J(CR2,2,2) S SCR2=SCR2+CR2
  . W "</td>"
  . W "<td>"
  .  W $$DIF(CR2-CR1)
  . W "</td>"
  .
  . W "<td>"
  .  W $J(PD1+CR1,2,2)
  . W "</td>"
  . W "<td>"
  .  W $$DIF(PD2+CR2-PD1-CR1)
  . W "</td>"
  .
  . W "<td style=""cursor:pointer"" onClick=""ClickIn('"_DT_"','DEP')"">"
  .  W $J(PD3,2,2) S SPD3=SPD3+PD3
  . W "</td>"
  . W "<td>"
  .  D
  .  .I '$$RSTGNEW W $$DIF(PD3-PD1) Q
  .  .I $$RSTGNEW W $$DIF(PD3+CR3-PD1-CR1) Q
  . W "</td>"
  .I '$$RSTGNEW D
  .. W "<td>"
  ..  W $J(CR3,2,2) S SCR3=SCR3+CR3
  .. W "</td>"
  .. W "<td>"
  ..  W $$DIF(CR3-CR1)
  .. W "</td>"
  .
  .W "<td>"
  . W $J(CA,2,2) S SCA=SCA+CA
  .W "</td>"
  .
  .W "<td>"
  . W $J(CAS,2,2) S SCAS=SCAS+CAS
  .W "</td>"
  . 
  .W "<td>"
  . W $J(CAJ,2,2) S SCAJ=SCAJ+CAJ
  .W "</td>"
  .
  .W "<td>"
  . W $$DIF(CAS+CAJ-CA)
  .W "</td>"
  .W "</tr>",!
  ;
  W "<tr style=""background-color:yellow;color:black;font-weight:bold"">",!
  D
  . W "<td>"
  .  W "&nbsp;"
  . W "</td>"
  . W "<td>"
  .  W $J(SPD1,2,2)
  . W "</td>"
  . W "<td>"
  .  W $J(SPD2,2,2)
  . W "</td>"
  . W "<td>"
  .  W $$DIF(SPD2-SPD1)
  . W "</td>"
  .
  . W "<td>"
  .  W $J(SCR1,2,2)
  . W "</td>"
  . W "<td>"
  .  W $J(SCR2,2,2)
  . W "</td>"
  . W "<td>"
  .  W $$DIF(SCR2-SCR1)
  . W "</td>"
  .
  . W "<td>"
  .  W $J(SPD1+SCR1,2,2)
  . W "</td>"
  . W "<td>"
  .  W $$DIF(SPD2+SCR2-SPD1-SCR1)
  . W "</td>"
  .
  . W "<td>"
  .  W $J(SPD3,2,2)
  . W "</td>"
  . W "<td>"
  . D
  . .I '$$RSTGNEW W $$DIF(SPD3-SPD1) Q
  . .W $$DIF(SPD3-SPD1-SCR1) Q
  .
  .I '$$RSTGNEW D
  .. W "</td>"
  .. W "<td>"
  ..  W $J(SCR3,2,2)
  .. W "</td>"
  .. W "<td>"
  ..  W $$DIF(SCR3-SCR1)
  .. W "</td>"
  .
  .W "<td>"
  . W $J(SCA,2,2)
  .W "</td>"
  .
  .W "<td>"
  . W $J(SCAS,2,2)
  .W "</td>"
  . 
  .W "<td>"
  . W $J(SCAJ,2,2)
  .W "</td>"
  .
  .W "<td>"
  . W $$DIF(SCAS+SCAJ-SCA)
  .W "</td>"
  .W "</tr>",!
  ;
  W "</tr>'",!
  Q
 ;
 ;
SHOWZ(DT) ;
 N ST S ST="onClick=""ShowZ('"_$ZD(DT,"DD.MM.YY")_"')"" "
 Q ST
 ;
DIF(VL) ;
 N ST
 S ST="<span style=""color:"_$S(VL>0:"green",VL<0:"red",1:"grey")_""">"
  S ST=ST_$J(VL,1,1)
 S ST=ST_"</span>"
 Q ST
 ;
RSTGNEW() ; 
 Q $$RSTGNEW^W4MNYHSV 
 ;
 ;
COMP(DAT1,DAT2,JB) ;
 N DT,DT1,DT2
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 F DT=DT1:1:DT2 D
 .D ^W4MNYHSV(DT)
 .D PUT^%W1PRM("COMPDAT",$ZD(DT,"DD.MM.YY"))
 ;
 D PUT^%W1PRM("W4MNYREP",1)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
