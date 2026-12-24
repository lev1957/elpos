%L12 ;10 --> 2 ;                  [ 15.08.01  1:46 PM ] [ 14.08.01 10:29 AM ] [ 12/13/97 10:39 PM ]
 N (%XMSG,%UPRCOD,%N1,%N2,%ER)
 S %ER=0 I '$D(%N1) S %ER=1 Q
 I %N1'?1N.N S %ER=1 Q
 S N=%N1
I K B S B(1)=1,J=1
C S A=1 F I=1:1 Q:(A*2)>N  S A=A*2 S B(J)=B(J)_0
 S N=N-A I N<2 S J=J+1 S B(J)=N G M
 S J=J+1,B(J)=1 G C
M S B1=0 F J1=1:1:J S B1=B1+B(J1)
 S %N2=B1
 Q
102(%N1) D %L12 I %ER Q -1
 Q %N2
162(%N1) S @("%N1=$$^%L1ZH("""_%N1_""")") D %L12 I %ER Q -1
 Q %N2
210(%N1) ;
 N %I,%I1 S %I1=-1,%N2=0
 F %I=$L(%N1):-1:1 S %I1=%I1+1 I $E(%N1,%I) S %N2=%N2+(2**%I1)
 Q %N2
