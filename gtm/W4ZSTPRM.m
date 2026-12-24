W4ZSTPRM ; [ 01.10.23 09:48 ] [ 27.09.23 14:40 ] [ 09.04.21 17:06 ] 
GET ;
 Q
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 ;
 S @$$^W4PRM@("ZSTR")=ZSTR
 S @$$^W4PRM@("ZSTR","BRANCH")=BRANCH
 S @$$^W4PRM@("ZSTR","USER")=USER
 S @$$^W4PRM@("ZSTR","PSW")=PSW
 S @$$^W4PRM@("ZSTR","URLTOKEN")=URLTOKEN
 S @$$^W4PRM@("ZSTR","URLTOT")=URLTOT
 S @$$^W4PRM@("ZSTR","URLPAR")=URLPAR
 Q 1
 ;
END Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
