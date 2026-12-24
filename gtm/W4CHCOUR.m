W4CHCOUR ; [ 27.03.25 15:36 ] [ 29.12.16 14:49 ] [ 
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style=""font-size:"_$$^W3FSZ(21)_""">",!
 W "<span style=""font-size:"_$$^W3FSZ(21)_";COLOR:BROWN"">"_$$^%W1DICT("CHOICECOURIER")_"</span>",!
 W "<br><br>"
 W "<table>"
 W "<tr>"
  W "<td>"
  W " <select id=""psl"" style=""font-size:"_$$^W3FSZ(18)_""">",!
  W " <option value=""0"" "
  W " >",!
   W $$^%W1DICT("CHOICECOURIER")
  W " </option>",!
  ;
  N N S N="" F  S N=$O(@$$^W4GL("P1SL")@(N)) Q:N=""  I N<9999 D
  .N A S A=$G(^(N))
  .I $$NOPRES(N) Q
  .W " <option value="""_N_""" "
  .I N=$$PSL^W4HZMST(%ARG("ORD")) W " selected=""selected"" "
  .W " >",!
  . W $$H2U^%L1FRM(A)
  .W " </option>",!
  W " </select>",!
  W "</td>"
 W "</tr>",!
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 ;
 W "<tr>"
  W "<td>"
   W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" "
   W " onClick=""Submit()"" style=""color:green;width:100%;font-size:"_$$^W3FSZ(18)_""" >"
  W "</td>"
 W "</tr>"
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 ;
 W "<tr>"
  W "<td>"
   W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" "
   W " onClick=""Back()"" style=""color:red;width:100%;font-size:"_$$^W3FSZ(18)_""" >"
  W "</td>"
 W "</tr>"
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
NOPRES(PSL)
 Q $$NOPRES^W4DLVORD(PSL)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
