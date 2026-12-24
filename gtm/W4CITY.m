W4CITY ; [ 08.07.19 07:47 ] [ 17.10.18 12:56 ] [ 26.03.17 10:36 ] 
 N GL,A,I,N S GL=$$GLCITY,I=0
 W "<div id=""divcity"" dir="""_$$^%W1DIR_""" "
  W "class=""ifr"" style=""overflow:auto"" ",!
 W ">",!
 W "<br>",!
 ;
 W "<table id=""tblcity"" dir="""_$$^%W1DIR_""">",!
  W "<tr><td style=""color:red;cursor:pointer"" onClick=""CloseCity()"" >"
   W $$^%W1DICT("CLOSE")
  W "</td></tr>",!
  ;
  S N="" F  S N=$O(@GL@(N)) Q:N=""  D
  .S A=$G(^(N))
  .S I=I+1
  .W "<tr id=""ctr"_I_""" style=""cursor:pointer"" >"
  . W "<td id=""ct"_I_""" onClick=""ClickTblCity('"_I_"')"" >"
  .  W $$H2U^%L1FRM(A)
  . W "</td>",!
  .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
GLCITY(STAM) ;
 Q $$^W4GL("P1IR")
 
