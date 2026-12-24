W4CHKDBL(HZM,PR) ; [ 20.10.16 16:00 ] [ 19.10.16 18:18 ] [ 18.10.16 17:38 ] [
 N (JB,%ARG,HZM,PR)
 S A1=$G(@$$^W4ORD@(HZM,1))
 S TM1=$G(@$$^W4ORD@(HZM,"ST",1))
 S A2=$G(@$$^W4ORD@(HZM,2))
 S TM2=$G(@$$^W4ORD@(HZM,"ST",2))
 S A3=$G(@$$^W4ORD@(HZM,3))
 S TM3=$G(@$$^W4ORD@(HZM,"ST",3))
 ;
 S OK=0
 S N=3 F  S N=$O(@$$^W4ORD@(HZM,N)) Q:N=""  I N D
 .S A=$G(^(N))
 .S TMA=$G(@$$^W4ORD@(HZM,"ST",N))
 .S TM0=$G(@$$^W4ORD@(HZM,"ST",N-1))
 .I $$EQ(A,A1,N,1),TMA=TM1 D
 ..S N1=$O(@$$^W4ORD@(HZM,N))
 ..I N1 D
 ...S B=$G(@$$^W4ORD@(HZM,N1))
 ...S TMB=$G(@$$^W4ORD@(HZM,"ST",N1))
 ...I $$EQ(B,A2,N1,2),TMB=TM2 D
 ....S N2=$O(@$$^W4ORD@(HZM,N1)) I N2 D
 .....S C=$G(@$$^W4ORD@(HZM,N2))
 .....S TMC=$G(@$$^W4ORD@(HZM,"ST",N2))
 .....I $$EQ(C,A3,N2,3),TMC=TM3 D
 ......I '$$CHANGETIME(N) Q
 ......D VIB(N)
 Q
 ;
VIB(N) ;
 N N0 S N0=N
 N DBLORD S DBLORD=$$^W4GL("DBLORD")
 S @DBLORD@(HZM)=$G(@$$^W4ORD@(HZM))
 I $G(PR) W HZM_" "_$G(^(HZM)),!
 N NN,END,TM,ST,ST1
 S NN=N-1,END=0
 ;
 F  S NN=$O(@$$^W4ORD@(HZM,NN)) Q:NN=""  D  Q:END
 .S ST=$G(^(NN))
 .S TM=$G(@$$^W4ORD@(HZM,"ST",NN))
 .I TM'=$G(@$$^W4ORD@(HZM,"ST",NN-N+1)) S END=1 Q
 .S ST1=$G(@$$^W4ORD@(HZM,NN-N+1))
 .I '$$EQ(ST,ST1,NN,NN-N+1) S END=1 Q
 .I $G(PR)=2 W $G(@$$^W4ORD@(HZM,NN)),!
 .S @DBLORD@(HZM,NN)=$G(@$$^W4ORD@(HZM,NN))
 .S N0=NN
 S N=N0
 Q
 ;
 ;
CHANGETIME(N) ;
 N OK,TM S OK=0
 N I F I=2:1:N-1 D  Q:OK
 .S TM=$G(@$$^W4ORD@(HZM,"ST",I)) Q:TM=""
 .I $$SPA^%L1FRM(TM)'=$$SPA^%L1FRM(TM1) S OK=1
 Q OK
 ;
EQ(ST1,ST2,NN,N) ;
 I $P(ST1,"\",1,8)'=$P(ST2,"\",1,8) Q 0
 N N1,N2,OK
 N GL S GL=$$^W4ORD_"("_HZM_")"
 ;
 N ST1,ST2
 S OK=1
 S N1="" F  S N1=$O(@GL@(NN,N1)) Q:N1=""  D  Q:'OK
 .S ST1=$P($G(^(N1)),"\",1,4)
 .S ST2=$P($G(@GL@(N,N1)),"\",1,4)
 .I ST1'=ST2 S OK=0 Q
 .S N2="" F  S N2=$O(@GL@(NN,N1,N2)) Q:N2=""  D  Q:'OK
 ..S ST1=$P($G(^(N2)),"\",1,6)
 ..S ST2=$P($G(@GL@(N,N1,N2)),"\",1,6)
 ..I ST1'=ST2 S OK=0 Q
 Q OK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
