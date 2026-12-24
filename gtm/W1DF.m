W1DF ; [ 08.01.24 13:57 ] [ 07.01.24 17:15 ] [ 
 S DIR0="/home/gtmuser/"
 S DIR1=DIR0_".con/"
 S HIP=DIR1_"ssh2*"
 S FLOU=DIR0_"df90"
CYC S FL=$ZSEARCH(HIP) I FL'="" D BDK(FL) G CYC
 Q
 ;
BDK(FL)
 S FL1=DIR0_$P(FL,"/",5)
 S CMD=FL1_" 'df' >"_FLOU
 ZSY CMD
 Q
 
 
 
 
 
