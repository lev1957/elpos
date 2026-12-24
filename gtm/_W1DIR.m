%W1DIR(STAM) ; [ 25.02.20 04:46 ] [ 03.10.08 15:30 ] [ 06.05.07 08:12 ] [
 N A S A=$$^%W1LNG
 I A="H" Q "RTL"
 Q "LTR"
 ;
DRC(DRC) ;
 I $G(DRC)="" S DRC=$$%W1DIR
 Q "direction:"_$$FUNC^%LCASE(DRC)
 ;
STYLE(DRC) ;
 Q "style='"_$$DRC($G(DRC))_"'"
 
 
