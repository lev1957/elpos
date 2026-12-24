W4TMZP(STAM) ; [ 14.12.08 11:53 ] [ 12.12.08 22:02 ] [
 N GL D GL
 Q GL
 ;
GET(CD) N GL D GL
 Q $G(@GL@(CD))
 ;
PUT(CD,VL) ;
 N GL D GL
 S @GL@(CD)=VL
 Q
 ;
KILL ;
 N GL D GL
 K @GL
 Q
 ;
GL S GL=$$^W4MAIN("TMPZP")
 Q
