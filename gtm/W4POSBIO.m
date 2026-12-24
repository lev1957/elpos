W4POSBIO ; [ 20.04.26 13:22 ] [ 26.03.20 12:51 ] [ 25.03.20 15:33 ] 
 N (JB,%ARG,%REM)
 D ^%W1HD("POSBIOTABLE","",2)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;;W "<span style=""font-size:"_$$^W3FSZ_""">"
 ;; W $$^%W1DICT("POSBIOTABLE")
 ;;W "</span>",!
 ;
 W "<br><br>"
 W "<table id=""TbPosBio"" width=""60%"" border=""1"" cellspacing=""0"">",!
 W " <tr>",!
 W "  <th>"_$$^%W1DICT("POSNUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("PORTNUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("POSNAME")_"</th>",!
 W "  <th>"_$$^%W1DICT("BIODEV")_"</th>",!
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
 . W "<input type=""checkbox"" size=""15"" id=""bio"_N_""" "_$S($$BIO(N):"checked=""checked""",1:"")_">" 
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
SUBMIT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 K @$$^W4GL("W4POSBIO")
 F I=1:1:$L(PRM,";") D
 .S C=$P(PRM,";",I)
 .S POS=$P(C,"~")
 .S BIO=$P(C,"~",2)
 .I POS S @$$^W4GL("W4POSBIO")@(POS)=BIO
 Q
 ;
BIO(POS) ;
 Q +$G(@$$^W4GL("W4POSBIO")@(POS))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
