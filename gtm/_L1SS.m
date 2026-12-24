%L1SS ; [ 09.02.24 07:18 ] [ 22.03.21 14:36 ] [ 21.10.06 17:56 ] 
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
BG D FRM
 ;
S2V X %chista
 S %S2V("NOHB")=""
 S %S2V("PROG")="VIEW^%L1SS"
 S %S2V("TXT1")=" TO SHOW TEXT OF PROGRAMM OR FULL STATUS PRESS <F9> "
 D ^%S2VIEW
 K ^TMPS111($J),^l1ss($J) Q
 ;
VIEW N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,U,%MET,zl) D ^%L1C
 W %CLI D W^%S2VIEW(U,1,80) X %XCL
 S %GET=" SHOW PROGRAMM -1 , FULL STATUS -2 , STACK - 3 , KILL JOB - 0 "
 S %GETIN=1 D NE^%L1GET I %TO="END" Q
 ;
 I %S=1 D TV^%L1FL($P($$SPL^%L1FRM($E(^TMPS111($J,U),23,40))," ")) Q
 ;
 I %S=2 D  Q
 .Q:'U  S %NMF=$G(^l1ss($J,U,"NMF")),%NMF1=1 Q:%NMF=""
 .K ^S999($J) S MAC1="^TMPS111($J)",MAC2="^S999($J)" D ^%S1GC1
 .K ^TMPS111($J) D ^%L1TS
 .S %S2V("NOHB")=""
 .S %S2V("TXT1")=" PRESS <ESC> TO EXIT "
 .S PRT=$J D IN^%S2V
 .K ^TMPS111($J)
 .S MAC2="^TMPS111($J)",MAC1="^S999($J)" D ^%S1GC1
 .K ^S999($J)
 ;
 I %S=3 D  Q
 .S %NMF=$G(^l1ss($J,U,"NMF")),%NMF1=1 Q:%NMF=""
 .C %NMF K ^VRM($J) I '$$SIZE^%L1ZOS(%NMF) G M2
 .O %NMF:(READONLY:REWIND)
 .S %I1=0,%PRS=0 F %I=1:1 U %NMF:(TERMINATOR=$C(13,10,26,27)) R %STRING Q:$ZEOF  D
 ..I %STRING[" ($ZINTER" S %PRS=1
 ..I %PRS S %I1=%I1+1,^VRM($J,%I1)=$P(%STRING," ")
 .C %NMF U $P
M2 .S MAC="^VRM($J)" S %L1("EU")=2,%L1("BE")=6
 .S %L1("T2")=" S %SAY="" [""_$$FUNC^%UCASE($ZG)_""]   "" X %XMSGV"
 .S %L1("TXT1")="$P(%NXS,""~"")_$J("""",15-$L($P(%NXS,""~"")))"
 .X %chista S %L1("NOHB")=""
 .D ^%L1NU I FLAG'="" K ^VRM($J) Q
 .S %L1("IND")=INDEX
 .S INDEX=@MAC D POISK^%L1ER(INDEX)
 .G M2
 ;
 I %S=0 D  Q
 .S %Q("Z")="ARE YOU SHURE" D N^%S1ASK Q:'YES
 .ZSY "kill "_$TR($E(^TMPS111($J,U),1,5)," ","")
 .I $G(zl) S $E(^S2VTMPS111($J,zl,U),66,79)="-- KILLED --"
 .S %MET="TMPS111"
 Q
FRM ;
 N %NMF,%NMF0,%NMF1,%NM,%IO,I,A,B,PID,%NAME,%REF,%DEV
 S %NMF="l1ss"_$J
 S %IO=$I
 I $$^%L1ZOS(2,%NMF)
 ZSY "ps -fC mumps > "_%NMF
 I $$^%L1ZOS(10,%NMF)<0 G S2V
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
 .S I=I+1,CONT=$E(A,10,14)_"  "_$E(A,25,39)_"  "_%NAME_$J("",15-$L(%NAME))_"  "_%REF_$J("",23-$L(%REF))_"  "_%DEV
 .S ^TMPS111($J,I)=$E(CONT,1,800)
 .S ^l1ss($J,I,"NMF")=%NMF1
 I $$^%L1ZOS(2,%NMF)
 Q
KLJ(NMPROG) ;
 N ST
 S ST=$$WHATNMB(NMPROG) ;
 ;
 I 'ST Q 0
 ZSY "kill "_$P(ST,"~",2)
 Q 1
 ;
 ;
WHATNMB(NMPROG) ;
 N A,U,I,PROG K ^TMPS111($J)
 D FRM S U=0
 ;
 F I=1:1 Q:'$D(^TMPS111($J,I))  D
 .S A=$G(^(I))
 .S PROG=$P($P($E(A,25,50)," "),"^",2) Q:PROG?.P
 .I PROG=NMPROG S U=I
 I 'U Q 0
 S A=$G(^TMPS111($J,U)) K ^TMPS111($J),^l1ss($J)
 Q U_"~"_$TR($$SP1^%L1FRM(A)," ","~")
 
 
 
 
