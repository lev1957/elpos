W4SHVSIS ; [ 11.12.09 18:10 ] [ 10.12.09 22:24 ] [
 N (JB,%ARG,%REM)
 W "<div align=""center"">",!
 W "<br><br><br>",!
 W "<table border=""0"" width=""40%"" style=""padding:10px;padding-left:30px;padding-right:70px;border:ridge 2px"" dir="""_$$^%W1DIR_""">",!
  D LINE
  W "<tr>"
    D ZAPR W $$^%W1DICT("MERCHANTNUMBER")_"</td>" D OTB W $G(@$$^W4PRM@("ASH","MASOF"))_"</td>",!
  W "</tr>",!
  W "<tr>"
    D ZAPR W $$^%W1DICT("USERCODE")_"</td>" D OTB W $G(@$$^W4PRM@("ASH","USERNAME"))_"</td>",!
  W "</tr>",!
  D LINE
  W "<tr>"
    D ZAPR W $$^%W1DICT("OLDPASSWORD")_"</td>" D OTB W $G(@$$^W4PRM@("ASH","PASSWORD"))_"</td>",!
  W "</tr>",!
  W "<tr>"
    D ZAPR W $$^%W1DICT("NEWPASSWORD")_"</td>"
    D OTB W "<input type=""password"" id=""newpassword""  maxlength=""20"" size=""20"" value="""" onClick=""this.select()"" /></td>",!
  W "</tr>",!
  ;
 D LINE
 D LINE
 W "<tr><td>"
  D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")
 W " </td>",!
 W "<td>"
  D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W " </td>",!
 W "</tr>",!
 ;
 D LINE
 W "</table>",!
 W "</div>",!
 Q
 ;
ZAPR W "<td style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;color:brown"">"
 Q
 ;
OTB W "<td style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;color:black"">"
 Q
 ;
LINE ;
 W "<tr><td>&nbsp;</td><td>&nbsp;</td></tr>",!
 Q
