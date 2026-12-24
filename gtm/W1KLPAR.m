W1KLPAR ; [ 23.04.26 14:26 ] [ 
 N (JB,%ARG)
 D SVPAR
 ;
 F I=1:1 Q:'$D(^SHP("%GSPAR",I))  D
 .I ^(I)?1U.UN K @("^"_^(I))
 Q
 ;
 ;
SVPAR ;
 K %L1GS
 F I=1:1 Q:'$D(^SHP("%GSPAR",I))  D
 .I ^(I)?1U.UN S %L1GS("SV",^(I))=""
 ;
 S %L1GS("TO")="/home/gtmuser/SVPAR.OLD"
 D ^%L1GS
 Q
 
 
