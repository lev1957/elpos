W3TF2PAR(MSD) ; [ 29.12.21 12:31 ] [ 06.07.10 11:34 ] [ 17.06.10 11:20 ] 
 I $ZG["/maf" W "IT'S MAFINS",! Q
 I $ZG["/mumps.gld" W "IT'S MUMPS",! Q
BG N SUG,NP
 K ^PAR1,^PARSUG1
 S SUG="" F  S SUG=$O(^P1TFRA(MSD,SUG)) Q:SUG=""  D
 .D SETPARSUG(SUG)
 K ^PARSUG M ^PARSUG=^PARSUG1 K ^PARSUG1
 ;
 S SUG="" F  S SUG=$O(^P1TFRA(MSD,SUG)) Q:SUG=""  D
 .S NP="" F  S NP=$O(^P1TFRA(MSD,SUG,NP)) Q:NP=""  D
 ..S PAR=$G(^(NP)) Q:PAR=""
 ..Q:'$D(^PARSUG(SUG))
 ..Q:'$D(^PAR(PAR))
 ..D SETPAR(PAR)
 ..
 ..I $D(^P1EZI(PAR))>9 D
 ...S TSF="" F  S TSF=$O(^P1EZI(PAR,TSF)) Q:TSF=""  D
 ....I $D(^PAR(TSF)) D SETPAR(TSF)
 ..
 ..I $D(^P1EZR(PAR))>9 D
 ...S TSF="" F  S TSF=$O(^P1EZR(PAR,TSF)) Q:TSF=""  D
 ....I $D(^PAR(TSF)) D SETPAR(TSF)
 ..
 ..I $D(^P1EZA(PAR))=11 D
 ...S SET="" F  S SET=$O(^P1EZA(PAR,SET)) Q:SET=""  D
 ....S NSET=$E(SET,2,10) Q:'NSET
 ....S TSF="" F  S TSF=$O(^P1SETA(NSET,TSF)) Q:TSF=""  D
 .....I $D(^PAR(TSF)) D SETPAR(TSF)
 ..
 ..I $D(^P1EZT(PAR))=11 D
 ...S SET="" F  S SET=$O(^P1EZT(PAR,SET)) Q:SET=""  D
 ....W !,"SET="_SET_"  PAR="_PAR,!
 ....S NSET=$E(SET,2,10) Q:'NSET
 ....S TSF="" F  S TSF=$O(^P1SETA(NSET,TSF)) Q:TSF=""  D
 .....I $D(^PAR(TSF)) D SETPAR(TSF)
 ;
 K ^PAR M ^PAR=^PAR1 K ^PAR1
 S N="" F  S N=$O(^P1EZI(N)) Q:N=""  D
 .I '$D(^PAR(N)) D
 ..S N1="" F  S N1=$O(^P1EZ(N1)) Q:N1=""  K ^P1EZ(N1,N)
 ..K ^P1EZI(N)
 ;
 S N="" F  S N=$O(^P1EZA(N)) Q:N=""  D
 .I '$D(^PAR(N)) K ^P1EZA(N)
 S N="" F  S N=$O(^P1EZT(N)) Q:N=""  D
 .I '$D(^PAR(N)) K ^P1EZT(N)
 S N="" F  S N=$O(^P1EZR(N)) Q:N=""  D
 .I '$D(^PAR(N)) K ^P1EZR(N)
 S N="" F  S N=$O(^P1EZH(N)) Q:N=""  D
 .I '$D(^PAR(N)) K ^P1EZH(N)
 ;
 I '$D(^P1PARSID) D
 .M ^P1PARSID=^P1TFRA(MSD)
 ;
 S N="" F  S N=$O(^PAR(N)) Q:N=""  D
 .S SUG=$$SUG^W4P(N) Q:'SUG
 .I '$D(^PARSUG(SUG)) Q
 .S NP=$O(^P1PARSID(SUG,999999),-1)
 .I '$$SRCPAR(SUG,N) S NP=NP+1,^P1PARSID(SUG,NP)=N
 ;
 M ^PARSUG=^PARSUG1
 S I=$O(^P1KVZSID(99999),-1)
 S N="" F  S N=$O(^PARSUG(N)) Q:N=""  D
 .I '$$SRCSUG(N) S I=I+1,^P1KVZSID(I)=N
 ;
 M ^P1TFRA(MSD+4000)=^P1TFRA(MSD)
 D SETA
 Q
SRCSUG(SUG) ;
 N OK S OK=0
 N N S N="" F  S N=$O(^P1KVZSID(N)) Q:N=""  I $G(^(N))=SUG S OK=N Q
 Q OK
SRCPAR(SUG,PAR) ;
 N OK S OK=0
 N N S N="" F  S N=$O(^P1PARSID(SUG,N)) Q:N=""  I $G(^(N))=PAR S OK=N Q
 Q OK
SETPAR(PAR) ;
 ;;B:PAR["35."
 N NM,CD
 S NM=$P(^PAR(PAR),"**")
 I NM?1N.N Q
 S CD=$$SPA^%L1FRM($P(NM,"-",$L(NM,"-")))
 I CD?1N.N D
 .S NM=$P(NM,"-",1,$L(NM,"-")-1)
 .S NM=$TR(NM,"{}","()")
 .S ^PAR1(PAR)=NM_"**"_$P(^PAR(PAR),"**",2,30)
 .S ^PAR1(PAR,"CD")=CD
 N SUG S SUG=$$SUG^W4P(PAR)
 D SETPARSUG(SUG)
 I CD'?1N.N M ^PAR1(PAR)=^PAR(PAR)
 Q
SETPARSUG(SUG) ;
 Q:'SUG  Q:'$D(^PARSUG(SUG))
 M ^PARSUG1(SUG)=^PARSUG(SUG)
 N A S A=^PARSUG1(SUG)
 S A=$$SPA^%L1FRM(A)
 S A=$$RPL^%L1FRM(A,^[$$^W3MAIN]W3MSD(4000+MSD),"")
 S A=$$SPA^%L1FRM(A)
 I $E(A,$L(A))="-" S A=$E(A,1,$L(A)-1)
 I $E(A)="-" S A=$E(A,2,$L(A))
 S ^PARSUG1(SUG)=A
 Q
SETA ;
 K MS N N,NS,SET
 S N="" F  S N=$O(^P1EZA(N)) Q:N=""  D
 .S NS="" F  S NS=$O(^P1EZA(N,NS)) Q:NS=""  D
 ..S SET=$E(NS,2,6) Q:SET=""  S MS(SET)=""
 S N="" F  S N=$O(^P1EZT(N)) Q:N=""  D
 .S NS="" F  S NS=$O(^P1EZT(N,NS)) Q:NS=""  D
 ..S SET=$E(NS,2,6) Q:SET=""  S MS(SET)=""
 ;
 S SET="" F  S SET=$O(^P1SETA(SET)) Q:SET=""  I '$D(MS(SET)) K ^P1SETA(SET)
 Q
 
