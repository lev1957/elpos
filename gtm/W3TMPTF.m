W3TMPTF(STAM) ; [ 22.06.18 12:31 ] [ 03.05.17 13:03 ] [ 19.12.10 15:59 ] 
 Q "^[$$^W3MAIN]TMPTF"
 ;
CD(A) ;
 Q $P(A,"~")
 ;
NM(A) ;
 Q $P(A,"~",2)
 ;
MH(A) ;
 Q $P(A,"~",3)
 ;
PR(A) ;
 Q $P(A,"~",4)
 ;
EQ(A) ;
 N PR S PR=$$PR(A)
 I PR["="!(PR["!") Q 1
 I PR[">"!(PR["^") Q 2
 Q 0
 ;
BOX(A) ;
 N PR S PR=$$PR(A)
 I PR["-" Q 1
 Q 0
 ;
KILL(UR)
 K @$$W3TMPTF@($$^%W1JB,+$G(UR))
 Q
 
 
