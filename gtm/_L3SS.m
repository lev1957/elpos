%L3SS ; [ 28.03.07 13:04 ] [ 21.10.06 17:56 ] [ 09.05.06 06:57 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
BG D FRM
 Q
 ;
FRM ;
 N %NMF,%NMF0,%NMF1,%NM,%IO,I,A,B,PID,%NAME,%REF,%DEV
 S %NMF="l1ss"_$J
 S %IO=$I
 I $$^%L1ZOS(2,%NMF)
 ZSY "ps -fC mumps > "_%NMF
 I $$^%L1ZOS(10,%NMF)<0 Q
 O %NMF:(REWIND:READONLY)
 S I=2 K ^TMPS111($J),^l1ss($J)
 S ^TMPS111($J,1)="PID   STIME TTY       ROUTINE NAME     GLOBAL REFERENCE        OWN DEVICES     "
 S ^TMPS111($J,2)="----  ----- --------  ---------------  ----------------------  --------------- "
 F  U %NMF R A Q:$ZEOF  D
 .S PID=$TR($E(A,10,14)," ","") Q:'PID
 .S %NMF0="GTM_JOBEXAM.ZSHOW_DMP_"_PID_"_"
 .ZSY "rm -f "_%NMF0_"*"
 .ZSY $$^%L1ENVAR("gtm_dist")_"/mupip intrpt "_PID
 .S %NMF1=$$^%L1ZOS(13,%NMF0_"*") Q:'$L(%NMF1)
 .Q:%NMF1'[%NMF0
 .I '$$SIZE^%L1ZOS(%NMF1) Q
 .O %NMF1:(REWIND:READONLY)
 .S %NAME="",%REF="",%DEV=""
 .F  U %NMF1 R B Q:$ZEOF  D
 ..I $E(B,1,11)="$ZPOSITION=" S %NAME=$P(B,"=",2)
 ..I $E(B,1,11)="$REFERENCE=" S %REF=$P(B,"=",2)
 ..I B[" OPEN RMS",B'["GTM_JOBEXAM" S %DEV=%DEV_$S($L(%DEV):",",1:"")_$P(B," ")
 .C %NMF1 ;;:DELETE
 .F %NM="%NAME","%REF","%DEV" S @%NM=$TR(@%NM,"""","")
 .S I=I+1,^TMPS111($J,I)=$E(A,10,14)_"  "_$E(A,25,39)_"  "_%NAME_$J("",15-$L(%NAME))_"  "_%REF_$J("",23-$L(%REF))_"  "_%DEV
 .S ^l1ss($J,I,"NMF")=%NMF1
 ;
 I $$^%L1ZOS(2,%NMF)
 U 0:(NOECHO:NOWRAP) W !! F I=1:1 Q:'$D(^TMPS111($J,I))  W ^(I),!
 K ^TMPS111($J),^l1ss($J)
 Q
KLJ(NMPROG) ;
 N ST
 S ST=$$WHATNMB(NMPROG) ;
 I 'ST Q 0
 ZSY "kill "_$P(ST,"~",2)
 Q 1
WHATNMB(NMPROG) ;
 N A,U,I,PROG K ^TMPS111($J)
 D FRM S U=0
 F I=1:1 Q:'$D(^TMPS111($J,I))  D
 .S A=$G(^(I))
 .S PROG=$P($P($E(A,25,50)," "),"^",2) Q:PROG?.P
 .I PROG=NMPROG S U=I
 I 'U Q 0
 S A=$G(^TMPS111($J,U)) K ^TMPS111($J),^l1ss($J)
 Q U_"~"_$TR($$SP1^%L1FRM(A)," ","~")
