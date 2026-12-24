%L1RL K %L1RL ; LIST ROUTINE [ 01/26/92  3:13 PM ]
 S $ZT="S zr=$R "_^ZT_"ZG "_$ZL_":ER^%L1RL"
 W !!,"ROUTINE NAME : " S %LS=8,%S="" D ^%ZMSL S %NAME=%S G:%NAME="" END
 X "ZL @%NAME S %I=0 F  S YYY="""" S %I=%I+1 Q:$T(+%I)=""""  W !,$T(+%I) R:'(%I#16) !!,""<>"",*YYY S:YYY=30 %I=%I-32 X:YYY=30 %chista S:%I<0 %I=0 Q:$C(YYY)="".""!($C(YYY)=""/"")"
 G %L1RL
ER W !,*7,$P($ZS,">") S %L1XER="" G %L1RL+1
END I $D(^ZE($P,"%ERG")),$D(%L1XER) D ^%L1C S %TIP=^ZE($P,"%ERG") G 241^%S2ERG
 Q
