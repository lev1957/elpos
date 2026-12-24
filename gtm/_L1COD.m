%L1COD ; SHIFT+<F...> ---> COMMAND [ 05/23/99  4:21 PM ] [ 07/19/94  5:43 PM ]
 N %S,%STR,%N
ZS U 0 S %S="" W !!,"STRING:" D ^%ZMSL G:%S="" END
 S %STR="" F %I=1:1:$L(%S) S %STR=%STR_$$^%L1ZH($A($E(%S,%I)))
 S %STRING=%S
ZF S %S="" W !!,"PF-NUMBER: F1=17,F2=18,F3=19,F4=20,F5=21,F6=22,F7=23,F8=24,F9=25 > " D ^%ZMSL G:%S="" ZS S %N=%S
 I %N<17!(%N>25) W *7,"  ???" G ZF
 W $C(27),"P1;1|"_%N_"/"_%STR_$C(27)_"/"
 W !!,"CALL "_%STRING_" - <SHIFT>/F"_(%N-16)
 G ZS
END Q
IN S %STR="" F %I=1:1:$L(%S) S %STR=%STR_$$^%L1ZH($A($E(%S,%I)))
 W $C(27),"P1;1|"_%N_"/"_%STR_$C(27)_"/"
 Q
I ;
 S %S="D ^%DEBUG",%N=17 D IN W !!,"CALL "_%S_" - <SHIFT>/F"_(%N-16)
 S %S="/R",%N=18 D IN W !!,"CALL "_%S_" - <SHIFT>/F"_(%N-16)
 S %S="X %chista",%N=19 D IN W !!,"CALL "_%S_" - <SHIFT>/F"_(%N-16)
 S %S="U $P:(ECHO:WRAP)",%N=20 D IN W !!,"CALL "_%S_" - <SHIFT>/F"_(%N-16)
 S %S="/B",%N=21 D IN W !!,"CALL "_%S_" - <SHIFT>/F"_(%N-16)
 S %S="/S",%N=22 D IN W !!,"CALL "_%S_" - <SHIFT>/F"_(%N-16)
 S %S="W %ENG",%N=23 D IN W !!,"CALL "_%S_" - <SHIFT>/F"_(%N-16)
 S %S="W %HBR",%N=24 D IN W !!,"CALL "_%S_" - <SHIFT>/F"_(%N-16)
 Q
TV W $C(27),"P1;1|17/0011"_$C(27)_"/"
 Q
