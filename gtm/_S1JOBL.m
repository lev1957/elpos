%S1JOBL ; [ 21.10.06 17:27 ] [ 14.12.05 07:44 ] [ 23.03.05 10:24 ]
 N FN,I,PID,DEV,NAME
 S FN="s1j"_$J
 ZSY "rm -f "_FN
 ZSY "ps -A > "_FN
 D GET^%L1OS(FN)
 C FN:DELETE
 S %L3MYDVN=$$^%L3MYDVN
 K ^s1job(%L3MYDVN)
 F I=1:1 Q:'$D(^TMPS111($J,I))  D
 .N A S A=$G(^(I)) Q:A=""
 .S PID=$TR($E(A,1,5)," ")
 .S DEV=$TR($E(A,7,14)," ")
 .S NAME=$TR($E(A,24,40)," ")
 .S ^s1job(%L3MYDVN,NAME,PID)=DEV
 Q
