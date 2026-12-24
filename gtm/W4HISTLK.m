W4HISTLK(LK) ; [ 21.04.17 14:25 ] [ 
 N (JB,%ARG,LK) ;
 S MSD=$$GETP^%W1PRM("MSD") Q:'MSD
 S N="",I=0 F  S N=$O(@$$^W4GL("W4LINKI")@(LK,MSD,N)) Q:N=""  D
 .S I=I+1 I I>3 Q
 .D ^W4ORDHD(N)
 Q
