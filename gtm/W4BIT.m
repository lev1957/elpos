W4BIT(SH,TMPORD) ; [ 22.09.25 07:01 ] [ 27.12.23 09:05 ] [ 
 I $G(TMPORD)="" S TMPORD=$$^W4TMPORD
 N A S A=$G(@TMPORD@("BIT",SH))
 ;;I $P(A,"*",8) Q 1
 I A'="" Q 1
 Q 0
 
 
 
 
 
