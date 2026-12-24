W4QUEYOM ; [ 16.12.23 06:10 ] [ 
 N (JB,%ARG,%REM)
 S DZ=$$^W4DZ
 W "<p></p>",! 
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
  W "<table border=""1"" cellpadding=""10"" cellspacing=""1"" "
   W " style=""font-size:"_$$^W3FSZ(22)_""" "
  W ">",!
  S N="" F  S N=%O(@$$^W4REF@(DZ,N)) Q:N=""  S MSPYOM=$G(^(N))  I MSPYOM D
  .I $G(@$$^W4GL("W4ORDRDY")@(DZ,N)) Q
  .W "<tr>"
  . W "<td>"_MSPYOM_"</td>"
  . 
  . S HD=$G(@$$^W4ORD@(N))
  . S DATCB=$$DATCB^W4HZMST(N) 
  . S SHAA=$P(DATCB,"  ",2)
  . W "<td>"_SHAA_"</td>"
  .
  . W "<td>"
  .  W "<button "
  .   W " style=""font-size:"_$$^W3FSZ(18)_";padding:8px"" "
  .   W $$^W4TOUCH_"=""ClickReady('"_N_"')"" "
  .  W ">" 
  .    W $$^%W1DICT("READY")
  .  W "</button>",!
  . W "</td>"
  .W "</tr>",! 
  W "</table>",!
 W "</div>",!
 Q
 
 
