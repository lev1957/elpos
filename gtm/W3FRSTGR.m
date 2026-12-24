W3FRSTGR(STAM) ; [ 02.12.21 08:49 ] [ 10.08.21 11:52 ] [ 24.02.12 19:06 ] [
 I '$G(%ARG("NOVWHIDE")) Q $O(@$$^W4GL("PARSUG")@(""))
 ;
 N N,N1
 S N="",N1="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D  Q:N1
 .I $$^W4VWGR(N) S N1=N
 Q N1
 
 
 
 
 
