W1SETMS ; [ 27.07.26 10:48 ] [ 
 K ^NAME1
 M ^NAME1=^NAME
 F I=1,2 D
 .S $P(^LEVKVZ(I,1),"\",9)=8
 .S $P(^LEVKVZ(I,1),"\",10)=10
 .S $P(^LEVKVZ(I,1),"\",12)=20
 ;
 S N="" F  S N=$O(^NAME(N)) Q:N=""  D
 .I N?5N,$P($G(^NAME(N)),"\",2)<2 S $P(^NAME(N),"\",2)=2
 Q
 
 
 
 
