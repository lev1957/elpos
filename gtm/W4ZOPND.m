W4ZOPND(MEDAT,ADDAT) ; [ 15.08.21 09:49 ] [ 12.08.21 11:14 ] [ 
 N (JB,%ARG,%REM,MEDAT,ADDAT)
 ; 
 I $G(%ARG("SHOW"))=0 Q
 ;
 S DT1=$$^%L1DC(MEDAT,3)
 S DT2=$$^%L1DC(ADDAT,3)
 ; 
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",! 
  W "<span style=""font-size:"_$$^W3FSZ(14)_""" >",! 
    W $$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))
    W "<br><br>"
    W $$^%W1DICT("ZOPNDELREPORT")
  W "</span>",!
  ;
  W "<br>",!
  W $$^%W1DICT("FROMDATE")_" "_MEDAT_" "_$$^%W1DICT("UNTILDATE")_" "_ADDAT
  W "<br><br>",!
  ;
  W "<table width=""50%"" border=""1"" cellspacing=""0"" cellpadding=""5"">",!
   W "<tr>"
    W "<th>"_$$^%W1DICT("DATE")_"</th>" 
    W "<th>"_$$^%W1DICT("ZNUMBER")_"</th>" 
    W "<th>"_$$^%W1DICT("ORDERNUMBER")_"</th>"
    W "<th>"_$$^%W1DICT("SUMBEFOREDEL")_"</th>"
   W "</tr>",!
   ;
  S GL=$$^W4GL("W4ZOPND") S SSUM=0
  ;   
  S DT=DT1-1 F  S DT=$O(@GL@(DT)) Q:DT=""  Q:DT>DT2  D
  .S NZ="" F  S NZ=$O(@GL@(DT,NZ)) Q:NZ=""  D
  ..S HZ="" F  S HZ=$O(@GL@(DT,NZ,HZ)) Q:HZ=""  D
  ...S SUM=$G(^(HZ)) Q:'SUM
  ...S SSUM=SSUM+SUM
  ...W "<tr>" 
  ... W "<td>"_$ZD(DT,"DD.MM.YY")_"</td>"
  ... W "<td style=""cursor:pointer"" onClick=""ShowZ('"_DT_";"_NZ_"',this)""  >"_NZ_"</td>"
  ... W "<td style=""cursor:pointer"" onClick=""ShowOrd('"_HZ_"',this)""  >"_HZ_"</td>"
  ... W "<td>"_$J(SUM,2,2)_"</td>"
  ...W "</tr>",! 
   ;
   W "<tr style=""background-color:yellow;font-weight:bold"">",!
    W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
    W "<td>&nbsp;</td>"
    W "<td>&nbsp;</td>"
    W "<td>"_$J(SSUM,2,2)_"</td>"
   W "</tr>",!
  W "</table>",!   
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
