WLMPARAM(RKV)  ; [ 24.08.25 18:51 ] [ 18.08.25 11:46 ] [ 13.08.25 11:55 ] 
 I $G(RKV)="" Q $G(@$$^W4MAIN("WLMPARAM")@("FUNC"))
 Q $P($G(@$$^W4MAIN("WLMPARAM")@(RKV)),";")
 ;
SET(RKV,VL) ;
 I $G(RKV)="ORD",$G(VL)="" S @$$^W4MAIN("WLMPARAM")@("ORD")=1
 I '$D(VL) S @$$^W4MAIN("WLMPARAM")@("FUNC")=RKV Q
 S @$$^W4MAIN("WLMPARAM")@(RKV)=$G(VL)
 Q
 ;
KILL ;
 K @$$^W4MAIN("WLMPARAM")
 Q
 ;
FULL(RKV) 
 I $G(RKV)="" Q ""
 Q $G(@$$^W4MAIN("WLMPARAM")@(RKV))
 
 
 
 
 
 
