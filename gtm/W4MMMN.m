W4MMMN(MENU) ; [ 06.11.18 13:12 ] [ 20.10.18 06:26 ] [ 19.10.18 15:16 ] 
 N (JB,%ARG,%REM,MENU)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D CHOICEREST
 Q:'MSD
 D ^%W1WEBMN(MENU)
 Q
 ;
CHOICEREST ;
 S MSDR=$G(^[$$^W3MAIN]P1PRM("MSDR")) Q:'MSDR
 S MSD=$G(%ARG("MSD"))
 I (MSD="") S MSD=$$GETP^%W1PRM("CURREST")
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br><br>",!
 W "<table width=""20%"">",!
  W "<tr>"
   W "<td>"
    W "<select id=""rest"" onChange=""ChoiceRest()"" >",!
     W "<option value=""0""> -- "_$$^%W1DICT("CHOICEREST")_" -- </option>",!
     S N="" F  S N=$O(^[$$^W3MAIN]W3MSDR(MSDR,N)) Q:N=""  D
     .W "<option value="""_N_""" "
     .I +N=+MSD W " selected=""selected"" "
     .W ">"_N_" "_$$H2U^%L1FRM($$MSDN^W3R(N))_"</option>",!
     W "</select>",!
   W "</td>"
   I 'MSD D
   .W "<td>"
   . D BUT^W4BCK
   .W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 ;
 D PUT^%W1PRM("CURREST",+MSD)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
