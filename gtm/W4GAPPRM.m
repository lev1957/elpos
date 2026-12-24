W4GAPPRM ; [ 02.07.20 13:21 ] [ 28.06.20 09:39 ] [ 25.06.20 18:48 ] 
GET ;
 Q
 ;
SAVE(PRM) ;
 D ^%W1GETPR(PRM)
 ;
 I '$G(STORYID) S %SC("ER")=1
 S @$$^W4PRM@("GAP")=PRM
 S @$$^W4PRM@("GAP","ID")=STORYID
 S @$$^W4PRM@("GAP","DIR")=DIR
 Q 1
 ;
END Q
 
 
 
 
 
 
 
 
 
