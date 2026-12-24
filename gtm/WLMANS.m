WLMANS(COD,RKV) ; [ 28.06.21 10:23 ] [ 24.06.15 18:24 ] [ 22.06.15 05:10 ] [
 I $G(COD)="" Q ""
 I $G(RKV)="" Q ""
 Q $G(@$$^W4TMPANS@(COD,RKV))
 ;
SET(COD,RKV,VL,PRM) ;
 I $G(COD)="" Q
 I $G(RKV)="" Q
 S @$$^W4TMPANS@(COD,RKV)=$G(VL)
 Q
 ;
CLEAR(COD) ;
 I $G(COD)="" K @$$^W4TMPANS Q
 K @$$^W4TMPANS@(COD)
 Q
 
 
 
