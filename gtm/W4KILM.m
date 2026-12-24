W4KILM ; [ 16.04.09 14:51 ] [ 09.04.09 14:50 ] [ 30.05.04 13:36 ]
 N (JB,%REM,%ARG)
 I '$D(P1KILM) S P1KILM="K"
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N %NMF,A,SH,MSF,PPID
 S %NMF="l1kill"_$J
 I $$^%L1ZOS(2,%NMF)
 ZSY "ps -fC libht > "_%NMF
 I $$^%L1ZOS(10,%NMF)<0 G END
 O %NMF:(REWIND:READONLY)
 K @$$^W4MAIN("TMPS111")
 F  U %NMF R A Q:$ZEOF  D
 .S SH=$O(@$$^W4MAIN("TMPS111")@(9999),-1)+1
 .S PID=$TR($E(A,9,14)," ","") Q:'PID
 .S PPID=$TR($E(A,16,20)," ","")
 .S MSF=$P($E(A,50,120)," ",2)
 .S @$$^W4MAIN("TMPS111")@(SH)=MSF_" oetqn"
 .S @$$^W4MAIN("TMPS111")@(SH,"PID")=PID
 .S @$$^W4MAIN("TMPS111")@(SH,"PPID")=PPID
 .S @$$^W4MAIN("TMPS111")@(SH,"MSF")=MSF
 C %NMF
 I $$^%L1ZOS(2,%NMF)
END Q
