W4PRTVW(N) ; [ 10.07.19 13:10 ] [ 16.02.18 13:08 ] [ 16.10.16 12:21 ] 
 N CHECKED,DIS
 S CHECKED=1,DIS=0
 I $$NL(N)=1 S CHECKED=0,DIS=1
 I $$NL(N),$$NL(N)<1 S CHECKED=0,DIS=0
 I $$NOPAR(N) S CHECKED=0,DIS=0
 Q CHECKED_";"_DIS
 ;
NL(N) ;
 Q 0
 I $G(@$$^W4GL("PRTNO")@(N)) Q 1
 I $G(@$$^W4GL("PRTNO")@(N))=0 Q .5
 Q 0
 ;
NOPAR(N) ;
 I $P($G(@$$^W4GL("W3PAR")@(N)),"\")=0 Q 1
 Q 0
 ;
SHOW(N)
 I $$NL(N)=1 Q 0
 I $$NOPAR(N) Q 0
 I +$$NL(N)=.5 Q .5
 Q 1
 ;
STYLE(N,DOP) ;
 I $$BGCOLOR(N)="" Q ""
 I $$BGCOLOR(N)="white" Q ""
 Q " style=""background-color:"_$$BGCOLOR(N)_""" "
 ;
BGCOLOR(N) ;
 I $$SHOW(N)=0 Q "pink"
 I +$$SHOW(N)=.5 Q "lightyellow"
 Q "white"
 
 
 
 
