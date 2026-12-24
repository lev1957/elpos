W4PRNLST ; [ 14.11.21 15:02 ] [ 01.09.13 11:36 ] [ 15.08.13 15:30 ] [
 W "<br>",!
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" align=""center"">",!
 D KOT
 ;
 N A,N S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D
 .W "<tr>"
 .S A=$G(^(N))
 .W "<td style=""color:brown;font-weight:bold"">"_N_"</td> "
 .W "<td>"_$$H2U^%L1FRM($P(A,"\",4))_"</td>"
 .W "<td style=""color:grey"">"
 . W "[ "_$P(A,"\",3)_" ]"
 .W "</td>"
 .W "</tr>",!
 W "</table>",!
 Q
 ;
KOT ;
 Q
 W "<tr>"
  W "<th>"_$$^%W1DICT("PRINTERNUMBER")_"</th>",!
 W "</tr>",!
 W "<tr>"
  W "<th>"_$$^%W1DICT("PRINTERNAME")_"</th>",!
 W "</tr>",!
 W "<tr>"
  W "<th>"_$$^%W1DICT("PORTNUMBER")_"</th>",!
 W "</tr>",!
 Q
 ;
 ;
DEV ;
 N DEV S DEV=$$^W4DEV
 W "<br>",!
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" align=""center"">",!
 ;
 N A,N S N="" F  S N=$O(@DEV@(N)) Q:N=""  D
 .W "<tr style=""cursor:pointer"" id=""tr"_N_""" "
 .W " onClick=""ClickPrn('"_N_"')"" "
 .W ">"
 .S A=$G(^(N))
 .W "<td style=""color:brown;font-weight:bold"">"_N_"</td> "
 .W "<td id=""td"_N_""" "
 .W " onMouseOver=""LightLine('"_N_"')"" "
 .W " onMouseOut=""NormalLine('"_N_"')"" "
 .W ">"_A_"</td>"
 .W "</tr>",!
 W "</table>",!
 Q
 
