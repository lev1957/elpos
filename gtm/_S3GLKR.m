%S3GLKR ; [ 29.12.23 10:06 ] [ 10/04/2000  9:59 AM ] [ 06/18/98 10:42 AM ] 
 W !!,"Routine not directly callable by user - use ^%S3G"
 Q
B N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%S3G,%S2ERG)
 N $ZT D ^%L1C X %chista S %SAY=" FULL SCREEN GLOBAL EDITOR " X %XMSGV
 W !!?2,"WARNING ! IF LENGTH OF GLOBAL REFERENCE + DATA MORE THAN 255 SYMBOLS"
 W !?2,"YOU'LL GET ERROR <MXSTR> IN FULL SCREEN MODE ."
 ;;W !?2,"TO AVOID IT SET MODE FLAG TO GLOBAL DATA LENGTH UP TO 511 CHARACTERS",!
 ;;W !?2,"IF LENGTH OF DATA GREATER OF 255 SYMBOLS"
 ;;W !?2,"EDITOR IS NOT WORK PROPERLY !!!",!
BG K (%S3G,%S2ERG) D ^%L1C
 I $S<(19*1024) W !!?10,"FREE MEMORY NOW IS "_$J($S/1024,1,1)_"K . MINIMUM MEMORY FOR EDITOR IS 36K " Q
 S MAC="^" N %HBRY
KOD K (%Z,MAC,%S3G,%S2ERG) S %BEG=1,%BE="E" D:'$D(%POSIC) ^%L1C S %TIPT=1 S PZ="W $C(27,91),24,*59,1,*72"
 S $ZT="S zr=$R X ^ZT G ER^%S3GLKR" K %HBRY W %ENG
 ;;W !!,"HEBREW (Y/N) <Y> ? " D ^%ZMSL I "Nn"'[%S S %HBRY=""
 I $D(%S3G("MAC")) S MAC=%S3G("MAC") G REG4
 W !!,"GLOBAL NAME (EXIT - <ESC> , HELP - ? ) : " S %S=$S($D(MAC):MAC,1:"^")
 D ^%ZMSL G:($G(%TO)="END")!(%TO="UP") END S MAC=%S
 I MAC="?"!(MAC="^?") D INSTR^%S3GLK1 K MAC G KOD
 I MAC="??"!(MAC="^??")!(%TO="F7") D ^%GD K (%Z,%S3G,%S2ERG) G BG
 G:MAC=""!(MAC="^")!($G(%TO)="END") END
 I $E(MAC,$L(MAC))=":" S MAC=$E(MAC,1,$L(MAC)-1) D  S MAC=$R D ^%L4NU G:FLAG="." REG0 G:FLAG'="" KOD
 .I $D(@MAC)
 I '($D(@MAC)#2) W !!,*7," <",MAC,">  - UNDEFINED !" G REG0
 W !!,MAC,"  ",$E(@MAC,1,50),!?10,$E(@MAC,51,120),!?10,$E(@MAC,121,190)
 G:'%BEG REG
REG0 W !!,"1 - EDIT THIS NODE"
 W !,"2 - FULL SCREEN GLOBAL'S EDITOR"
 W !,"<ENTER>- EXIT"
REG S BD1=$S($F(MAC,"("):$E(MAC,1,$L(MAC)-1)_",""",1:MAC_"(""")
 S %BEG=0 W !!,"FUNCTION (? - HELP) > " S CIST="12?",%LS=1 K %S D ^%ZMSL S %REG=%S G:%REG="" KOD
 G:%REG="?" REG0 I '("12"[%REG) W ?40,*7,"  ???" G REG
 D @$S(%REG=1:"REG1",1:"REG4")
 G KOD
END Q
ER I $F($ZS,"CTRAP") W !,*7,"***  BYE ..." G END
 W *7,"   *** ERROR :",$ZS H 2 G KOD
REG1 ;
 I '($D(@MAC)#10) W !!,*7,"*** THIS NODE IS UNDEFINED ! "
 S %S=$G(@MAC) W !!,"PLEASE...",!!! S %Y1=17 D ^%L1WE
 I %S="",'($D(@MAC)#10) Q
 S @MAC=%S W !!!! D COMM
 Q
REG4 K %PRER4 W *27,7 I $D(%S2ERG) S %SAY=" YOU ALREADY IN EDITOR ! " X %XMSGV(1) W *27,8 Q
 W !!!?10,"WAIT PLEASE...",!!!
 K ^S000($P) D ^%S1GLSV I FLAG=1 W *7,!,"*** ARRAY TOO LARGE !",!,"     CHOOSE SUBGLOBAL ." H 2 K ^S000($P) Q
 S U=1
ERG I $D(%S2ERG) S %SAY=" YOU ALREADY IN EDITOR ! " X %XMSGV(1) Q
 I '$D(%S3G("VIEW")) S %TIP="G",%FLI=1 D ^%S2ERG
 I $D(%S3G("VIEW")) S %TIP="G",%FLI=1 K ^TMPS111($J) M ^TMPS111($J)=^S000($P) D ^%S2VIEW G END4
YES I '$D(%S3G("VIEW")) W # K %Q S %Q("Z")="SAVE " D ^%S1ASK I 'YES K ^S000($P) Q
ZNAME S $ZT="ZG "_$ZL_":ER4"
 W !,"NEW GLOBAL'S NAME [ WITHOUT '()' ]:^" S %S=$P($P(MAC,"(",1),"^",2),%LS=9 D ^%ZMSL I %S=""!($G(%TO)="END") K ^S000($P) Q
 S NNAME=%S I $E(NNAME)'="[",NNAME'?1"%".UN&(NNAME'?1A.AN) W *7,"   ERROR !" G ZNAME
 I $E(NNAME)="[",$P(NNAME,"]",2,255)'?1"%".UN&($P(NNAME,"]",2,255)'?1A.AN) W *7,"   ERROR !" G ZNAME
ZC S %Q("Z")="VERIFY INDEXES " D ^%S1ASK I 'YES G ZK
 W !!!?10,"INDEX VERIFICATION ...",!!! K %S0 S I1=1 Q:'$D(^S000($P,1))
CHECK S %PRD=0 K ^s3glkr($P)
 F I=I1:1 Q:'$D(^S000($P,I))  W:'(I#500) "." S %IX=$P($P(^(I),")=",1),"(",2,511) I %IX'="",$P($P(^(I),"="),"(",2)'="" X "I $D(@(""^s3glkr($P,""_%IX_"")"")) W *7,!?5,""DOUBLE INDEX !"" H 1 S U=I,%PRD=1" G:%PRD ERG S @("^s3glkr($P,"_%IX_")")=""
ZK K %S0,%Q S %Q("Z")="KILL OLD GLOBAL " D ^%S1ASK
 I YES,NNAME=$P($P(MAC,"(",1),"^",2) D
 .K ^s3glkr1($P) W !!,"SAVING OLD GLOBAL TO GLOBAL ^s3glkr1($P) ..."
 .S MAC1=MAC,MAC2="^s3glkr1($P)" D ^%S1GC1
 W !!?10," SAVING ^"_NNAME_" ... ",!! S I1=1
 N A S A=$G(@MAC,"%s3glkr") K:YES @MAC ;;I A'="%s3glkr" S @MAC=A
 F I=I1:1 Q:'$D(^S000($P,I))  D
 .W:'(I#500) "."
 .S %IND=$S($P($P(^(I),"="),"(",2)'="":"("_$P($P(^(I),")="),"(",2)_")",1:"")
 .Q:MAC["("&(%IND="")
 .N %THN S %THN=$P(^S000($P,I),$S(%IND="":"=",1:")="),2,511) Q:%THN["<<<<<UNDEF>>>>>"
 .S %THN=$$STW^%L1ED(%THN)
 .S @("^"_NNAME_%IND)=%THN
 K ^S000($P),^s3glkr($P) ;;ZF
 D COMM
END4 Q
 ;
ER4 S %PRER4="" I $ZS["<PROT" W *7,!," PROTECTION " H 2 G ZNAME
 I $ZS["<PGMOV" W *7,!," MEMORY PROBLEM !" H 2 K %S0 S $ZT="ZG "_$ZL_":ER4" S I1=I-1 G ZC
 I $ZS["<INRPT" W *7,!," *** INTRERUPT..." H 2 G END
 W !,*7,"*** ERROR ",$P($ZS,">",1)," > IN LINE ",I W:$D(%IND) !,"%IND=",%IND H 2
 S $ZT="ZG "_$ZL_":ER4" S U=$S(I>0:I,1:1) G ERG
 Q
COMM ;
 Q:$D(%S3G)
 S %GET="COMMENT :++23,1,EE#++60,E,I" D ^%L1GET ;;Q:%S=""!(%TO="END")
 S ^%ERGS(+$H,MAC,$P($H,",",2))=%S S ^%ERGS(+$H,MAC)=$ZG
 Q
 
