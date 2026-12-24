W4SHOPIC(NOM) ; [ 01.05.11 11:16 ] [ 30.04.11 18:44 ] [
 S PIC=$$PICDOC^W4SPHBY(NOM)
 S PIC=$P(PIC,"~",2) Q:PIC=""
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr><th>"_$$^%W1DICT("INVOICE")_" "_NOM_"</th></tr>",!
  W "<tr>"
   W "<td>"
    W "<img src="""_PIC_""" />"
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 W "<br>",!
 W "<div id=""divbut"">",!
 W "<table>",!
  W "<tr>",!
   W "<td align=""center"">"
     D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:black",",,,100")
   W "</td>",!
   W "<td width=""10%"">&nbsp;</td>",!
   W "<td align=""center"">"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 W "</div>",!
 Q
