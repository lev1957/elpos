%S2ERGS ; [ 03.03.21 10:34 ] [ 06.07.03 09:03 ] [ 21.05.03 12:37 ] 
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S RPCL=48,RCRT=20 K ^TMPS111($J)
 U $P:(NOECHO:NOWRAP)
 D ^%L1CERGS
Z0 W #!!,"DEVICE (0,3):" S %S="0",%LS=1,CIST="03" D ^%ZMSL Q:%S=""  S USTR=%S
Z1 W !!,"PERIOD (DAYS) :" S %S="0",%LS=3 D ^%ZMSL G:$G(%TO)="END" Z0
 G:%S="" Z0 I %S="?" W !?3,"ENTER NUMBER OF DAYS TO BACK FROM TODAY ( 0 - TODAY) " G Z1
 I %S'?1N.N W *7,"   ???" G Z1
 S DAY=%S
Z2 S UCI=0
Z3 S %S="" W !!,"PROGRAMM NAME <ALL> :" D ^%ZMSL G:$G(%TO)="END" Z2
 S PROG=%S I $E(PROG,$L(PROG))="*" S PROG=$E(PROG,1,$L(PROG)-1)
 E  S PROG=PROG_" "
Z4 ;
 S DAT1=+$H-DAY-1 S %H=DAT1+1
 K ^TMPS111($J)
 D W($J("",12)_$$^%L1DC(%H,1)_"  -  "_$$^%L1DC($H,1))
 K ^s2ergs($P)
 S N=DAT1 F  S N=$O(^%ERGS(N)) Q:N=""  Q:N>+$H  I $D(^(N))>9 D W(""),W($$^%L1DC(N,1),2) D
 .S N1="" F  S N1=$O(^%ERGS(N,N1)) Q:N1=""  I N1_" "[PROG D W(""),W(N1,5) D
 ..S ^s2ergs($P,N1)=""
 ..S N2="" F  S N2=$O(^%ERGS(N,N1,N2)) Q:N2=""  I $L($G(^(N2))) D W($G(^(N2)),15)
 S %S2V("NOHB")=""
 S %S2V("PROG")="VIEW^%S2ERGS"
 D ^%S2VIEW
 Q
W(TXT,SM) ;
 S ^TMPS111($J,$O(^TMPS111($J,99999),-1)+1)=$J("",$G(SM))_TXT
 Q
W1(TXT,SM) ;
 S ^S222($J,$O(^S222($J,99999),-1)+1)=$J("",$G(SM))_TXT
 Q
 ;
VIEW ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,U) D ^%L1C
 K ^S999($J),^S222($J)
 M ^S999($J)=^TMPS111($J)
 N A,B,I,N,N1,N2,N3 S A=$$SPA^%L1FRM($G(^TMPS111($J,U)))
 ;
 I $P(A,".")'?."%"1U.UN Q
 S B="" F I=U:-1:1 S B=$$SPA^%L1FRM($G(^(I))) Q:B?2N1"."2N1"."2N
 Q:'B
 S %S2V("TXT1")=" "_A_" "_B_" "
 ;
 S N=$$^%L1DC(B,3),N1=A
 S N2="" F  S N2=$O(^%ERGS(N,N1,N2)) Q:N2=""  I $D(^(N2))>9 D W1($G(^(N2)),15) D
 .S N3="" F  S N3=$O(^%ERGS(N,N1,N2,N3)) Q:N3=""  S A=$G(^(N3)) D:$E(A)="[" W1("") D W1(A)
 K ^TMPS111($J) M ^TMPS111($J)=^S222($J) K ^S222($J)
 S %S2V("NOHB")=""
 D ^%S2VIEW
 K ^TMPS111($J)
 M ^TMPS111($J)=^S999($J) K ^S999($J)
 Q
 
 
 
 
 
 
 
