W4POSPRN ; [ 06.04.20 05:13 ] [ 25.02.20 06:02 ] [ 24.05.18 12:33 ] 
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<span style=""font-size:"_$$^W3FSZ_""">"
  W $$^%W1DICT("POSPRNTABLE")
 W "</span>",!
 ;
 W "<br><br>"
 W "<table id=""TbPosPrn"" width=""60%"" border=""1"" cellspacing=""0"">",!
 W " <tr>",!
 W "  <th>"_$$^%W1DICT("POSNUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("PORTNUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("POSNAME")_"</th>",!
 W "  <th>"_$$^%W1DICT("PRINTERID")_"</th>",!
 W " </tr>",!
 ;
 S N="" F  S N=$O(@$$^W4PLUK@(N)) Q:N=""  D
 .I $G(@$$^W4DEV@(N))="" Q
 .W " <tr>",!
 .W "  <td align=""center"">"
 .W N
 .W "  </td>"
 .
 .W "  <td>"
 . W " &nbsp;"_$G(@$$^W4DEV@(N))
 .W "  </td>"
 .
 .W "  <td>"
 . S RKV=$$H2U^%L1FRM($G(@$$^W4PLUK@(N)))
 . W " &nbsp;"_RKV
 .W "  </td>",!
 .
 .W "  <td align=""center"">"
 . W "<select id=""ulam"_N_""">",!
 .  W "<option value=""0"">0 "_$$^%W1DICT("CHOICEPRINTER")_"</option>",!
 .  S N1=0 F  S N1=$O(@$$^W4PRM@("MDP",N1)) Q:N1=""  D
 ..  W "<option value="""_N1_""" "
 ..  I N1=$G(@$$^W4GL("W4POSPRN")@(N)) W " selected=""selected"" "
 ..  W ">"_N1_" "_$$H2U^%L1FRM($$PRNNAME(N1))_"</option>",!
 . W "</select>",!
 .W "  </td>"
 .W " </tr>",!
 W "</table>",!
 ;
 W "<br>",!
 ;
 W "<div id=""divbut"">",!
  W "<table>",!
   W "<tr>",!
    W " <td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
    W "</td>"
    W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
    W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 ;
PRNNAME(PRN) ;
 Q $P($G(@$$^W4PRM@("MDP",PRN)),"\",4)
 ;
SUBMIT(PRM) ;
 N I,C
 K @$$^W4GL("W4POSPRN")
 F I=1:1:$L(PRM,"~") D
 .S C=$P(PRM,"~",I)
 .S POS=$P(C,";")
 .S PRN=$P(C,";",2)
 .I POS'="",PRN'="" S @$$^W4GL("W4POSPRN")@(POS)=PRN
 Q
 
 
 
 
 
 
