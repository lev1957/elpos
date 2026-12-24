W4TMPPAY(STAM) ; [ 04.01.19 15:26 ] [ 03.01.19 22:18 ] [ 30.05.18 12:27 ] 
 N GL D GL
 Q GL
 ;
KILL ;
 N GL D GL
 K @GL
 Q
 I $G(VT)="" K @GL
 K @GL(VT)
 Q
 ;
GET(VT,ID) ;
 N GL D GL
 Q $G(@GL@(VT,ID))
 ;
DFLT(VT,ID) ;
 N GL D GL
 Q $G(@GL@(VT,ID,"DFLT"))
 ;
SKIP(VT,ID) ;
 N GL D GL
 Q $G(@GL@(VT,ID,"SKIP"))
 ;
ISSKIP(VT,ID) ;
 N GL D GL
 Q $D(@GL@(VT,ID,"SKIP"))#2
 ;
PUT(VT,ID,VL) ;
 N GL D GL
 S @GL@(VT,ID)=VL
 Q
 ;
PUTDFLT(VT,ID,VL) ;
 N GL D GL
 S @GL@(VT,ID,"DFLT")=VL
 Q
 ;
PUTSKIP(VT,ID,VL) ;
 N GL D GL
 S @GL@(VT,ID,"SKIP")=VL
 Q
 ;
GL S GL=$$^W4MAIN("TMPPAY")
 Q
 
 
 
 
 
 
