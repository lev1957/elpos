%L1OW ;-- VARIABLES VALUE SHOW [ 05/23/99  5:21 PM ] [
 U $P:(NOECHO:NOWRAP)
 N $ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":ER"
 W !!,"-->" S %S="" D ^%ZMSL Q:%S=""  D IN G %L1OW
 Q
IN F %I=1:1:$L(%S,";") S %VAR=$P(%S,";",%I),%PR=0 W !,%VAR,"=" D
 .I $E(%VAR,$L(%VAR))=":" S %VAR=$E(%VAR,1,$L(%VAR)-1),%PR=1
 .I $D(@%VAR)=0 W "<UNDEF>" Q
 .I $D(@%VAR)=1 W @%VAR Q
 .I $D(@%VAR)>1 ZWR @%VAR ;I %PR W ! S MAC=%VAR N (MAC,@%VAR) D @$S($E(MAC)="^":"^%S1PCGL",1:"^%S1GLPCL") Q
 .W $S('($D(@%VAR)#2):"<UNDEF>",1:@%VAR)
 Q
ER W !,*7,"*** ERROR: ",$ZS
 W !,$G(%VAR) S $ZS="" G %L1OW
