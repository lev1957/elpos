W4MUCHIT(STAM) ; [ 12.12.25 12:09 ] [ 02.12.21 16:20 ] [ 
 I $$SUPER^W3PRM Q 1
 N N,I S N="" S I=0 F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  S:'$$NOPAR^W4PRTVW(N) I=I+1
 I I>$$MAXIT Q 1
 Q 0
 ;
SUG(SUG)
 I '$G(SUG) Q $$W4MUCHIT
 N N,I S N="" S I=0 F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .I $$SUG^W4P(N)'=SUG Q
 .I '$$NOPAR^W4PRTVW(N) S I=I+1
 ;
 I I>$$MAXGR Q 1
 Q 0
 ;
 ;
MSG(KV,SPAN)
 I '$G(KV) Q 0
 I '$G(SPAN) S SPAN=4
 I '$$^W4VWGR(KV),$$SUG(KV) D  Q 1
 .W "<tr><td colspan=""5"" style=""text-align:center;font-size:"_$$^W3FSZ(18)_";color:red"">"
 . W $$^%W1DICT("TOOMUCHITEMSINGROUP")
 .W "</td></tr>",!
 Q 0
 ;
MAXIT(STAM) ;
 N MAXIT S MAXIT=$G(@$$^W4PRM@("MUCHIT"))
 I MAXIT<3000 S MAXIT=3000
 Q MAXIT
 ;
MAXGR(STAM) ;
 N MAXGR S MAXGR=$G(@$$^W4PRM@("MUCHITGR"))
 I MAXGR<100 S MAXGR=100
 Q MAXGR
 
 
 
 
 
 
 
 
