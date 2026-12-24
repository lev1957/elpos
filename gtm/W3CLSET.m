W3CLSET ; [ 23.04.12 21:36 ] [ 25.06.08 12:54 ] [
 S MSDR=1 S $ZT="CYC"
 S N=""
CYC F  S N=$O(^W3MSDR(MSDR,N)) Q:N=""  D:$G(^(N))
 .S UCI=$G(^UCI(N)) Q:UCI=""
 .D SETA
 Q
SETA ;
 W !,N," ",UCI,!
 K MS N N,NS,SET
 S N="" F  S N=$O(^[UCI]P1EZA(N)) Q:N=""  D
 .S NS="" F  S NS=$O(^[UCI]P1EZA(N,NS)) Q:NS=""  D
 ..S SET=$E(NS,2,6) Q:SET=""  S MS(SET)=""
 ;
 S N="" F  S N=$O(^[UCI]P1EZT(N)) Q:N=""  D
 .S NS="" F  S NS=$O(^[UCI]P1EZT(N,NS)) Q:NS=""  D
 ..S SET=$E(NS,2,6) Q:SET=""  S MS(SET)=""
 ;
 S SET="" F  S SET=$O(^[UCI]P1SETA(SET)) Q:SET=""  I '$D(MS(SET)) K ^[UCI]P1SETA(SET)
 Q
