%L2RTR1 ; [ 01/12/94  4:40 PM ]
 S SH=0,ER=0 k ^rtr($J),RN
 U 0:(0::::#840001) F  R A Q:A=$C(6)!(A=$C(7))  D
 .S SH=$P(A,$C(2)) I A'[$C(4) W A,$C(13)
 .S ST1=$P(A,$C(2),2)
 .I ST1[$C(4) S RN=$P(ST1,$C(4),2) K ^rtr($J) Q
 .I SH S ^rtr($J,SH)=ST1
 I A=$C(6) X "X ""ZR  F I=1:1 Q:'$D(^rtr($J,I))  ZI ^(I)"" ZS @RN"
