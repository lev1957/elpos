%L16 ;10 --> 16 ; [ 06.08.25 16:20 ] [ 12/13/97 10:39 PM ] [ 06/02/93 12:41 AM ]
 ;N (%XMSG,%UPRCOD,%N1,%N2,%ER)
 S %ER=0 I '$D(%N1) S %ER=1 Q
 I %N1'?1N.N S %ER=1 Q
 S ST="0,1,2,3,4,5,6,7,8,9,A,B,C,D,E,F"
 S N=%N1
 I N<10 S %N2=N Q
 I N>10,N<16 S %N2=$P(ST,",",N+1) Q
 S B="" S J=0
MM S OST=N#16
 S J=J+1 S B=$P(ST,",",OST+1)_B
 S N=N-OST\16 I N>16 G MM
 S J=J+1 S %N2=$P(ST,",",N+1)_B
 Q
 ;
1610(%N1) Q $$FUNC^%HD(%N1)
1016(%N1) Q $$FUNC^%DH(%N1)
 
