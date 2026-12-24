W4TIPAH ; [ 28.02.14 16:17 ] [
 N (JB,%ARG,%REM)
 W "<div align=""center"" >",!
 W "<table>"
  F I=1:1:3 D TR(I)
 W "</table>"
 D BUTTONS
 W "</div>",!
 Q
 ;
TR(I) ;
 W "<tr>"
  W "<td>"
   W $$^%W1DICT("TIPAH",I)
  W "</td>"
  W "<td>"
   W "<input id=""tipah"_I_""" type=""text"" value="""_$$VL(I)_""" maxlength=""5"" size=""3"" />"
  W "</td>"
 W "</tr>",!
 Q
 ;
VL(I) ;
 Q $G(@$$^W4GL("W4TIPAH")@(I))
 ;
BUTTONS ;
 W "<table>",!
  W "  <td align=""center"">",!
   D ROUNDBUT^%W1JS("sbmid",$$^%W1DICT("SUBMIT"),"Sbm()","color:green","wh,22")
  W "  </td>",!
  ;
  W "  <td align=""center"">",!
   D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
  W "  </td>",!
 W "</table>",!
 Q
 ;
SBM(PRM) ;
 N I,K S K=0
 K @$$^W4GL("W4TIPAH")
 F I=1:1:$L(PRM,";") D
 .S VL=$P(PRM,";",I) Q:'VL
 .S K=K+1
 .S @$$^W4GL("TIPAH")=VL
 Q
