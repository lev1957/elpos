W4WRKENG ; [ 13.08.25 02:36 ] [ 12.08.25 17:41 ] [ 
 N (JB,%ARG,%REM)
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 D ^%W1HD("ABROADWORKERS","",2)
 W "<p>&nbsp;</p>",!
 W "<table id=""Tbl"" cellpadding=""5""cellspacing=""0"" border=""1"" width=""20%"">",!
  W "<tr>"
   W "<th>"_$$^%W1DICT("ABROADWORKERNUMBER")_"</th>"
  W "</tr>",!
  ;
  S N="",I=0 F  S N=$O(@$$^W4GL("W4WRKENG")@(N)) Q:N=""  D
  .S I=I+1
  .W "<tr>"
  .W "<td align=""center"" >"
  . D SELOV(I,N)
  . W "</td>" 
  .W "</tr>",!
  ;
  F I1=I+1:1:20 D
  .W "<tr>"
  .W "<td align=""center"" >"
  . D SELOV(I1,0)
  . W "</td>" 
  .W "</tr>",!
  ;
  W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SELOV(I,N) ;
 N GL S GL=$$^W4GNAME
 W "<select id=""ov"_I_""">",!
 W " <option value=""0"" "
 I '$G(N) W " selected=""selected"" " 
 W ">"_$$^%W1DICT("CHOICEWORKER")_"</option>",!
 ;
 N N1 S N1="" F  S N1=$O(@GL@(N1)) Q:N1=""  I N1?5N D
 .I '$$GET1^W4LEVPR(N1,"PAIL") Q
 .I '$$GET1^W4LEVPR(N1,"MTIP") Q
 .W " <option value="""_N1_""" "
 .I $G(N),N1=N W " selected=""selected"" "
 .W ">"_N1_" "_$$H2U^%L1FRM($$^W4NAME(N1))_"</option>",!
 ;
 W "</select>",! 
 Q
 ;
 ;
SAVE(ST) ;
 K @$$^W4GL("W4WRKENG")
 N I F I=1:1:$L(ST,"~")-1 D
 .S OV=$P(ST,"~",I)
 .I OV,OV?5N S @$$^W4GL("W4WRKENG")@(OV)=""
 Q 1
 
 
 
 
 
 
 
