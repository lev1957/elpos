%L1ZCRC(%STR,%PR) ; [ 10.04.08 12:45 ] [
 N %R,%I,%J,%B,%X1,%K,%SUM
 S %SUM=0 S %R=$ZBITSTR(8,0)
 F %I=1:1:$L(%STR) S %R=$ZBITXOR(%R,$C(0)_$E(%STR,%I)) S %SUM=%SUM+$A(%STR,%I)
 I '$G(%PR) Q $A(%R,2)
 Q (%SUM#512)
