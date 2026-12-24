%L1RCPRG ; [ 01/04/2000  3:33 PM ] [
 K ^L1TRPRG
 D ^%L2GTR1
 S N="" F  S N=$O(^L1TRPRG(N)) Q:N=""  D
 .X "X ""ZR  F I=1:1 Q:'$D(^L1TRPRG(N,I))  ZI ^(I)"" ZS @N"
 Q
