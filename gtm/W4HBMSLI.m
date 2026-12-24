W4HBMSLI(CODDOC) ; [ 09.12.26 13:20 ] [ 09.09.25 19:22 ] [ 03.07.25 04:14 ] 
 N (JB,%ARG,%REM,CODDOC)
 S TKF=$G(@$$^W4PRM@("HBMASTKF"),120)
 ;
 S GL=$$^W4GL("KLIN")_"(""DT"",""H"")"
 I CODDOC="HMK" S GL=$$^W4GL("P1HBI")
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 W "<p>"_$$^%W1DICT("ERRORHBMASLIST")_"</p>",!
 ;
 W "<table cellpadding=""5"" cellspacing=""0"" border=""1"" >",!
  W "<tr>" 
   W "<th>"_$$^%W1DICT("INVOICE")_"</th>"
   W "<th>"_$$^%W1DICT("ISSUETIME")_"</th>"
   W "<th>"_$$^%W1DICT("SUM")_"</th>"
   W "<th>"_$$^%W1DICT("ERROR")_"</th>"
   W "<th>"_$$^%W1DICT("ACTION")_"</th>"
  W "</tr>",!
 ;
 S DT=99999 F  S DT=$O(@GL@(DT),-1) Q:DT=""  Q:DT<($H-TKF)  D
 .S HB="" F  S HB=$O(@GL@(DT,HB)) Q:HB=""  D
 ..N DEL S DEL=0
 ..I CODDOC="HMK" D  Q:DEL
 ...N HZ S HZ=$P($G(@$$^W4GL("P1HB")@(HB)),"\")
 ...I $$DEL^W4DEL(HZ) S DEL=1
 ..
 ..D ^W4HSBGET(HB,CODDOC)
 ..I $G(W4HSB("HBMAS")) Q
 ..I $G(W4HSB("LMAM"))<$$SUM^W4HBMAS Q
 ..;
 ..W "<tr>" 
 .. W "<td>"
 ..  W HB 
 .. W "</td>"
 .. W "<td>"
 ..  W $G(W4HSB("ISSUETIME")) 
 .. W "</td>"
 .. W "<td>"
 ..  W $J($G(W4HSB("TOT")),2,2)
 .. W "</td>"
 .. W "<td>"
 ..  W $$ER^W4HBMAS(HB,CODDOC)_" "_$$ERMSG^W4HBMAS(HB,CODDOC)
 .. W "</td>"
 .. W "<td>" 
 ..  D ^W4BUTTON("show","SHOW","ShowInv('"_HB_"','"_CODDOC_"')","font-size:"_$$^W3FSZ(18)_";color:blue""")
 ..  W $$NBSP^%L1FRM(2)
 ..  D ^W4BUTTON("choice","CHOICE","ChoiceInv('"_HB_"','"_CODDOC_"')","font-size:"_$$^W3FSZ(18)_";color:green""")
 .. W "</td>" 
 ..W "</tr>",!
 ;
 W "</table>",!
 W "<p></p>",!
 D ^W4BCK
 W "</div>",! 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

