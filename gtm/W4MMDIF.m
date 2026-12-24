W4MMDIF(T1,T2) ; [ 13.11.18 16:29 ] [ 
 N (T1,T2)
 D
 .I T1["," S T1=+T1*24*3600+$P(T1,",",2) Q
 .I T2["," S T2=+T2*24*3600+$P(T2,",",2) Q
 .I T1?6N.N S T1=$E(T1,1,5)*24*3600+$TR($E(T1,6,10)," ",0) Q
 .I T2?6N.N S T1=$E(T2,1,5)*24*3600+$TR($E(T2,6,10)," ",0) Q
 .I T1[".",T1[":" S T1=$$T2S(T1)
 .I T2[".",T2[":" S T2=$$T2S(T2)
 ;
 S DIF=T2-T1
 Q DIF\60
 ;
T2S(T) ;
 S T1=$$SP1^%L1FRM(T) 
 N DT,SHAA S DT=$$^%L1DC($P(T," "),3)
 S SHAA=$P(T," ",2)
 S T=DT_(SHAA*3600+($P(SHAA,":",2)*60))
 Q R
