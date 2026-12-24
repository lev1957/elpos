W4CLORD ; [ 23.07.26 15:12 ] [ 10.07.25 06:36 ] [ 09.07.25 19:41 ] 
 N (JB,%ARG)
 S HZM=$$GETP^%W1PRM("HZM")
 ;
 I HZM>0 D
 .S RES=$$^W4NEWHZ(JB,HZM)
 .D SETCLOSE^W4HZMST(HZM)
 ;
 ;;D ^W4KORD(JB)
 Q
 
 
 
 
 
 
 
 
 
 
 
