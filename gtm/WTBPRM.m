WTBPRM;   ; [ 05.03.24 15:47 ] [ 21.12.16 15:12 ] [ 17.10.11 10:24 ] 
 ;
AUTHFL()
 Q "/tmp/10bis" ;"/pos/10bis"
 ;
FLIN()
 Q "/tmp/tbin"
 ;
FLOUT()
 Q "/tmp/tbout"
 ;
RESTID()
 Q $G(@$$^W4PRM@("10BIS","RESTID"))
 ;
VEND()
 Q "elpos"
 ;
USNAME()
 Q $G(@$$^W4PRM@("10BIS","USER"))
 ;
USPSW()
 Q $G(@$$^W4PRM@("10BIS","PSW"))
 
 
