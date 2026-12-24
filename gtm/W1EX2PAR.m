W1EX2PAR ; TASHLUM BASHRAI                           [ 27.03.23 15:53 ] [ 26.03.23 18:41 ] [ 04.02.19 17:56 ] 
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER"
 D ^%L1TS
 S FL="/home/gtmuser/bmb7.txt"
 O FL:(REWIND:READONLY)
 S DEP10="",GR10="",NGR=$O(^PARSUG(9999999),-1),NDEP=$O(^DEP(99999),-1)
 S NSP=$O(^W4SPK(9999999),-1)
 ;
 S DLM=$C(9)
 ;;K ^PAR,^PARSUG,^DEP
 ;
 F  U FL R A Q:$ZEOF  D
 .U 0 W A,!
 .S PAR=$P(A,DLM,3) Q:'PAR
 .S PAR=$E(PAR,$L(PAR)-7,$L(PAR))
 .S NM=$TR($P(A,DLM,2),$C(13),"")
 .S NM=$$UCASE(NM)
 .S PAR1=$$UCASE($TR($P(A,DLM,1),"-",""))_" "_$$U2L(NM)
 .S PAR1=$TR(PAR1,"="," ")
 .S PAR1=$$SP1^%L1FRM(PAR1)
 .S PAR1=$$SPA^%L1FRM(PAR1)
 .;;S DEP1=$$U2L($P(A,DLM,4))
 .;;I $$NEWDEP(DEP1),$L(DEP1) D
 ..S NDEP=NDEP+1
 ..S ^DEP(NDEP)=DEP1
 ..S DEP10=DEP1
 .S GR1=$$U2L($P(A,DLM,8))
 .S GR1=$TR(GR1,$C(13),"")
 .;
 .;
 .S NGR=$$GR(GR1)
 .I 'NGR D
 ..S NGR=NGR+1
 ..S ^PARSUG(NGR)=GR1
 ..I NDEP S ^PARSUG(NGR,1)=NDEP
 ..S GR10=GR1
 .S MHAL=$P(A,DLM,5)
 .S $P(^MLPAR(PAR,1),"\",10)=MHAL
 .S MH=$P(A,DLM,6)
 .S ^PAR(PAR)=PAR1_"**"_MH
 .S $P(^PAR(PAR),"**",5)=NGR
 .S $P(^PAR(PAR),"**",11)=0 ;;"G"
 .
 .S SPK1=$$U2L($P(A,DLM,7))
 .S SPK1=$TR(SPK1,$C(13),"")
 .S SPK=$$SPK(SPK1)
 .I 'SPK S NSP=NSP+1,^W4SPK(NSP)=SPK1
 C FL
 Q
 ;
U2L(RKV) ;
 Q $$INVH^%L1FRM($TR(RKV,TS1,TS0))
 ;
ER ;
 U 0 W $ZS,!
 C FL
 Q
 ;
NEWDEP(DEP1) ;
 N OK S OK=1
 N N S N="" F  S N=$O(^DEP(N)) Q:N=""  D  Q:'OK
 .I $$SPA^%L1FRM(^(N))=$$SPA^%L1FRM(DEP1) S OK=0
 Q OK
 ;
GR(GR1) ;
 N OK S OK=0
 N N S N="" F  S N=$O(^PARSUG(N)) Q:N=""  D  Q:OK
 .I $$SPA^%L1FRM(^(N))=$$SPA^%L1FRM(GR1) S OK=N
 Q OK
 ;
SPK(SPK1) ;
 N OK S OK=0
 N N S N="" F  S N=$O(^W4SPK(N)) Q:N=""  D  Q:OK
 .I $$SPA^%L1FRM(^(N))=$$SPA^%L1FRM(SPK1) S OK=N
 Q OK
 ;
UCASE(NM) ; 
 N NM1,J S NM1="" 
 F J=1:1:$L(NM) D
 .S NM1=NM1_$S($A(NM,J)<97!($A(NM,J)>122):$E(NM,J),1:$C($A(NM,J)-32))
 Q NM1 
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
