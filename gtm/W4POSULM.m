W4POSULM ; [ 20.04.26 13:31 ] [ 27.07.22 10:33 ] [ 25.02.20 06:02 ] 
 N (JB,%ARG,%REM)
 D ^%W1HD("POSULMTABLE","",2)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;;W "<span style=""font-size:"_$$^W3FSZ_""">"
 ;; W $$^%W1DICT("POSULMTABLE")
 ;;W "</span>",!
 ;
 W "<br><br>"
 W "<table id=""TbPosUlm"" width="""_$S($$^W4TABLET=2:90,1:60)_"%"" border=""1"" cellspacing=""0"">",!
 W " <tr>",!
 W "  <th>"_$$^%W1DICT("POSNUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("PORTNUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("POSNAME")_"</th>",!
 W "  <th>"_$$^%W1DICT("ULAM")_"</th>",!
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
 .  W "<option value=""0"">0 "_$$^%W1DICT("ALLULAMS")_"</option>",!
 .  S N1=0 F  S N1=$O(@$$^W4GL("W4ULAM")@(N1)) Q:N1=""  D
 ..  W "<option value="""_N1_""" "
 ..  I N1=$G(@$$^W4GL("W4POSULM")@(N)) W " selected=""selected"" "
 ..  W ">"_N1_" "_$$H2U^%L1FRM($$ULAMNAME(N1))_"</option>",!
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
ULAMNAME(ULAM) ;
 Q $P($G(@$$^W4GL("W4ULAM")@(ULAM)),";",6)
 ;
SUBMIT(PRM) ;
 N I,C
 K @$$^W4GL("W4POSULM")
 F I=1:1:$L(PRM,"~") D
 .S C=$P(PRM,"~",I)
 .S POS=$P(C,";")
 .S ULAM=$P(C,";",2)
 .I POS'="",ULAM'="" S @$$^W4GL("W4POSULM")@(POS)=ULAM
 Q
 
 
 
 
 
 
 
