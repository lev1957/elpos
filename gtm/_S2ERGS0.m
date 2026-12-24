%S2ERGS ; [ 27.02.01  9:40 AM ] [ 07/28/99  8:45 AM ] [ 02/03/96  1:13 PM ]
 S RPCL=48,RCRT=20
 D ^%L1CERGS
Z0 W #!!,"DEVICE (0,3):" S %S="0",%LS=1,CIST="03" D ^%ZMSL Q:%S=""  S USTR=%S
Z1 W !!,"PERIOD (DAYS) :" S %S="0",%LS=3 D ^%ZMSL G:$G(%TO)="END" Z0
 G:%S="" Z0 I %S="?" W !?3,"ENTER NUMBER OF DAYS TO BACK FROM TODAY ( 0 - TODAY) " G Z1
 I %S'?1N.N W *7,"   ???" G Z1
 S DAY=%S
Z2 W !! K %Q S %Q("Z")="UCI <"_$$^%L1ZU(0)_"> ONLY",%Q("U")="Y" D ^%S1ASK S UCI='YES
 S %S="" W !!,"PROGRAMM NAME <ALL> :" D ^%ZMSL G:$G(%TO)="END" Z2
 S PROG=%S I $E(PROG,$L(PROG))="*" S PROG=$E(PROG,1,$L(PROG)-1)
 E  S PROG=PROG_" "
 I USTR O USTR::1 E  S %SAY=" ! qetz "_USTR_" hxet " X %XMSGV(1) Q
 U USTR
 S DAT1=+$H-DAY-1 ;
 W !!!?20,$ZD(DAT1+1,"DD/MM/YY"),"   -    ",$ZD($H,"DD/MM/YY"),!!
 K ^s2ergs($P)
 S N=DAT1 F  S N=$O(^%ERGS(N)) Q:N=""  Q:N>+$H  S %DAT1=$ZD(N,"DD/MM/YY") W !?2,%DAT1,! D
 .S N1="" F  S N1=$O(^%ERGS(N,N1)) Q:N1=""  I N1_" "[PROG,$$FUNC^%UCASE($ZPARSE($G(^(N1)),"NAME"))=$P($$^%L1ZU(0),",")!($G(^(N1))="")!UCI W !?5,N1 D
 ..S ^s2ergs($P,N1)=""
 ..S N2="" F  S N2=$O(^%ERGS(N,N1,N2)) Q:N2=""  I $D(^(N2))#2,^(N2)'?.P W !?15,^(N2)
 ..I USTR=0!(USTR=$P),$Y>19 R !,"<>",YYY W #
 Q
 S N=DAT1 F  S N=$O(^%ERGS(N)) Q:N=""  Q:N>+$H  S %DAT1=$ZD(N,"DD/MM/YY") D
 . S N1="" F  S N1=$O(^%ERGS(N,N1)) Q:N1=""  I N1_" "[PROG,$G(^(N1))=$P($$^%L1ZU(0),",")!($G(^(N1))="")!UCI D
 ..S N2="" F  S N2=$O(^%ERGS(N,N1,N2)) Q:N2=""  I $D(^(N2))#2,^(N2)'?.P S ^TEMP($P,I)=^(N2)
 ..I USTR=0!(USTR=$P),$Y>19 R !,"<>",YYY W #
