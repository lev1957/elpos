W4IBNPRM ; [ 05.07.20 17:27 ] [ 02.07.20 13:22 ] [ 28.06.20 09:39 ] 
GET ;
 Q
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 ;
 I '$G(STORYID) S %SC("ER")=1
 S @$$^W4PRM@("IBON")=PRM
 S @$$^W4PRM@("IBON","MAIN")=MAIN
 S @$$^W4PRM@("IBON","STORE")=STORE
 S @$$^W4PRM@("IBON","DIR")=DIR
 S @$$^W4PRM@("IBON","URL")=URL
 Q 1
 ;
END Q
 
 
 
 
 
 
 
 
 
 
 
 
