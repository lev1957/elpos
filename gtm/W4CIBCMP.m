W4CIBCMP ; [ 07.04.13 12:53 ] [
 N (JB,%ARG,%REM)
 W "<div align=""center"">",!
 W "<span style=""font-size:14pt"">"_$$^%W1DICT("CIBCOMPANYLIST")_"</span>",!
 W "<table dir="""_$$^%W1DIR_""" border=""0"" width=""50%"">",!
 S N="" F  S N=$O(@$$^WCCMP@(N)) Q:N=""  D
 .S A=$G(^(N)) Q:N=""
 .W "<tr>"
 . W "<td>"_N_"</td>"
 . W "<td>"_$$H2U^%L1FRM(A)_"</td>"
 .W "</tr>"
 W "</table>",!
 W "</div>",!
 Q
