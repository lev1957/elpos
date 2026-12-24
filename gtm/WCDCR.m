WCDCR(IN) ; DECRIPTION ; [ 29.08.10 07:05 ] [
 N OUT,I,X S OUT=""
 F I=1:1:$L(IN) D
 .S X=$A(IN,I)
 .I X'=128 D
 ..I X#2=0 S X=256-(X/2) Q
 ..I X#2 S X=(X+1)/2 Q
 .S OUT=OUT_$C(X)
 Q OUT
