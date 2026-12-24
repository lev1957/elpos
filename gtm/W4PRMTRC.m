W4PRMTRC ; [ 18.01.23 18:01 ] [ 14.08.15 02:51 ] [ 28.05.15 17:59 ] 
GET ;
 S TRC=$G(@$$^W4PRM@("TRICKER"))
 F I="TOKEN" D
 .S @I=$G(@$$^W4PRM@("TRICKER",I))
 Q
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 ;
 S RES=1
 K @$$^W4PRM@("TRICKER")
 S @$$^W4PRM@("TRICKER")=TRC
 F I="TOKEN" D
 .N VL S VL=$G(@I)
 .S @$$^W4PRM@("TRICKER",I)=$G(@I)
 Q RES
 ;
 ;
 
 
 
 
 
 
