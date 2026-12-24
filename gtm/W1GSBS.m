W1GSBS ; [ 19.02.25 18:32 ] [ 
 N (JB,%ARG)
 D NOKILL^KILLZ
 S %ZD=""
 F I=1:1:$L(NOKILL,",") D
 .S P=$P(NOKILL,",",I) Q:P=""
 .S %ZG(P)=""
 ;
 D BGW^%L1GS
 Q
 
 
