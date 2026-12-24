W4TMP2QN ; [ 02.05.17 16:55 ] [ 
 N TMPORD S TMPORD=$$^W4TMPORD
 N TMPQN S TMPQN=$$^W4MAIN("TMPQN")
 K @TMPQN
 N N S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D
 .S A=$G(^(N))
 .S CD=$P(A,"~",2)
 .S QN=$P(A,"~",5) Q:'QN
 .S @TMPQN@(CD,N)=QN
 Q
 
