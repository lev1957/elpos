W4TBZAG ; [ 21.12.18 15:39 ] [ 14.11.18 11:26 ] [ 
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
  W "<table width=""50%"">",! 
   W "<tr>",!
    W " <td width=""90%""></td>",!
     W "<td><img src=""w3save.jpg"" name=""save"" id=""saveid"" style=""pointer:cursor"" alt="""_$$^%W1DICT("SAVE")_""" onClick=""Save()"" /></td>",!
     W "<td><img src=""w3close.jpg"" name=""back"" id=""backid"" style=""pointer:cursor"" alt="""_$$^%W1DICT("BACK")_""" onClick=""Back()"" /></td>",!
   W "</tr>",! 
  W "</table>",!
  ;
  W "<span style=""font-size:"_$$^W3FSZ(16)_""" >"
    W $$^%W1DICT("ZAGTABLE")
  W "</span>",!
  W "<br><br>",!
  ;
  W "<table id=""TblZag"" width=""50%"" border=""1"" "
    W "cellspacing=""0"" cellpadding=""0"" ",!
  W ">"
   W "<tr>"
    W "<th>"_$$^%W1DICT("POSNUMBER")_"</th>"
    W "<th>"_$$^%W1DICT("POSNAME")_"</th>"
    W "<th>"_$$^%W1DICT("ZAGNUMBER")_"</th>" 
   W "</tr>",!
   ;
   S GL=$$^W4GL("PLUK")
   ;
   S N="" F I=1:1 S N=$O(@GL@(N)) Q:N=""  S A=$G(^(N)) D
   .W "<tr>"
   . W "<td id=""pos"_I_""" align=""center"" >"
   .  W N
   . W "</td>"
   .
   . W "<td align=""center"" >"
   .  W $$H2U^%L1FRM(A)
   . W "</td>"
   .
   . W "<td align=""center"" >"
   .  W "<select id=""zag"_I_""" >",!
   .  W "<option value=""0"" >"_$$^%W1DICT("CHOICEZAG")_"</option>",!
   .  S N1="" F  S N1=$O(@$$^W4DEV@(N1)) Q:N1=""  S B=$G(^(N1)) D
   .  .W "<option value="""_N1_""" "
   .  .I +$G(@$$^W4GL("W4ZAG")@(N1))=+N W " selected=""selected"" "
   .  .W ">"
   .  .W "<b>"_N1_"</b>"_$$NBSP^%L1FRM(5)_B
   .  W "</select>",!
   . W "</td>"
   .W "</tr>"
   ;
   W "</table>",!
  W "</div>",!
 Q
 ;
 ;
SAVE(PRM) ;
 N POS,ZAG
 S POS=$P(PRM,";") I 'POS Q "NOPOS"
 S ZAG=$P(PRM,";",2) I 'ZAG Q "NOZAG"
 S @$$^W4GL("W4ZAG")@(ZAG)=POS
 Q 1
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
