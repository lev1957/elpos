WQCLEAR ; [ 29.04.21 17:14 ] [ 
 N (JB,%REM,%ARG)
 S PATH="/tmp/"
 S HIP=PATH_"fl*-DET-*"
CYC S FL=$ZSEARCH(HIP) I FL'="" D BDK G CYC
 ;
 S HIP=PATH_"tmp*-DET-*"
CYC1 S FL=$ZSEARCH(HIP) I FL'="" D BDK G CYC1
 Q
 ;
BDK S DT=$P(FL,"-",3)
 I DT<($H-5) D
 .;;U 0 W FL_"  DELETED",!
 .ZSY "rm "_FL
 Q
 
 
 
 
 
 
