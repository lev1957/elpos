W1SCRGNP ; [ 24.02.26 11:19 ] [ 
 N (JB,%ARG,%REM,NOM,SUG)
 S SCR=$$GETP^%W1PRM("SCR")
 ;
 I SCR="" D  Q
 .W "<p style=""align:center;font-size:"_$$^W3FSZ(14)_""">",!
 . W "SCREEN NOT DEFINED !" 
 .W "</p>",!
 ;
 W "<div align=""center"" dir=""LTR"">",!
 W " <p style=""text-align:center;color:green;font-size:"_$$^W3FSZ(14)_""">"
  W $$^%W1DICT("GENERAL G-PARAMETERS")
 W " </p>"
 W " <p></p>",!
 ;
 W "<table border=""1"" "
  W "cellspacing=""0"" cellpadding=""3"" >"
  ;
  W "<tr>"
  W " <td>"
   W "GLOBAL"
  W " </td>"
   N GLOB S GLOB=$$GLOB
  W " <td>"
   W "<input dir=""LTR"" type=""text"" size=""40"" id=""GLOB"" value="""_GLOB_"""/>"
  W " </td>"
  W "</tr>",!
  ;
  W "<tr>"
  W " <td>"
   W "DELIMETER"
  W " </td>"
  W " <td>"
   W "<input type=""text"" dir=""LTR"" size=""1"" id=""DLM"" value="""_$$DLM_"""/>"
  W " </td>"
  W "</tr>",!
  ;
 W "</table>",!
 ;
 W "<br>",!
 W "<div id=""divbut"">",!
 W "<table>",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,70")
   W "</td>"
  W "</tr>",! 
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SUBMIT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 Q
 ;
 ;
GLOB(NOM)
 N GLOB S GLOB=$G(@$$GL@(SCR,"G","REF"))
 Q GLOB
 ;
DLM() 
 N DLM S DLM=$G(@$$GL@(SCR,"G","RZD"))
 Q DLM
 ;
GL() ;
 Q $$^W4GL("SCR")
 ;
 ;
SAVE(PRM) ;
 N (JB,PRM)
 S SCR=$$GETP^%W1PRM("SCR") I SCR="" Q "SCREEN NOT DEFINED !"
 ;
 D PRS^%L1FRM(PRM,"GLOB<<>>DLM","<<>>")
 I GLOB="" Q "GLOBAL NAME IS NOT DEFINED !"
 ;
 S @$$GL@(SCR,"G","REF")=GLOB
 S @$$GL@(SCR,"G","RZD")=DLM
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
