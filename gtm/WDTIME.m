WDTIME(H,SM) ; [ 01.09.26 12:40 ] [ 
 I '$G(SM) S SM=3
 N ST S ST=$ZD(H,"YYYY-MM-DD")_"T"_$ZD(H,"24:60")_":00"
 I $G(SM) S ST=ST_"+"_$TR($J(SM,2)," ",0)_":00"
 Q ST
 
