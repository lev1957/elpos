%L1TSTR ;
 S %NAM="A2TRANWI"
 I $L($G(%NAM)) S %S=%NAM D RED1(%S)
ERG I '$D(%NAM) K U,L,R
 s %PR=$TR(%S,"%","_")_".m"
 S $ZT="g WNOOPEN"
 o %PR:(newversion)
 s $ZT=""
 f I=1:1 q:'$D(^S000($P,I))  u %PR w ^(I),!
 c %PR u $P k ^S000($P)
 ZLINK %PR
 Q
RNOOPEN U $P W *7,"  NO PROGRAMM ! " q
WNOOPEN U $P W *7," ERROR !" Q
 ;
RED1(%S) s %PR=$TR(%S,"%","_")_".m"
 K ^S000($P)
 S $ZT="g RNOOPEN"
 c %PR
 o %PR:(readonly:record=2048:rewind)
 S $ZT="g REOF"
 N I,X S I=0
 f  u %PR r X S I=I+1,^S000($P,I)=$TR(X,$C(9)," ")
REOF ;
 c %PR
