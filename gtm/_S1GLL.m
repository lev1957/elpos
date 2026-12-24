%S1GLL I '$D(%LEVO) D ^%L1C ; [ 13.01.06 11:12 ] [
 S USTR=0
ZAPR1 S $ZS="ER^%S1GLL" O USTR
 W !!,"NAME OF ARRAY LOCAL " S %S="",%BE="E" D ^%ZMSL
 S MAC=%S G:MAC=""!(MAC="^") END I MAC="?" D INSTR K MAC G KOD
 I $E(MAC,$L(MAC))=":" S MAC=$E(MAC,1,$L(MAC)-1) D ^%L4NL G:FLAG'="" ZAPR1
 I '$D(@MAC) W !,*7,"*** HASN'T DATA !!! " G ZAPR1
 I '$$^%L1DISP(USTR) D ACPU G ZAPR
 U 0 W !!!?20,MAC W ! D ^%S1GLPCL W ! G ZAPR1
 ;
ACPU ;
 O 3::3 E  U 0 W *7,!,"  *** Äñèì áÄçüíé !" Q
 O 3 U 3 W #?20,MAC,!! D ^%S1GLPC W !! C 1 Q
 Q
END K USTR Q
ER I $ZS["CTRAP" U 0 W !,*7,"INTRERUPT..." G ZAPR1
 W !,*7,"ERROR:",$ZS S KO=+$ZS S:$L(KO)<2 KO="0"_KO
 I $D(^E(KO))#2 U 0 W !!,^(KO)
 G ZAPR1
 Q
