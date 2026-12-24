W4MAILLS ; [ 01.06.23 12:46 ] [ 30.05.23 05:02 ] [ 29.05.23 17:07 ] 
 N (JB,%ARG,%REM)
 W "<style>",!
 W "td { font-weight:bold }",! 
 W "</style>",!
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
  W "<p>&nbsp;</p>",!  
  W "<table>",! 
   W "<tr>"
    W "<td colspan=""3"">"
     W $$^%W1DICT("EMAIL")_$$NBSP^%L1FRM(3)
     W "<input id=""mailtx"" size=""55"">"
    W "</td>" 
   W "</tr>",!
   S GL=$G(%ARG("GL")) I GL="" G ETB
   S GL=$$^W4GL(GL) 
   W "<tr>"
    W "<td colspan=""2"" width=""93%"" "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("CHOICEALL")_"</td>",! 
    W "<td width=""7%"">"
     W "<input type=""checkbox"" "
     W " id=""chkall"" onClick=""ChkAll()"" />"
    W "</td> "
   W "</tr>" 
   ;
   S N="" F  S N=$O(@GL@(N)) Q:N=""  D 
   .S A=$G(^(N))
   .W "<tr>"
   . W "<td wifth=""30%"">"_$$H2U^%L1FRM($$^W4NAME(N))_"</td>"
   . S EMAIL=$P(A,"\",2)
   . W "<td width=""63%"" id=""mail"_N_""">"_EMAIL_"</td>"
   . W "<td width=""7%"">"
   .  W "<input type=""checkbox"" "
   .  W " name=""chk"" id=""chk"_N_""" />"
   . W "</td> "
  .W "</tr>",!
ETB W "</table>",!
  W "<p>&nbsp;</p>",!
  D ^W4SBMBCK("Send()","SEND")
  W "</div>",! 
  Q
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
