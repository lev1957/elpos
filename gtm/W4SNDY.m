W4SNDY ; [ 09.04.21 17:06 ] [ 05.07.20 17:27 ] [ 02.07.20 13:22 ] 
GET ;
 Q
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 ;
 S @$$^W4PRM@("SNDY")=PRM
 S @$$^W4PRM@("SNDY","BRANCH")=BRANCH
 S @$$^W4PRM@("SNDY","REST")=REST
 S @$$^W4PRM@("SNDY","PW")=PW
 Q 1
 ;
END Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
