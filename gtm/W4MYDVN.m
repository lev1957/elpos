W4MYDVN(STAM) ; [ 24.06.26 13:23 ] [ 21.11.22 11:31 ] [ 14.11.22 08:42 ] 
 S JB=+$G(JB)
 N IND N JB0 S JB0=JB N JB S JB=$P(JB0,".")
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^W4MYDVN"
 I '$G(JB) Q $J
 I '$G(%REM) S %REM=$$GETP^%W1PRM("REM")
 S:$G(%REM)="" %REM=0
 I %REM?1N.N1".".E,$G(@$$^W4DEVI@(%REM)) Q $G(@$$^W4DEVI@(%REM))  
 ;
 S IND=$S(%REM:%REM,1:$J)
 N ER S ER=0
 N J F J=1:1:$L(IND) I $E(IND,J)'?1N,$E(IND,J)'="." S ER=1
 I ER Q $J
 ;
 I '$D(@$$^W4MAIN("devp")@(IND)) D INIT
 N A S A=$G(@$$^W4MAIN("devp")@(IND))
 I A="",$$GETP^%W1PRM("TSAUTO") S A=1
 I A="",$G(STAM)'=1 S A=$J
 Q A
 ;
INIT ;
 N N,IP K @$$^W4MAIN("devp")
 S N="" F  S N=$O(@$$^W4PLUK@(N)) Q:N=""  D
 .S IP=$G(@$$^W4DEV@(N)) Q:'IP
 .;;I IP="2.55.118.175" S N=25
 .S @$$^W4MAIN("devp")@(IP)=N
 Q
 ; 
ER ; 
 I $G(JB)="" S JB=0
 N I S I=+$H_$TR($J($P($H,",",2),5)," ",0)
 S ^W4MYDVER(JB,I,"IND")=$G(IND)
 S ^W4MYDVER(JB,I,"REM")=$G(%REM)
 S ^W4MYDVER(JB,I,"A")=$G(A)
 S ^W4MYDVER(JB,I,"ZS")=$ZS
 D SVER^%L1X
 Q $J
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
