W4DELST(GLB,SH) ; [ 18.03.19 14:18 ] [ 17.04.16 09:29 ] [ 20.05.15 10:51 ] 
 D DEL^%L1GSEQ(GLB,SH)
 N IN,N
 F IN="ST","BIT","MRG","HNH","HNHP","MVTO","MVFROM","TOAI","TS","FROM" D
 .S N=SH F  S N=$O(@GLB@(IN,N)) Q:N=""  D
 ..M ^(N-1)=^(N) K ^(N)
 Q
 
 
