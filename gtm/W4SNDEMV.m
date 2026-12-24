W4SNDEMV() ; [ 06.08.25 07:47 ] [ 06.09.24 05:04 ] [ 05.09.24 13:21 ] 
 I '$$EMV4 Q 1
 I '$$NOSND Q 1
 Q 0
 ;
EMV4() ;
 I $$EMV^W4PRM=4 Q 1
 Q 0
 ;
NOSND() ;
 I $$EMV4,'$$SND4,'$$OLDSND4 Q 1
 Q 0
 ;
SND4() ;
 I $$EMV4,$G(@$$^W4PRM@("SNDEMV4")),'$$OLDSND4 Q 1
 Q 0
 ;
OLDSND4() ; 
 I $$EMV4,$G(@$$^W4PRM@("OLDSND4")) Q 1
 Q 0 
 
 
 
 
 
 
 
 
 
 
