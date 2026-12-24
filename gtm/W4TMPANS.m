W4TMPANS(STAM) ; [ 03.04.12 21:57 ] [ 13.11.09 16:07 ] [ 22.09.09 21:10 ]
 N GL D GL
 Q GL
 ;
KILL(VP,ID) ;
 N GL D GL
 I $G(VP)="" K @GL Q
 I $G(ID)="" K @GL@(VP) Q
 K @GL@(VP,ID)
 Q
 ;
GET(VP,ID) ;
 I $G(VP)=""!($G(ID)="") Q ""
 N GL D GL
 Q $G(@GL@(VP,ID))
 ;
DFLT(VP,ID) ;
 I $G(VP)=""!($G(ID)="") Q ""
 N GL D GL
 Q $G(@GL@(VP,ID,"DFLT"))
 ;
PUT(VP,ID,VL) ;
 N GL D GL
 S @GL@(VP,ID)=VL
 Q
 ;
PUTDFLT(VP,ID,VL) ;
 N GL D GL
 S @GL@(VP,ID,"DFLT")=VL
 Q
 ;
GL S GL=$$^W4MAIN("TMPANS")
 Q
