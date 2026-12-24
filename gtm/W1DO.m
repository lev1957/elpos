W1DO ; HTTP handler for POST [ 17.06.26 10:50 ] [ 21.10.25 09:50 ] [ 20.10.25 16:45 ] 
 N
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 set body=""
 ;
 f  u $P r line q:$zeof  do
 . set body=body_line
 ;
 s prog=$p(body,"<<>>")
 i prog'?."%"1U.E s er="NOPROG" g sof
 ;
 s st=$p(body,"<<>>",2,2000)
 s er="OK" 
 ;
 i $e(prog)'="^" s prog="^"_prog
 S ^AA("W1DO","PROG")=prog
 s cmd="d "_prog_"(.st,.er)"
 S ^AA("W1DO","CMD")=cmd
 x cmd
 ; 
 U $P W "200",!
 Q
 ;
sof ;
 u $P
 w "HTTP/1.1 200 OK",!
 w "Content-Type: text/plain",!
 w "Access-Control-Allow-Origin: *",!
 w "Access-Control-Allow-Methods: GET, POST, OPTIONS",!
 w "Access-Control-Allow-Headers: Content-Type",!
 write er,!
 quit
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
