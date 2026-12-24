%S2LOADG ;     [ 08.04.03  3:20 PM ] [ 03.01.03  5:02 PM ] [ 27.02.01  9:44 AM ]
 W !,"D LOAD^%S2LOAD" Q
1 S $ZT="ERRRR^%S2ERG" X ^%ERG(4) F %E1=1:1 K:$G(TXT)'["ERROR " TXT W $C(27)_"[1;24r" D ^%S2ERG ZR  X ^%ERG(6) I '%E D ^%L1C Q
101 K ^S000($P) S MAC1="^S200($P)",MAC2="^S000($P)" D ^%S1GC1 S %PR="$"
2 S $ZT="ER^%S2ERG" ZR  ZL @%PR X ^%ERG(20),^%ERG(3),^%ERG(1)
20 S %TOP=$O(^ZE($P,""))-1 K:%TOP<1000 ^ZE($P) S:%TOP<1000 %TOP=100000 K ^ZE($P,%TOP+32) I $D(%PR) S ^ZE($P,%TOP)=%PR ZR  ZL @%PR
3 K ^S000($P) S ^S000($P,1)="" F J=1:1 Q:$T(+J)=""  S ^(J)=$T(+J)
4 K ^S222($P) M ^S222($P)=^S000($P) K L,R,TXT K:'$D(%L1ER) U S %TIP="R" I $D(^ZE($P))#2 S TXT=^ZE($P)
5 Q:$N(^S000($P,-1))=-1  F J=1:1 Q:'$D(^S000($P,J))  I ^(J)'="" S %LAB=$P($P(^(J)," ",1),"("),%E=^(J)'[" "!($L(%LAB)>8)!((%LAB'?.AN)&(%LAB'?1"%".AN)) ZI:'%E ^(J) I %E S U=J,L=0,R=80 W *7,!?20,"*** ERROR INTO ",J," LINE" K R H 2 ZR  D ^%L1C X %XCL Q
6 S %E=0 Q:'$D(^S000($P,1))  X "F  R !,""SAVE (Y/N) ?"",YES Q:""YyNnh""[$E(YES)&$L(YES)" I "Yyh"[$E(YES) S:$E(YES,2)=0 %ZS=0 X ^%ERG(10) X ^%ERG(7) I %E W *7 S TXT="ERROR IN LINE "_U_"  COLUMN "_(L+1) S %SAY=TXT X %XMSGV K R H 2 ZR  X %XCL Q
7 F  W "  NAME [ "_$G(%PR)_" ] :" R %PROG S:%PROG="" %PROG=%PR S %ER=$L(%PROG)>8!((%PROG'?1A.AN)&(%PROG'?1"%".AN)) W:%ER *7,!?30 I '%ER X ^%ERG(73) X ^%ERG(71) Q:%E  X ^%ERG(9) S %PR=%PROG,^ZE($P)="^"_%PROG ZF  Q
8 K %LS,CIST,%ECHO X ^%ERG(80) S:%TO="END" (%S,%PR)="^" X:%S="*"!(%TO="F7") ^%ERG(82) Q:%S="^"  X:%S="?"!(%TO="F6") ^%ERG(85) Q:$G(FLAG)'=""  X:%S="??" ^%ERG(83) X:%S?1U.E!(%S?1"%".E)&(%S["*"!(%S["?")) ^%ERG(84) X:%TO="UP"!(%TO="DW") ^%ERG(81) S %PR=%S
80 S %RP1=$S($E($ZE)="<":$P($P($ZE,"^",2),":"),1:$ZN) S:%RP1["%L1X"!(%RP1="") %RP1=$P($P($G(^ZE($P)),"^",2),":") S:$E(%RP1)="^" %RP1=$E(%RP1,2,9) S %FL="",$Y=23,$X=0,%GET="ROUTINE NAME [ NEW - <-> ] :++23,1,E,,,C#"_%RP1_"++8,E,I" N %BE D ^%L1GET
81 F  X:'$D(%TOP) ^%ERG(20) X:%TO="UP" "I $D(^ZE($P,%TOP+1)) S %TOP=%TOP+1 S %S=^ZE($P,%TOP)" X:%TO="DW" "I $D(^ZE($P,%TOP+1)) S %TOP=%TOP+1 S %S=^ZE($P,%TOP)" S %S=%S_$J("",8-$L(%S)),$X=22,$Y=22,%TO="" D ^%ZMSL S %S=$TR(%S," ","") I %TO="" Q
82 K %L1 S (%S,%PR)="^" K ^L1ADR($J) X "N N S N="""" F  S N=$O(^ZE($P,N)) Q:N=""""  I $L($G(^ZE($P,N))) S ^L1ADR($J,^ZE($P,N))=""""" S %L1RM="" D ^%L1RGR1 K %L1RM S (%PR,%S)="^",%TO=""
83 D ^%L3RD
84 N %RS K %L1 S %L1RM="" D M^%L1RM K %L1RM S %S="a",%TO=""
85 S %S="",%PR="1" K %L1 S MAC="^ZE($P)",%L1("EU")=2,%L1("CD")=" " S %CLEAR=2 D ^%L1NU Q:FLAG'=""  S %S=@MAC S %TO=""
9 W !,"COMMENT :",! S %S="" D ^%ZMSL S ^%ERGS(+$H,%PROG,$P($H,",",2))=%S M ^%ERGS(+$H,%PROG,$P($H,",",2))=^TMPS111($J) S ^%ERGS(+$H,%PROG)=$P($ZU(0),",")
10 X ^%ERG(102) S %CMM=$P(^S000($P,1)," ;",2,90) S %TIM=$ZD($H,"24:60") X ^%ERG(11) S %CMM=$P(%CMM," [ ")_" [ "_$$^%L1DC($H,1)_" "_%TIM1_" ] [ "_$P(%CMM,"[ ",2+%DFR,3+%DFR) S ^(1)=$P($G(^S000($P,1))," ;")_" ;"_%CMM
102 K ^UTILITY($J),^TMPS111($J) M ^UTILITY($J,1,"[ NEW ]")=^S000($P) M ^UTILITY($J,2,"[ OLD ]")=^S222($P) S ^UTILITY($J,1)="[ NEW ]",^UTILITY($J,2)="[ OLD ]" D ^%L2RCMP
11 S %DFR=0 S %DTOLD=$P($P(%CMM,"[ ",2)," ",1) I $$^%L1DC($H,1)=%DTOLD S %DFR=1
12 S %abc="",%ABC="" X "F %JJ=97:1:122 S %abc=%abc_$C(%JJ),%ABC=%ABC_$C(%JJ-32)"
71 ZR  X ^%ERG(5) I '%E S:'$D(%ZS) %ZS=1 ZS @%PROG::%ZS S:%ZS (%E,U)=$ZA,L=$ZB-1
73 I $D(^ (%PROG)) ZR  ZL @%PROG K ^S200($P) S ^S200($P,1)="" F J=1:1 Q:" "[$T(+J)  S ^(J)=$T(+J)
% D ^%L1C S %ZS=1 K %ECHO U 0:(0::::%OPT) D ^%S2ERGA W %ENG F %E=1:1 S $ZT="ER^%S2ERG" X ^%ERG(8),^%ERG(12) S %PR=$TR(%PR,%abc,%ABC) X %XCL K:%PR'="$" ^S000($P) Q:"^"[%PR  X:%PR="$$" ^%ERG(101) I %PR?."%"."$".UN!(%PR="-") X ^%ERG("$-"'[%PR+1)
LOAD K ^%ERG S ^%ERG=$P($T(%)," ",2,255)
 F I=3:1 S T=$T(+I) Q:T=""  Q:$P(T," ")="%"  I $P(T," ")?1N.N S ^%ERG($P(T," "))=$P(T," ",2,255)
 Q
1082 K %L1 S MAC="^ZE($P)",%L1("EU")=2,%L1("CD")=" " S %CLEAR=2 D ^%L1NU Q:FLAG'=""  S %S=@MAC S %TO=""
