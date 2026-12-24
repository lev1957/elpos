W5SHOPIC(CD) ; [ 30.05.11 12:49 ] [ 21.05.11 11:19 ] [ 17.05.11 14:19 ]
 Q:CD=""
 S PIC=$$PIC^W5HZPRT(CD)
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<table dir="""_$$^%W1DIR_""" width=""100%"" height=""75%"" >",!
  N HG S HG="120px"
  I $$^W4SIMUL S HG="40px"
  W "<tr height="""_HG_""" ><th>"_$$H2U^%L1FRM($$SHEM^W3P(CD))_"</th></tr>",!
  W "<tr>"
   W "<td>"
    W "<img src="""_PIC_""" width=""100%"" height=""100%"" />"
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 W "<br>",!
 W "<br>",!
 ;
 W "<div id=""divbut"">",!
 W "<table>",!
  W "<tr>",!
   W "<td align=""center"">"
     W "<input type=""button"" class=""btnsmall"" id=""Back"" value="""_$$^%W1DICT("BACK")_""" onClick=""Back()"" style=""color:red"" />",!
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 W "</div>",!
 Q
