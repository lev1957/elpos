W4PLUK(STAM) ; [ 15.02.24 08:20 ] [ 31.01.24 07:37 ] [ 14.02.21 18:08 ] 
 Q $$^W4GL("PLUK")
 ;
LP(NOM)
 Q $G(@$$^W4GL("PLUK")@(NOM,"LP"))
 ;
LPSUG(NOM)
 Q $G(@$$^W4GL("PLUK")@(NOM,"LP","SUG"))
 ;
DISP(NOM)
 I '$$SUPER^W3PRM Q ""
 Q $G(@$$^W4GL("PLUK")@(NOM,"DISP"))
 ;
KUPA(NOM)
 I $G(NOM)="" S NOM=$$^W4MYDVN
 I $$SUPER^W3PRM!($$TAW^W4PRM=1) Q 1
 Q $G(@$$^W4GL("PLUK")@(NOM,"KUPA"))
 ;
MLY(STAM) ;
 I $G(@$$W4PLUK)["MLY" Q 1
 Q 0
 ;
MZM(NOM)
 Q $G(@$$^W4GL("PLUK")@(NOM,"MZM"))
 ;
 
 
 
 
 
 
 
