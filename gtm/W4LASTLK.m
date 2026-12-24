W4LASTLK(STAM) ; [ 26.05.22 08:20 ] [ 24.05.22 15:20 ] [ 05.01.17 08:58 ] 
 N (JB,%ARG)
 Q $$GETP^%W1PRM("LASTLK")
 ;
 S DZ=$$^W4DZ,OK=0
 S N="" F  S N=$O(@$$^W4REF@(DZ,N),-1) Q:N=""  I N D  Q:OK
 .I '$$HZM^W4MSL(N) Q
 .S LJ=$O(@$$^W4ORD@(N,"JB",""),-1) Q:'LJ
 .S POS=$P($G(@$$^W4ORD@(N,"JB",LJ)),"\",2)
 .I POS=$$^W4MYDVN S OK=1
 I 'OK Q "<PUSTO>" 
 Q $$NMB^W4HZMST(N)
 
 
 
 
