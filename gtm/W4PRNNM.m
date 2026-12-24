W4PRNNM(PORT) ; [ 27.06.24 06:30 ] [ 
 N NM S NM=""
 N N,A S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D
 .S A=$G(^(N))
 .I $P(A,"\",3)=PORT S NM=$P(A,"\",4)
 Q NM
 
 
