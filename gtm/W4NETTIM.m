W4NETTIM ; [ 18.09.25 09:55 ] [ 31.07.23 13:00 ] [ 13.01.22 08:33 ] 
 N (JB,%REM,%ARG)
 S MSDR=$G(%ARG("MSDR"))
 I '$G(JB) W "JB NOT DEFINED !",! Q
 I '$G(MSDR) W "MSDR NOT DEFINED !",! Q
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style=""overflow-x:auto"">",! 
  W "<table border=""0"" >",!
   W "<tr>",!
    S N="" F  S N=$O(^|$$^W3MAIN|W3MSDR(MSDR,N)) Q:N=""  I $G(^(N)) D
    .W "<td id=""td"_N_""" style=""cursor:pointer;border:2px solid black;text-align:center"" "
    .W " onClick=""OnClick('"_N_"')"" >"
    .  W N_"<br>&nbsp;"_$$H2U^%L1FRM($$MSD^W3R(N))
    .W "</td>",! 
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
