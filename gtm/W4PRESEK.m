W4PRESEK(STAM) ; [ 05.09.24 12:21 ] [ 05.02.19 10:26 ] [ 04.02.19 16:07 ] 
 N (JB,%ARG,%REM)
 S KOT="<div align=\""center\"" >"
 D GET^W4ESEK
 ;
 I $$LOGO^W4KOTHSB,'$G(@$$^W4PRM@("NOPCLOGO")) D
 .S KOT=KOT_"<img src='"_$$FUNC^%LCASE($G(@$$^W4PL@("LOGO")))_"' "
 .I $G(@$$^W4PL@("LOGO","HEIGHT")) S KOT=KOT_" height=\"""_^("HEIGHT")_"\"" "
 .I $G(@$$^W4PL@("LOGO","WIDTH")) S KOT=KOT_" width=\"""_^("WIDTH")_"\"" "
 .S KOT=KOT_"/>"
 ;
 I '$$NOHD^W4PRM D
 .S KOT=KOT_"<table align='center' "
 .I '$$LOGO^W4KOTHSB D
 ..S KOT=KOT_" class='hdvw1' style='background-color:white;color:black'>"
 ..S KOT=KOT_"<tr><td style='font-size:"_$$^W3FSZ(18)_";text-align:center'>"
 ..S KOT=KOT_NAME_"</td></tr>"
 .I $$LOGO^W4KOTHSB S KOT=KOT_">"
 .S KOT=KOT_"<tr style='font-size:"_$$^W3FSZ(10)_"'>"
 .S KOT=KOT_"<td>"_$$^%W1DICT("BUSINESSID")_" "_MURSH
 .S KOT=KOT_$$SPC(6)_KTOV_$$SPC(6)
 .S KOT=KOT_$$^%W1DICT("TEL")_" "_TEL
 .S KOT=KOT_"</td></tr></table>"
 ;
 S KOT=KOT_"</div>"
 Q KOT
 ;
SPC(I) ;
 N J,A S A=""
 F J=1:1:I S A=A_"&nbsp;"
 Q A
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
