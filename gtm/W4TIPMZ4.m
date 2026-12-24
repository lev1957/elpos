W4TIPMZ4(MLZ) ; [ 22.09.17 09:10 ] [ 
 N (JB,%ARG,MLZ)
 S LDZ=$$^W4FZ
 S P1DZ=$$^W4DZ
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 D CLOSE
 W "<br><br>",!
 W "<span style=""font-size:"_$$^W3FSZ(14)_""">"
  W $$H2U^%L1FRM($$^W4NAME(MLZ))
 W "</span>",!
 W "<br><br>",!
 W "<table width=""50%"">",!
  W "<tr>"
   W "<th>"_$$^%W1DICT("TIME")_"</th>"
   W "<th>"_$$^%W1DICT("TIPMZ")_"</th>"
  W "</tr>",!
  ;
  S GLTIPMZ=$$^W4GL("TIPMZ")_"("""_P1DZ_"^"_LDZ_""","""_MLZ_""")"
  S N="" F  S N=$O(@GLTIPMZ@(N)) Q:N=""  D
  .S A=$G(^(N))
  .W "<tr align=""center"" >"
  . W "<td>"_$P(A,"\",2)_"</td>"
  . W "<td>"_$J($P(A,"\"),2,2)_"</td>"
  .W "</tr>",!
  ;
 W "</table>",!
 W "<br><br>"
 D CLOSE
 Q
 ;
CLOSE ;
 D ^W4BTN("CLOSE","Close()","red")
 Q
 
 
 
 
