W6BT ; [ 31.10.23 14:28 ] [ 18.10.23 08:03 ] [ 17.10.23 12:53 ] 
 N (JB,%ARG,%REM)
 S DIR=$$^%W1DIR
 W "<hr>",! 
 W "<p></p>",!
 W "<table dir="""_DIR_""" width=""100%"" border=""0"" "
 W ">",!
  W "<tr >",! 
   W "<td width=""55%"">&nbsp;</td>"  
   W "<td width=""20%"">" 
    D BTN("DELETEORDER","CancelOrd()","white<>red")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td align=""left"">" 
    I $D(@$$^W4TMPORD@(1)) D
    .D BTN("SHOWANDPAYORD","TermOrd()","darkgreen<>white")
   W "</td>"
  W "</tr>",! 
 W "</table>",!
 Q
 ;
 ;
BTN(TXT,PROC,COLOR) ;
 W "<button class='btnrnd' "
  I $G(COLOR)'="" D
  .W "style=""",! 
  . W "background-color:"_$P(COLOR,"<>")_";",!
  . W "color:"_$P(COLOR,"<>",2)_";",!
  . W "font-family:sans-serif"_";",!
  . W "height:50px;",!
  . W "padding:9px",!
  .W """ ",!
  W "onClick='"_PROC_"'" 
 W ">"
  W $$^%W1DICT(TXT)
 W "</button>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
