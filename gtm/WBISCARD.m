WBISCARD(HZM) ; [ 11.07.15 17:43 ] [ 26.05.15 19:12 ] [ 06.12.14 15:43 ]
 N OK,N,A,PR
 I $G(@$$^W4ORD@(HZM,"BSL","CARD")) S OK=1 Q OK
 ;
 I '$$PAR^WBPRM Q 0
 N GL S GL=$$^W4ORD_"(HZM)"
 S OK=0
 ;
 S N=9999 F  S N=$O(@GL@(N),-1) Q:N=""  I N D  Q:OK
 .S A=$G(^(N))
 .S PAR=$P(A,"\")
 .I PAR=$$PAR^WBPRM S OK=1
 ;
 Q OK
