W4CRVCI ; [ 11.09.24 11:36 ] [ 
 N (JB,%ARG)
 S GL=$$^W4GL("W4VCI")
 S LKVC=$G(@$$^WVG@("LKH")) Q:'LKVC
 ;
 S N="" F  S N=$O(@$$^W4ORD@(N)) Q:N=""  D
 .I $D(@$$^W4ORD@(N,"VC")) D
 ..S N1="" F  S N1=$O(@$$^W4ORD@(N,"VC",N1)) Q:N1=""  D
 ...S CARD=$G(^(N1,"CARD")) Q:'CARD
 ...S BON=$G(^("DISC"))
 ...I BON S @GL@(CARD,N,"DISC")=$G(@GL@(CARD,N,"DISC"))+BON
Q
 
 
 
 
 
 
 
 
