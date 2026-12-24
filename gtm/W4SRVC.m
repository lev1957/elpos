W4SRVC ; [ 31.01.10 12:31 ] [ 30.01.10 14:05 ] [
DAT(N) ;
 N GL D GL
 Q $P($G(@GL@(N)),"\",1)
CUST(N) ;
 N GL D GL
 Q $P($G(@GL@(N)),"\",2)
CUSTNAME(N) ;
 N GL D GL
 Q $P($G(@GL@(N)),"\",3)
DEV(N) ;
 N GL D GL
 Q $P($G(@GL@(N)),"\",7)
 ;
GL ;
 S GL=$$^W4GL("SRVC")
 Q
