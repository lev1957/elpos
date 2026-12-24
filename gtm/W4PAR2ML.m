W4PAR2ML ; [ 12.04.19 18:15 ] [ 08.04.19 10:56 ] [ 
 S MLPAR="^MLPAR"
 S MLPAR1="^MLPAR(N,1)"
 S N="" F  S N=$O(^PAR(N)) Q:N=""  D
 .S A=$G(^(N))
 .S @MLPAR@(N)=$P(A,"**")
 .S GROUP=$P(A,"**",5)
 .S $P(@MLPAR1,"\",1)=GROUP
 .S $P(@MLPAR1,"\",2)=1
 .S $P(@MLPAR1,"\",3)=1
 Q
 ;
DEP ;
 K ^DEP,^MLDEP
 S N="" F  S N=$O(^OTD(N)) Q:N=""  I N>2,N<21 D
 .S A=$G(^(N))
 .S NM=$$SPA^%L1FRM($P(A,"\"))
 .S ^DEP(N)=NM
 .S ^MLDEP(N)=NM
 .S ^MLDEP(N,1)=$S($P(A,"\",2)="l":0,1:1)
 Q
 
 
 
