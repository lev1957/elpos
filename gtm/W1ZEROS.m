W1ZEROS ; [ 23.04.26 14:15 ] [ 
 N (JB,%ARG,%REM)
 S P1NEWYR=""
 D 2^KILLZ
 ;
 S %X=^PL("PATHM")
 S %L1OS("NOVIEW")=""
 K ^TEMPo($P) D O13M^%L1OS
 F I=1:1 Q:'$D(^TEMPo($P,I))  S A=^(I) S NM=$$SPA^%L1FRM($E(A,1,8))_"."_$$SPA^%L1FRM($E(A,11,13)) S B=$$^%L1ZOS(2,^PL("PATHM")_NM)
 K ^TEMPo($P)
 Q
