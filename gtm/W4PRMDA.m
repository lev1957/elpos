W4PRMDA ; [ 29.09.24 16:04 ] [ 20.10.23 12:18 ] [ 24.08.23 10:24 ] 
GET ;
 S DA=$G(@$$^W4PRM@("DA"))
 F I="MSD","KEY","APPID","URL","URLDEL" D
 .S @I=$G(@$$^W4PRM@("DA",I))
 .I $G(MSD)="",I="MSD",$G(@$$^W4PRM@("WEB","MSD")) S MSD=^("MSD")
 .I $G(MSD)="",I="MSD",$G(@$$^W4PRM@("IT4WEB","MSD")) S MSD=^("MSD")
 Q
 ;
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 ;
 S RES=1
 K @$$^W4PRM@("DA")
 S @$$^W4PRM@("DA")=DA
 F I="MSD","KEY","APPID","URL","URLDEL" D
 .N VL S VL=$G(@I)
 .S @$$^W4PRM@("DA",I)=$G(@I)
 Q RES
 ;
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
