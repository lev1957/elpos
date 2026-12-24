W4ITCNC ; [ 23.11.22 13:12 ] [ 09.11.22 15:04 ] [ 26.05.22 13:06 ] 
 N (JB,%ARG,%REM)
 S TMPRKZ=$$^W4MAIN("TMPRKZ")
 W "<table id=""TblCnc"" dir="""_$$^%W1DIR_""" width=""100%"" "
  I +$$BONNEW^W4PRM=0 D
  .W "style=""font-size:"_$$^W3FSZ(12)_""" "
  I +$$BONNEW^W4PRM D
  .W "class=""tblcnc"" "
 W ">",!
  D KOT
  S N="" F  S N=$O(@TMPRKZ@(N)) Q:N=""  D TR(N)
 W "</table>",!
 Q
 ;
 ;
KOT ;
 W "<tr >",!
  ;;W "<td width=""10%""></td>"
  W "<td style=""text-align:center;font-size:"_$$^W3FSZ(16)_";font-weight:bold;color:brown"">"
  W $$^%W1DICT("ITCONC")
  W "</td>",!
  W "<td width=""10%"">"
   W "<img src=""w4bonrndx.png"" "_$$^W4TOUCH_"='Close()'/>"
  W "<td>" 
 W "</tr>",!
 W "<tr><td>&nbsp;</td></tr>"
 Q
 ;
TR(N) ;
 W "<tr >"
  ;;W "<td>"_N_"</td>",!
  N QN S QN=$G(@TMPRKZ@(N)) 
  W "<td>"_$$H2U^%L1FRM($$SHEM(N))_"</td>"
  W "<td>"_QN_"</td>"
 W "</tr>",!
 ;
 W "<tr><td colspan=""3"">"
  W "<hr style=""color:lightgrey;border-style:dotted"">",!
 W "</td></tr>",!
 Q
 ;
 ; 
SHEM(CD) ; 
 I $$KVZRKZ^W4BONNEW Q $G(@$$^W4GL("W4GRC")@(CD))
 Q $$SHEM^W4P(CD) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
