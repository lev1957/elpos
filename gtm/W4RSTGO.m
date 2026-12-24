W4RSTGO ; [ 06.03.19 10:53 ] [ 27.02.19 03:44 ] [ 26.02.19 09:55 ] 
 N (JB,ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<table id=""Tbl"" width=""50%"" >"
   W "<tr>"
    W "<th>"_$$^%W1DICT("GROUPS")_"</th>"
    W "<th>"_$$^%W1DICT("RSTGODEPS")_"</th>"
   W "</tr>",!
   ;
   S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
   .S A=$G(^(N))
   .W "<tr id=""tr"_N_""">"
   . W "<td>"_N_" "_$$H2U^%L1FRM(A)_"</td>"
   . W "<td>"
   .  W "<select id=""dep"_N_""" onChange=""SetChn()"">"
   .   W "<option value="""">"_$$^%W1DICT("CHOICEDATA")_"</option>",!
   .   S N1="" F  S N1=$O(@$$^W4GL("W4RSTGO")@(N1)) Q:N1=""  D
   .   .S A1=$G(^(N1))
   .   .W "<option value="""_N1_""" "
   .   .I $G(@$$^W4GL("PARSUG")@(N,"RSTGO"))=N1 W " selected=""selected"" "
   .   .W " >"_A1_"</option>",! 
   .  W "</select>",!
   .W "</tr>",!
   W "</table>",!
  W "</div>",!
  Q
  ;
SAVE(PRM) ;
 N I,COUPLE,IND,VL 
 F I=1:1:$L(PRM,";") D
 .S COUPLE=$P(PRM,";",I)
 .S IND=$P(COUPLE,":") Q:'IND
 .S VL=$P(COUPLE,":",2)
 .S @$$^W4GL("PARSUG")@(IND,"RSTGO")=VL
 Q 1
 
 
 
 
 
 
