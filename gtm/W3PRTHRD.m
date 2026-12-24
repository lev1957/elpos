W3PRTHRD ; [ 26.09.21 12:42 ] [ 
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<span style=""font-size:"_$$^W3FSZ(14)_";color:brown"" >",!
   W $$^%W1DICT("SHOWMENUPERDAYS")
  W "</span>",!
  W "<br><br>",!
 ;
  W "<table>",!
  D GL
  F I=1:1:7 D
  .W "<tr>"
  .  W "<td>"_$$^%W1DICT("DAY"_I)_"</td>"
  .  W "<td>" D SELMENU(I) W "</td>"
  .W "</tr>",!
  W "</table>",!
  ;
  W "<br><br>",!
  D ^W4SBMBCK
 W "</div>",!
 Q
 ;
SELMENU(I) ;
 N N,GLM,A,C,GL S GLM=$$^W4GL("W3PARM") 
 D GL
 W "<select id=""menu"_I_""">",!
  W "<option value=""0"" "
   I '$G(@GL@(I)) W "selected=""selected"" "
  W ">"_$$^%W1DICT("CHOICEMENU")_"</option>",!
  ;
  S N="" F  S N=$O(@GLM@(N)) Q:N=""  D
  .S A=$G(^(N)) Q:A=""
  .W "<option value="""_N_""" "
  . I N=$G(@GL@(I)) W "selected=""selected"" "
  .W ">"
 .  S C=$$H2U^%L1FRM(A)
 .  W C
  .W "</option>",! 
 W "</select>",! 
 Q
 ;
 ;
SAVE(PRM) ;
 N (JB,PRM)
 D GL K @GL
 F J=1:1:7 D
 .S C=$P(PRM,"~",J)
 .S @GL@(J)=C
 Q 1
 ;
GL ;
 S GL=$$^W4GL("W3PRTHRD")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
