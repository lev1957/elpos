W4RSTGP1(DT,NZ) ; [ 14.01.24 13:02 ] [ 26.09.23 11:25 ] [ 14.12.20 14:50 ] 
 N (JB,%REM,%ARG,DT,NZ,NOCHILD)
 S NP=0
 S GLZ=$$^W4GL("Z")
 S NP=0
 I $G(NZ) D
 .S N="" F  S N=$O(@GLZ@(DT,N)) Q:N=""  S NP=NP+1 Q:N=NZ
 .I N'=NZ S NP=0
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 S REF=$$^W4REF 
 S NPZ=1
 ;
 S HZ="" F  S HZ=$O(@REF@(DT,HZ)) Q:HZ=""  D
 .S A0=$G(^(HZ))
 .I A0[",^" S NPZ=NPZ+1
 .I $G(NZ),NP,NPZ'=NP Q
 .
 .N W4ORD S W4ORD=$$^W4ORD
 .N NMB S NMB=$$NMB^W4HZMST(HZ)
 .I $$PAPJ^W4PRM,NMB=$$MPTBL^W4MPCHZ!(NMB=$$COUPTBL^W4MPCHZ) Q
 .
 .S HNH=$$HNH^W4HZMST(HZ)
 .S TOTORD=$$TOT^W4HZMST(HZ)
 .S N1="" F  S N1=$O(@W4ORD@(HZ,N1)) Q:N1=""  I N1 D
 ..S A=$G(^(N1))
 ..S PAR=$P(A,"\") Q:'PAR&(PAR'="0")&($E(PAR,1,2)'="0-")
 ..S QN=$P(A,"\",5)
 ..I $P(QN,".",2) S QN=$S(QN<0:-1,1:1)
 ..S SUM0=$P(A,"\",7)-$P(A,"\",6)
 ..S AHNHP=0
 ..S CDN=$P($G(@W4ORD@(HZ,N1+1)),"\")
 ..I $E(CDN)="-",CDN["%" S AHNHP=+$E(CDN,2,20)
 ..S SUM=$J(SUM0*(100-AHNHP)*.01,2,2)
 ..S HNHP=$$HNHP(SUM0,TOTORD,HNH)
 ..S SUM=SUM-HNHP
 ..
 ..D SETVRM(PAR,0,QN,SUM)
 ..
 ..S N2="" F  S N2=$O(@W4ORD@(HZ,N1,N2)) Q:N2=""  I N2 D
 ...I $D(^(N2))<10 D  Q
 ....S A2=$G(^(N2))
 ....S QN=$P(A2,"\",3)
 ....S MH=$P(A2,"\",2)
 ....S SUM0=$J(QN*MH,2,2),SUM=SUM0
 ....I $G(AHNHP) S SUM=$J(SUM0*(100-AHNHP)*.01,2,2)
 ....S HNHP=$$HNHP(SUM0,TOTORD,HNH)
 ....S SUM=SUM-HNHP
 ....D SETVRM(PAR,N2,QN,SUM)
 ...
 ...S N3=""  F  S N3=$O(@W4ORD@(HZ,N1,N2,N3)) Q:N3=""  I N3 D
 ....S A3=$G(^(N3))
 ....I $P(A3,"\") S CD=$P(A3,"\")
 ....E  S CD=$P(A3,"\",4)
 ....S QN=$P(A3,"\",3)
 ....S MH=$P(A3,"\",7)
 ....S SUM0=$J(QN*MH,2,2)
 ....Q:CD=""
 ....S SUM=SUM0
 ....I $G(AHNHP) S SUM=$J(SUM0*(100-AHNHP)*.01,2,2)
 ....S HNHP=$$HNHP(SUM0,TOTORD,HNH)
 ....S SUM=SUM-HNHP
 ....D SETVRM(PAR,CD,QN,SUM)
 Q
 ;
 ;
HNHP(SUM0,TOTORD,HNH) ;
 I '$G(TOTORD) Q 0
 Q $J(HNH/TOTORD*SUM0,2,2)
 ;
SETVRM(PAR,CDT,QN,SUM) ; 
 I '$G(NOCHILD) D  Q
 .S @VRM@("PAR",PAR,CDT,"QN")=$G(@VRM@("PAR",PAR,CDT,"QN"))+QN
 .S @VRM@("PAR",PAR,CDT,"SUM")=$G(@VRM@("PAR",PAR,CDT,"SUM"))+SUM
 ;
 I $G(CDT) S PAR=CDT
 S @VRM@("PAR",PAR,"QN")=$G(@VRM@("PAR",PAR,"QN"))+QN
 S @VRM@("PAR",PAR,"SUM")=$G(@VRM@("PAR",PAR,"SUM"))+SUM
 Q
 
 
 
 
 
 
 
 
 
 
 
