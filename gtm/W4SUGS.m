W4SUGS ; [ 23.12.14 08:53 ] [ 07.10.13 12:41 ] [ 01.10.13 15:37 ] [
 Q
BGCOLOR(SUGS) ;
 I '$G(SUGS) Q 0
 Q $P(@$$^W4GL("SUGS")@(SUGS,1),"\")
 ;
FGCOLOR(SUGS) ;
 I '$G(SUGS) Q 0
 Q $P(@$$^W4GL("SUGS")@(SUGS,1),"\",2)
 ;
SOAD(NMB) ;
 I $G(NMB)="" Q 0
 N SUGS S SUGS=$$SUGS^W4L(NMB)
 I 'SUGS Q 0
 Q $P(@$$^W4GL("SUGS")@(SUGS,1),"\",4)
 ;
BACKTO(NMB) ;
 I $G(NMB)="" Q 0
 N SUGS S SUGS=$$SUGS^W4L(NMB)
 I 'SUGS Q 0
 Q $P(@$$^W4GL("SUGS")@(SUGS,1),"\",5)
 ;
ASKCUST(NMB) ;
 I $G(NMB)="" Q 0
 N SUGS S SUGS=$$SUGS^W4L(NMB)
 I 'SUGS Q 0
 Q +$P($G(@$$^W4GL("SUGS")@(SUGS,1)),"\",6)
 ;
LL(NMB) ;
 I $G(NMB)="" Q 0
 N SUGS S SUGS=$$SUGS^W4L(NMB)
 I 'SUGS Q 0
 Q +$P($G(@$$^W4GL("SUGS")@(SUGS,1)),"\",7)
 ;
