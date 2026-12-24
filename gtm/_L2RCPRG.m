%L2RCPRG ;   [ 07.07.01  6:07 PM ] [ 01/04/2000  3:33 PM ] [
 k ^l1trprg
 D ^%L2GTR1
 S N="" F  S N=$O(^l1trprg(N)) Q:N=""  D
 .X "X ""ZR  F I=1:1 Q:'$D(^l1trprg(N,I))  ZI ^(I)"" ZS @N"
 ;k ^l1trprg
 Q
