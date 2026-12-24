W4PSWDRG ; [ 09.11.14 15:32 ] [
 Q
GET(CD,RKV) ;
 I $G(CD)="" Q ""
 I RKV="LEVEL" Q $P($G(@$$^W4GL("W4PSWDRG")@(CD)),"\")
 I RKV="PASSWORD" Q $P($G(@$$^W4GL("W4PSWDRG")@(CD)),"\",2)
 Q ""
 ;
PUT(CD,RKV,VL) ;
 Q:$G(CD)=""
 I RKV="LEVEL" S $P(@$$^W4GL("W4PSWDRG")@(CD),"\")=VL
 I RKV="PASSWORD" S $P(@$$^W4GL("W4PSWDRG")@(CD),"\",2)=VL
 Q
