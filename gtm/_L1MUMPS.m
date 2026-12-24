%L1MUMPS ; [ 04/20/92  4:46 PM ] [
 O 51:("MSM0.EXE")
 O 54:("MSM1.EXE":"W")
 S I=0,J=0,OK=0,B="" F  U 51 R *A Q:$ZC<0  D  I OK,$L(B) U 54 W B S B="",OK=0,I=0
 .I $C(A)'="M" S B=$C(A),OK=1,J=J+1 U 0 W:'(J#1000) "." Q
 .S B=$C(A) F I=1:1:9 U 51 R *A Q:$ZC<0  S B=B_$C(A),J=J+1
 .I B="MSM-PC/386" S B="MUMPS L-PC"
 .S OK=1 U 0 I '(J#1000) W "."
 I $L(B) U 54 W B
 C 51,54
