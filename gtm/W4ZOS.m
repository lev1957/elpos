W4ZOS(FNC,PRM1,PRM2) ;  [ 24.11.08 14:50 ] [
 N $ZT S $ZT="ZG "_$ZL_":SVER^%L1X"
 I $T(@FNC)'="" G @FNC
 Q -1
 ;
2 I '$$EXIST(PRM1) Q -1
 N $ZT S $ZT="ZG "_$ZL_":ER^W4ZOS"
 O PRM1 C PRM1:(DELETE)
 Q 1
 ;
3 I '$$EXIST(PRM1) Q -1
 N $ZT S $ZT="ZG "_$ZL_":ER^W4ZOS"
 I $$EXIST(PRM2) Q -2
 O PRM1 C PRM1:(RENAME=PRM2)
 Q 1
 ;
4 Q $ZV
 ;
6 ;
 N $ZT S $ZT="ZG "_$ZL_":ER^W4ZOS"
 ZSY "mkdir "_PRM1
 Q 1
 ;
7 N $ZT S $ZT="ZG "_$ZL_":ER^W4ZOS"
 ZSY "rmdir "_PRM1
 Q 1
 ;
8 N $ZT S $ZT="ZG "_$ZL_":ER^W4ZOS"
 ZSY "cd "_PRM1
 Q 1
 ;
10 I '$$EXIST(PRM1) Q -1
 Q 1
 ;
11 Q $ZDIR
 ;
12 N $ZT S $ZT="ZG "_$ZL_":ER^W4ZOS"
 I $ZSEARCH("*.@@@")
 N A S A=$ZSEARCH(PRM1)
 I A="" Q -1
 Q A
 ;
13 Q $ZSEARCH(PRM1)
 ;
ER Q -9
 ;
EXIST(FILE) ;
 N A,A1 S A=$ZSEARCH(FILE_"-")
 S A1=$ZSEARCH(FILE)
 Q $L(A1)>0
 ;
SIZE(FILE) ;
 I '$$EXIST(FILE) Q 0
 Q $P($$^%L1FLP(FILE),"^",2)
