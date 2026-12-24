W4FNDSET ; [ 27.03.23 12:14 ] [ 26.03.23 13:23 ] [ 
 N (JB,%ARG,%REM)
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 I $G(%ARG("SET")) D SHOWSET(%ARG("SET")) G BCK
 ;
 S GL=$$^W4GL("P1SET")
 W "<p style=""font-size:"_$$^W3FSZ(14)_""">"
  W $$^%W1DICT("ITEMSSETLIST")
 W "</p>",!
 W "<p></p>",!
 ;
 S ID=$G(%ARG("ID")) Q:ID=""
 ;
 W "<table id=""TblSet"" cellpadding=""5"" >",!
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S A=$G(^(N)) Q:A=""
 .W "<tr>"
 . W "<td style=""cursor:pointer;width:85%"" onClick=""ClickSet('"_N_"','"_ID_"')"" >"_$$H2U^%L1FRM(A)_"</td>",!
 . W "<td><button onClick=""ShowSet('"_N_"')"">"_$$^%W1DICT("SHOW")_"</button></td>",!
 .W "</tr>",!
 W "</table>",!
BCK ; 
 W "<p>&nbsp;</p>",!
 S W4BCK("SZ")=12
 D ^W4BCK
 W "</div>",!
 Q
 ;
SHOWSET(SET) ;
 N N,GL,NM,MH,A
 W "<p style=""font-size:"_$$^W3FSZ(14)_";color:red"">"
  W $$H2U^%L1FRM($G(@$$^W4GL("P1SET")@(SET)))
 W "</p>",!
 W "<p></p>",!
 S GL=$$^W4GL("P1SET")_"("""_SET_""")"
 ;
 W "<table id=""TblPrt"" cellpadding=""5"" >",!
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S NM=$$SHEM^W4P(N)
 .S MH=$$MH^W4P(N)
 .W "<tr>"
 . W "<td >"_N_"</td>",!
 . W "<td >"_$$H2U^%L1FRM(NM)_"</td>",!
 . W "<td >"_$J(MH,2,2)_"</td>",!
 .W "</tr>",!
 W "</table>",!
 Q
 
 
 
 
 
 
