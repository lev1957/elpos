W4PRMZSM ; [ 21.10.24 10:13 ] [ 30.09.24 09:26 ] [ 29.09.24 16:04 ] 
GET ;
 S MZSM=$G(@$$^W4PRM@($$KOD))
 F I="SID","URL","URLREG" D
 .S @I=$G(@$$^W4PRM@($$KOD,I))
 Q
 ;
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 ;
 S RES=1
 K @$$^W4PRM@($$KOD)
 S @$$^W4PRM@($$KOD)=MZSM
 N I F I="SID","URL","URLREG" D
 .N VL S VL=$G(@I)
 .S @$$^W4PRM@($$KOD,I)=$G(@I)
 Q RES
 ;
 ;
KOD() ; 
 Q "MZSM" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
