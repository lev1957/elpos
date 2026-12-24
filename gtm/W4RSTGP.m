W4RSTGP ; [ 29.05.23 08:28 ] [ 02.07.20 13:21 ] [ 28.06.20 09:39 ] 
GET ;
 Q
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 ;
 S @$$^W4PRM@("RSTGNEW")=RSTGNEW
 S @$$^W4PRM@("RSTGO","BRANCH")=BRANCH
 S @$$^W4PRM@("RSTGO","KEY")=KEY
 Q 1
 ;
END Q
 
 
 
 
 
 
 
 
 
 
 
 
