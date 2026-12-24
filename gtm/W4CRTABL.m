W4CRTABL ; [ 09.10.14 11:04 ] [ 09.04.13 15:19 ] [ 24.05.10 11:59 ]
 N (JB,%ARG,%REM)
 W "<div align=""center"">",!
 W "<br><br><br>",!
 W "<table border=""0"" style=""padding:10px;border:ridge 2px"" dir="""_$$^%W1DIR_""">",!
  W "<tr>"
    W "  <td>" W $$^%W1DICT("KINDOFTABLE") W "&nbsp;"
     W "<select id=""sugs"">"
      S N="" F  S N=$O(@$$^W4GL("SUGS")@(N)) Q:N=""  D
      .S A=$G(^(N))
      .W "<option value="""_N_""" >"_N_" "_$$H2U^%L1FRM(A)_"</option>",!
     W "</select>",!
    W "  </td>",!
    ;
    W "  <td>"_$$^%W1DICT("FROMTABLE")_" "
     W "  <input type=""text"" maxlength=""3"" size=""3"" id=""fromtbl"">"
    W "</td>",!
    ;
    W "  <td>"_$$^%W1DICT("TOTABLE")_" ",!
     W "&nbsp;<input type=""text"" maxlength=""3"" size=""3"" id=""totbl"">"
    W "  </td>",!
    ;
  W "</tr>",!
  ;
  D LINE
  ;
  W "<tr>",!
   W "<td colspan=""3"">"
    W "<table width=""100%"">"
     W "<tr>"
      W " <td align=""center"">",!
       D ROUNDBUT^%W1JS("create",$$^%W1DICT("SHOWEXISTTABLES"),"ShowExistTables()","color:blue","wh,22")
      W "  </td>",!
      W " <td align=""center"">",!
       D ROUNDBUT^%W1JS("create",$$^%W1DICT("CREATENEWTABLES"),"CreateTables()","color:green","wh,22")
      W "  </td>",!
      W " <td>",!
       D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
      W " </td>",!
     W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
  ;
  D LINE
 W "</table>",!
 W "<br><br><br>",!
 ;
 I $G(%ARG("TOTBL")) D
 .W "<table dir="""_$$^%W1DIR_""">",!
 .
 .K @$$^W4MAIN("VRMPROT")
 .N BG S BG=$G(%ARG("FROMTBL")) I BG<1 S BG=1
 .N FIN S FIN=$G(%ARG("TOTBL"))
 .F I=BG:1:FIN D
 ..I $D(@$$^W4GL("LKH")@(I)) D  Q
 ...;;S @$$^W4MAIN("VRMPROT")@(I)="EXIST"
 ... W "<tr><td style=""color:red"" >"_$$^%W1DICT("TABLEEXIST",I)_"</td></tr>",!
 ..S @$$^W4GL("LKH")@(I)=I_" ogley"
 ..S $P(@$$^W4GL("LKH")@(I,2),"*",5)=$G(%ARG("SUGS"))
 ..;;S @$$^W4MAIN("VRMPROT")@(I)="NEW"
 .. W "<tr><td style=""color:green"">"_$$^%W1DICT("TABLECREATED",I)_"</td></tr>",!
 .
 .W "</table>",!
 .
 W "</div>",!
 Q
 ;
LINE ;
 W "<tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>",!
 Q
