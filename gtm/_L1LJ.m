%L1LJ ; [ 08.04.07 08:45 ] [ 28.11.05 09:31 ] [ 28.02.05 17:20 ]
 N %NMF,%XX,A,PID
BG S %NMF="l1lj"_$J
 I $$^%L1ZOS(2,%NMF)
 ZSY "ps -fC mumps > "_%NMF
 I $$^%L1ZOS(10,%NMF)<0 G END
 O %NMF:(REWIND:READONLY)
 L ^listjob:1
 K ^listjob
 F  U %NMF R A Q:$ZEOF  D
 .S PID=$TR($E(A,10,14)," ","") Q:'PID
 .S ^listjob(PID)=""
 C %NMF:(DELETE)
END L  Q
