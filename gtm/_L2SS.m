%L2SS ; [ 22.10.25 18:30 ] [ 
 N (%BROWSER) S %NMF="l1ss"_$J N $ZT
 S %IO=$I
 I $$^%L1ZOS(2,%NMF)
 ZSY "ps -fC mumps > "_%NMF
 O %NMF:(REWIND:READONLY)
 S I=2 K ^TMPS111($J),^l1ss($J)
 S ^TMPS111($J,1)="PID   STIME TTY       ROUTINE NAME     GLOBAL REFERENCE        OWN DEVICES     "
 S ^TMPS111($J,2)="----  ----- --------  ---------------  ----------------------  --------------- "
 ;
 F  U %NMF R A Q:$ZEOF  D
 .S PID=$TR($E(A,10,14)," ","") Q:'PID
 .S %NMF0="GTM_JOBEXAM.ZSHOW_DMP_"_PID_"_"
 .ZSY "rm -f "_%NMF0_"*"
 .ZSY "mupip intrpt "_PID
 .
 .S %NMF1=$$^%L1ZOS(13,%NMF0_"*") Q:'$L(%NMF1)
 .Q:%NMF1'[%NMF0
 .
 .O %NMF1:(REWIND:READONLY)
 .S %NAME="",%REF="",%DEV=""
 .F  U %NMF1 R B Q:$ZEOF  D
 ..I $E(B,1,11)="$ZPOSITION=" S %NAME=$P(B,"=",2)
 ..I $E(B,1,11)="$REFERENCE=" S %REF=$P(B,"=",2)
 ..I B[" OPEN RMS",B'["GTM_JOBEXAM" S %DEV=%DEV_$S($L(%DEV):",",1:"")_$P(B," ")
 .C %NMF1
 .
 .F %NM="%NAME","%REF","%DEV" S @%NM=$TR(@%NM,"""","")
 .S I=I+1,^TMPS111($J,I)=$E(A,11,14)_"  "_$E(A,25,39)_"  "_%NAME_$J("",15-$L(%NAME))_"  "_%REF_$J("",23-$L(%REF))_"  "_%DEV
 .S ^l1ss($J,I,"NMF")=%NMF1
 ;
 I $D(%BROWSER) D  G END
 .U $P F I=1:1 Q:'$D(^TMPS111($J,I))  D
 ..S A=$G(^(I))
 ..S A=$$SP1^%L1FRM(A)
 ..S A=$TR(A," ",$C(9))
 ..W A,!
 ;
 I $$^%L1ZOS(2,%NMF)
 O %NMF:(NEWVERSION:WRITE)
 U %NMF F I=1:1 Q:'$D(^TMPS111($J,I))  W ^(I),!
 C %NMF
 ZSY "vi "_%NMF
 I $$^%L1ZOS(2,%NMF)
 ;
END ;;K ^TMPS111($J),^l1ss($J) Q
 
 
 
 
 
 
 
 
 
 
