W4CHHZMS ; [ 22.01.24 10:07 ] [ 27.12.23 10:08 ] [ 17.12.23 12:53 ] 
 N (JB,%ARG,%REM)
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
  F I=1:1:2 W "<br>",! 
  ; 
  W "<div dir="""_$$^%W1DIR_""" style=""height:80%;width:50%;overflow-y:auto"">",!
  W "<table dir="""_$$^%W1DIR_""" id=""hzmmsk"" cellpadding=""8"" cellspacing=""0"" border=""1"" "
    W "style=""background-color:white;font-size:"_$$^W3FSZ(22)_";width:100%;height:100%"" "
  W ">",!
   W "<tr height=""10%"" >"
    W "<th width=""50%"" >"
     W $$^%W1DICT("HZMMSK")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("SUM")
    W "</th>"
   W "</tr>",!
   ;
   S GLREF=$$GLREF^W4POSMSK
   S DZ=$$^W4DZ
   ;
   S K=0
   S N="" F  S N=$O(@GLREF@(DZ,N)) Q:N=""  D
   .S A=$G(^(N))
   .I $$HZKUP(A) Q
   .I $D(@$$^W4TMPORD@("HZMSK",N)) Q
   .I $D(@$$^W4GL("W4TMP")@(N,"ZMANI")) Q
   .I $D(@$$^W4GL("W4TMP")@(N,"DEL")) Q
   .
   .W "<tr "_$$^W4TOUCH_"=""Click('"_N_"')"" >"
   . S K=K+1
   . W "<td id=""hzmsk"_N_""" style=""text-align:center;cursor:pointer"" " 
   .
   . W ">"
   .  W N
   . W "</td>",!
   .
   . W "<td style=""color:darkgreen"">"  
   .  W $J($$SUM(A),2,2)
   . W "</td>"
   .W "</tr>",!
  ;
  I K<5 F I=K+1:1:5 W "<tr><td>&nbsp;</td><td>&nbsp;</td></tr>",!
  ;;I K=0 W "<tr><td colspan=""2"">&nbsp;</td></tr>",! 
  W "</table>",!
 W "</div>",!
  ;
  F I=1:1:2 W "<br>",! 
  
  D ^W4BCK 
 Q
 ;
 ;
HZKUP(A) Q $P(A,"\",5)
 ;
SUM(A) Q $P(A,"\",3)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
