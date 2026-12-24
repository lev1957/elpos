W3SHOWDR(PAR) ; [ 23.01.14 18:32 ] [
 N (JB,%ARG,%REM,PAR)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" "
 W " style=""position:absolute;top:0px;left:0px;width:100%;height:100%;background-color:lightyellow"" "
 W ">",!
 W "<br>",!
 W "<span style=""color:green;font-size:"_$$^W3FSZ_";"_$$FONTFM^W3CSS_""">"
  W PAR_" "_$$H2U^%L1FRM($$SHEM^W4P(PAR))
 W "</span>",!
 W "<br><br>",!
 ;
 W "<table width=""80%"">",!
 S N="" F  S N=$O(@$$^W4GL("P1EZI")@(PAR,N)) Q:N=""  D
 .W "<tr>"
 . W "<td>"_N_"</td>"
 . W "<td>"_$$H2U^%L1FRM($$SHEM^W4P(N))_"</td>"
 . W "<td>"_$J($$MH^W4P(PAR),2,2)_"</td>"
 .W "</tr>",!
 W "</table>",!
 ;
 W "<br>",!
 W "<input type=""button"" value="""_$$^%W1DICT("CLOSE")_""" "
 W " onClick=""Back()"" style=""color:red"" />",!
 W "</div>",!
 Q
