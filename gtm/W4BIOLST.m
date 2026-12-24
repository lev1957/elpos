W4BIOLST ; [ 27.03.20 20:18 ] [ 24.03.20 16:20 ] [ 23.03.20 21:24 ] 
 N (JB)
 W "<br><br>",!
 W "<table dir="""_$$^%W1DIR_""" width=""60%"" align=""center"" cellspacing=""2"" cellpadding=""10"" style=""font-size:"_$$^W3FSZ(12)_""" >",!
 D KOT
 ;
 S A=$$CMD^W4BIO("list")
 ;
 I A'["empID" D  G BUT
 .W "<script>",!
 .W "MsgA('"_A_"')",!
 .W "</script>",!
 ;
 F I=1:1:$L(A,"empID")-1 D
 .S OV=$$EXTR^W4BIO(A,"empID",I)
 .I OV S M(+OV)=""
 ;
 S N="" F  S N=$O(M(N)) Q:N=""  D
 .S OV=$$DOP^W4NAME(N)
 .W "<tr style=""background-color:lightgrey"" OnMouseUp=""Delete('"_OV_"')"">"
 . W "<td>"_OV_"</td><td>"_$$H2U^%L1FRM($$^W4NAME(OV))_"</td>"
 .W "</tr>",!
 ;
BUT ;
 W "<tr><td>&nbsp;</td></tr>",!
 W "<tr><td>&nbsp;</td></tr>",!
 W "<tr><td colspan=""2"" align=""center"">"
  D ^W4BUTTON("prn","PRINT","Print()","FONT-SIZE:"_$$^W3FSZ(18)_";COLOR:BLUE")
  W $$NBSP^%L1FRM(5)
  D ^W4BUTTON("prn","BACK","Back()","FONT-SIZE:"_$$^W3FSZ(18)_";COLOR:RED")
 W "</td></tr>",!
 W "</table>",!
 Q
 ;
KOT ;
 W "<tr>"
 W "<td colspan=""2"" align=""center"">"
  W "<span style=""font-size:"_$$^W3FSZ(14)_";color:red"">"
   W $$^%W1DICT("TODELWORKERPRESSONLINE")
  W "</span>",!
 W "</td>"
 W "</tr>",!
 W "<tr>"
  W "<th>"_$$^%W1DICT("WORKERNUMBER")_"</th>",!
  W "<th>"_$$^%W1DICT("WORKERNAME")_"</th>",!
 W "</tr>",!
 Q
 ;
 ;
DEV ;
 N DEV S DEV=$$^W4DEV
 W "<br>",!
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" align=""center"">",!
 ;
 N A,N S N="" F  S N=$O(@DEV@(N)) Q:N=""  D
 .W "<tr style=""cursor:pointer"" id=""tr"_N_""" "
 .W " onClick=""ClickPrn('"_N_"')"" "
 .W ">"
 .S A=$G(^(N))
 .W "<td style=""color:brown;font-weight:bold"">"_N_"</td> "
 .W "<td id=""td"_N_""" "
 .W " onMouseOver=""LightLine('"_N_"')"" "
 .W " onMouseOut=""NormalLine('"_N_"')"" "
 .W ">"_A_"</td>"
 .W "</tr>",!
 W "</table>",!
 Q
 ;
GETVL(A,RKV) ;
 Q $$GETVL^W4BIO(A,RKV) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
