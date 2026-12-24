W4KSHCSH ; [ 14.04.25 14:58 ] [ 21.10.24 10:13 ] [ 30.09.24 09:26 ] 
GET ;
 S KSHCSH=$G(@$$^W4PRM@($$KOD))
 F I="USRNAME","PSW","BSNID","VNDID","URL","VER" D
 .S @I=$G(@$$^W4PRM@($$KOD,I))
 Q
 ;
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 ;
 S RES=1
 K @$$^W4PRM@($$KOD)
 S @$$^W4PRM@($$KOD)=KSHCSH
 N I F I="USRNAME","PSW","BSNID","VNDID","URL","VER" D
 .N VL S VL=$G(@I)
 .S @$$^W4PRM@($$KOD,I)=$G(@I)
 Q RES
 ;
 ;
KOD() ; 
 Q "KSHCSH" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
