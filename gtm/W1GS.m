W1GS ; [ 23.04.26 15:47 ] [ 
 N (JB,%ARG,W1GS)
 N A S A=$ZCMD
 ;
 I $L(A," ")>1 D
 .S W1GS("GLOB")=$P(A," ")
 .W W1GS("FILE")=$P(A," ",2)
 ;
 I $G(W1GS("GLOB"))="" W " GLOBAL NOT DEFINED !",! Q
 I $G(W1GS("FILE"))="" W " FILE NOT DEFINED !",! Q
 ;
 I W1GS("GLOB")'["S-" S %L1GS("SV",W1GS("GLOB"))=""
 ;
 I W1GS("GLOB")["S-" D
 .S SET=$P(W1GS("GLOB"),"S-",2)
 .F I=1:1 Q:'$D(^SHP("%GS"_SET,I))  D
 ..I ^(I)?1U.UN S %L1GS("SV",^(I))=""
 ;
 D
 .S %L1GS("TO")=W1GS("FILE")
 .I W1GS("FILE")'["/" S %L1GS("TO")="/home/gtmuser/"_W1GS("FILE")
 ;
 D ^%L1GS
 Q
 
 
 
 
 
 
