W3HZGLKH ; [ 28.06.22 09:50 ] [ 19.06.22 09:16 ] [ 27.06.19 06:57 ] 
  W "<table dir="_$$^%W1DIR_" padding=""1px"" border=""0"" "
  W " width=""100%"" style=""font-size:"_$$^W3FSZ(12)
  W ";color:black;font-weight:bold;"_$$FONTFM^W3CSS_""" >",!
   W "<tr>"
     W "<td>"_$$^%W1DICT("CUSTGROUP")_"</td>"
     W "<td>" D GROUPS^W4LHB W "</td>"
     ;
     I $$^W4TABLET=2 W "</tr>",!,"<tr>"
     ;
     W "<td>"_$$^%W1DICT("MELKH")_"</td>"
     W "<td>"
      W "<input type=""text"" size=""10"" maxlength=""12"" id=""melkh"" >"
     W "</td>"
     W "<td>"_$$^%W1DICT("ADLKH")_"</td>"
     W "<td>"
      W "<input type=""text"" size=""10"" maxlength=""12"" id=""adlkh"" >"
     W "</td>"
     ;
     I $$^W4TABLET=2 W "</tr>",!,"<tr>"
     ;
     W "<td>"_$$^%W1DICT("CUSTOMNAME")_"</td>"
     ;
     W "<td>"
      W "<input type=""text"" size=""16"" maxlength=""22"" id=""lkhname"" >"
     W "</td>"
     ;
     I '$$^W4LKH,'$G(%ARG("W4LKHED")) D
      .W "<td>"_$$^%W1DICT("COMPANYNAME")_"</td>"
      .W "<td>" D SELCOMP^W3HZGLK W "</td>"
     ;
   W "</tr>",!
   ; 
   I $$^W4TABLET=2 W "<tr><td>&nbsp;</td></tr>",!
   ;
   W "<tr>",!
      W "<td>"_$$^%W1DICT("CITY")_"</td>"
      W "<td>" D SELCITY^W3HZGLK W "</td>"
      W "<td>"_$$^%W1DICT("TEL")_"</td>"
      W "<td><input type=""text"" size=""10"" maxlength=""12"" id=""tel"" >"
      ;
      I '$G(%ARG("W4LKHED")) D
      . I $$^W4TABLET=2 W "</tr>",!,"<tr></tr><td>&nbsp;</td><tr>"
      . W "<td>"_$$^%W1DICT("TZ")_"</td>"
      . W "<td><input type=""text"" size=""10"" maxlength=""9"" id=""tz"" >"
      W "</td>"
   W "</tr>",!
   ;
   W "<tr><td colspan=""12""><hr></td></tr>",!
   W "<tr><td colspan=""6"" align=""center"" >"
    W $$^%W1DICT("VALIDCUSTOMERS")_"&nbsp;"
    W "<input type=""radio"" name=""valid"" "
     W $S(+$G(%ARG("KIND"))=0:" checked=""checked"" ",1:"")
    W ">"
    W $$^%W1DICT("NOVALIDCUSTOMERS")_"&nbsp;"
    W "<input type=""radio"" name=""valid"" "
     W $S($G(%ARG("KIND"))=1:" checked=""checked"" ",1:"")
    W ">"
    W $$^%W1DICT("ALL")_"&nbsp;"
     W "<input type=""radio"" name=""valid"" "
      W $S(+$G(%ARG("KIND"))=2:" checked=""checked"" ",1:"")
     W ">"
   W "</td>",!
   ;
   W "<td colspan=""6"">"
    W $$^%W1DICT("CREDITCUSTOMERSONLY")_"&nbsp;"
     W "<input type=""checkbox"" id=""credonly"" "
      I $$CSR^W4DLVCSR W " checked=""checked"" "
     W ">"
   W "</td>",!
 W "</table>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
