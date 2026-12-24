W6PRM ; [ 27.07.22 14:40 ] [ 01.04.21 06:51 ] [ 31.03.21 11:23 ] 
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<br><br>",!
 ;
 W "<table width="""_$$WD_"%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("RECEIVERNUMBER")_$$NBSP^%L1FRM(3)
    W "<select id=""mkbl"">"
      W "<option value=""0"">"_$$^%W1DICT("CHOICERECEIVER")_"</option>",!
      S N="" F  S N=$O(@$$^W4GL("NAME")@(N)) Q:N=""  D
      .W "<option value="""_N_""" "
      .I N=$P($G(@$$^W4GL("W6")),"\") W " selected=""selected"" "
      .W ">"_N_" "_$$H2U^%L1FRM($$^W4NAME(N))_"</option>",!
    W "</select>",!
   W "</td>"
   ;
   W "<td>"
    W $$^%W1DICT("GUESTSQN")_$$NBSP^%L1FRM(3)
    W "<select id=""soad"">"
     F I=0,1 D 
     .W "<option value="""_I_""" "
     .I I=$P($G(@$$^W4GL("W6")),"\",2) W " selected=""selected"" "
     .W ">"_I_"</option>",!
    W "</select>",!
   W "</td>"
  W "</tr>",!
 W "</table> ",!
 ;
 W "<br><br>"
 W "<table id=""TblKiosk"" width="""_$$WD_"%"" border=""1"" cellspacing=""0"">",!
 W " <tr>",!
 W "  <th>"_$$^%W1DICT("POSNUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("PORTNUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("POSNAME")_"</th>",!
 W "  <th>"_$$^%W1DICT("TABLENUMBER")_"</th>",!
 W "  <th>"_$$^%W1DICT("DISPLAYDIRECTION")_"</th>",!
 W " </tr>",!
 ;
 S N="" F  S N=$O(@$$^W4PLUK@(N)) Q:N=""  D
 .I $G(@$$^W4DEV@(N))="" Q
 .W " <tr>",!
 .W "  <td align=""center"">"
 .  W N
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
 . W "  <select id=""tblnum"_N_""" >" 
 .  W "<option value=""0"">"_$$^%W1DICT("CHOICETABLE")_"</option>",!
 .  S N1="" F  S N1=$O(@$$^W4GL("LKH")@(N1)) Q:N1=""  Q:N1>900  I N1 D
 .  .W "<option value="""_N1_""" "
 .  .I N1=$$TBLNUM(N) W "selected=""selected"" "
 .  .W ">"_N1_"</option>",!
 . W "  </select>",! 
 .W "  </td>"
 .
 .W "<td>"
 .   W "<select id=""drc"_N_""">"
 .    F I=0,1 D 
 .    .W "<option value="""_I_""" "
 .    .I I=$P($G(@$$^W4GL("W6")@(N)),"\",2) W " selected=""selected"" "
 .    .S DRC="TOWIDTH"
 .    .I I=1 S DRC="TOHEIGHT" 
 .    .W ">"_$$^%W1DICT(DRC)_"</option>",!
 .   W "</select>",!
 .W " </tr>",!
 ;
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
 ;
SUBMIT(PRM) ;
 N (JB,%ARG,%REM,PRM)
 K @$$^W4GL("W6")
 N OV,SD
 S OV=$$DOP^W4NAME($P(PRM,";"))
 S SD=+$P(PRM,";",2)
 S @$$^W4GL("W6")=OV_"\"_SD
 ;
 F I=3:1:$L(PRM,";") D
 .S C=$P(PRM,";",I)
 .S POS=$P(C,"~")
 .S TBLNUM=$P(C,"~",2)
 .S DRC=$P(C,"~",3)
 .I POS,TBLNUM S @$$^W4GL("W6")@(POS)=TBLNUM_"\"_DRC
 Q
 ;
TBLNUM(POS) ;
 Q $P($G(@$$^W4GL("W6")@(POS)),"\")
 ;
WD() ; 
 Q $S($$^W4TABLET=2:60,1:40)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
