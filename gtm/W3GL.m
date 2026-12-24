W3GL(GL,JBB) ; [ 15.10.18 13:59 ] [ 16.04.12 12:55 ] [ 03.07.08 16:48 ] 
 I $G(JBB)="" S JBB=JB
 Q $$^W4GL(GL,$G(JBB))
 ;
 S:$E(GL)="^" GL=$E(GL,2,20)
 I $$^W4GLLIN Q "^"_GL
 I $D(JBB) N JB S JB=JBB
 I '$D(JB) Q "^[$$^W3MAIN]"_GL
 Q "^[$$^%W1UCI("_+JB_")]"_GL
 
 
