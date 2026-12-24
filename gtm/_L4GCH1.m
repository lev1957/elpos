%L4GCH1 ;MJ;GLOBAL CHARACTERISTICS--COLLATING SEQ [ 10/20/97  4:42 PM ]
 ;Copyright Micronetics Design Corp. @1984
 ; Enter at the top for collating sequence
 ; If >1 global selected, return collseq in %COLLSEQ
 G:%GSEL>1 %COL G:$D(@("^"_GN))<10 %COL
 W !!,*7,"Global ^",GN," contains subscripts..."
 W !?5,"collating sequence cannot be changed",*7
 G EXIT
%COL I %GSEL=1 S %COLLSEQ=$V(%OF-1,0,1)#2
%COL1 W !!,"Enter Collating Sequence"
 W:%GSEL=1 " for ^",$S(%UCI="":"",1:"["""_%UCI_"""]"),GN
 I %GSEL=1 W:%COLLSEQ " <S>" W:'%COLLSEQ " <N>"
 R ": ",%X
 I $E(%X)="^" K %COLLSEQ G EXIT:%X="^",EXIT^%L4GCH:%X="^Q"
 I %X["?" S %HLP=6 D ^%L4GCH2 G %COL1
 S %NEW=$S(%X="N":0,%X="S":1,%X="":3,1:4)
 W:%NEW<3 $S(%X="N":"UMERIC",%X="S":"TRING")
 I %GSEL=1 S:%NEW=%COLLSEQ %NEW=3
 I %NEW=4 W " ?? ",*7 G %COL1
 I %NEW=3 W " unchanged " K %COLLSEQ G EXIT
 S %COLLSEQ=%NEW G:%GSEL>1 EXIT
 U 63:(:::"P"),0
 D FIND1^%L4GCH G:%QF EXITC
 V %OF-1:0:$V(%OF-1,0,1)+$S(%NEW:1,1:-1):1
EXITW ;
 V -%GBN:"G"_VGI
EXITC ;
 U 63:(:::"C"),0
 I $G(%TPTR),$ZMSM(5,%TPTR) ; invalidate top ptr blk in all nakeds
EXIT G %OPT^%L4GCH
%GRO ;
 I %GSEL>1 W !!,"Cannot change growth pointer on multiple globals." G EXIT
%G1 S %X=$V(%OF+4,0,3) W !!,"Enter Global Growth Pointer <" W:'%X "0" W:%X (%X\512+1) W ">: " R %X G EXIT:"^"=%X,EXIT^%L4GCH:%X="^Q"
 I %X=""!(%X=$V(%OF+4,0,3)) W " unchanged" G EXIT
 I %X?1"?".E S %HLP=7 D ^%L4GCH2 G %G1
 I %X?1N.N S %BLK=%X-1*512+1 G DN
 I %X'?1N1":"1N.N W "  Invalid syntax",*7 G %G1
 S %DB=$P(%X,":",1),%B=$P(%X,":",2)
 I '$D(VGVOL(%DB)) W !,?5,"Volume ",%DB," does not exist.",*7 G %G1
 S %BLK=%B-1*512+1+$P(VGVOL(%DB),"^",2)
DN ;
 I %X="0" D  G EXITC:%QF,EXITW ;remove the growth pointer for the global
 .U 63:(:::"P"),0
 .D FIND1^%L4GCH Q:%QF
 .V %OF+4:0:0:3
 F VOL=0:1:VGVOL-1 I (%BLK>$P(VGVOL(VOL),"^",2))&(%BLK<($P(VGVOL(VOL),"^",2)+$P(VGVOL(VOL),"^",4)-510)) G DN1
 E  W !!,"Map is not in database" G %G1
DN1 U 63:(:::"P"),0
 D FIND1^%L4GCH G:%QF EXITC
 V %OF+4:0:%BLK:3 ;W !!,"New global growth pointer is Map ",%BLK\512+1
 G EXITW
BN ;Transform block # from internal to external format
 ;Input - X as a block number
 ;Output - Y as volume index:relative block number
 S Y="0:"_X F I=VGVOL-1:-1:0 S %P1=$P(VGVOL(I),"^"),%P2=$P(VGVOL(I),"^",2) I %P2'>X,%P1+%P2-1'<X S Y=I_":"_(X-%P2) Q
 Q
%JRN ; Change journal flags
 I %GSEL=1 DO
 .S %X=$ZB($V(%OF-1,0,1),#C0,1) ; get current jrnl bits
 .S %GDFLT=$S(%X=#80:1,%X=#40:3,1:2) ; default menu option
 S %QUE=4,%HLP=8 D %SEL^%L4GCH
 G EXIT^%L4GCH:%QF=2,EXIT:%QF
 S %JOURNAL=$S(%OPT=1:#80,%OPT=3:#40,1:0) G:%GSEL>1 EXIT
 U 63:(:::"P"),0
 D FIND1^%L4GCH G:%QF EXITC
 D %JRN1
 G EXITW
%JRN1 S %X=$V(%OF-1,0,1) ; get current value of jrn/cs field
 S %X=$ZB(%X,#C0,2) ; Turn off both jrnl flags
 S %X=$ZB(%X,%JOURNAL,7) ; Turn on selected jrnl flags
 V %OF-1:0:%X:1
 Q
%DEL I %GSEL=1 S %DELPROT=$ZB($V(%OF-1,0,1),#20,1)
%DEL1 W !!,"Prevent KILL of Entire Global"
 W:%GSEL=1 " for ^",$S(%UCI="":"",1:"["""_%UCI_"""]"),GN
 I %GSEL=1 W:%DELPROT " <Y>" W:'%DELPROT " <N>"
 R ": ",%X
 I $E(%X)="^" K %DELPROT G EXIT:%X="^",EXIT^%L4GCH:%X="^Q"
 I %X["?" S %HLP=9 D ^%L4GCH2 G %DEL1
 I $E(%X)="n" S %X="N"
 I $E(%X)="y" S %X="Y"
 S %NEW=$S($E(%X)="N":0,$E(%X)="Y":1,%X="":3,1:4)
 I %GSEL=1 S:%NEW=(%DELPROT\32) %NEW=3
 W:%NEW<4 $S(%X="N":"O",%X="Y":"ES",1:"")
 I %NEW=4 W " ?? ",*7 G %DEL1
 I %NEW=3 W " unchanged " K %DELPROT G EXIT
 S %DELPROT=%NEW G:%GSEL>1 EXIT
 U 63:(:::"P"),0
 D FIND1^%L4GCH G:%QF EXITC
 V %OF-1:0:$V(%OF-1,0,1)+$S(%NEW:#20,1:-#20):1
 G EXITW
TRCHK ; check for translated globals
 N X,DD,ZR
 S X=$V(140,$J,2) D OFF^%MODESET(3)
 S DD=$D(@("^"_%GN)),ZR=$R
 V 140:$J:X:2
 I $E(ZR,2)="|" D  S %QF=1 Q
 .W:%GSEL=1 !
 .W *7,!,"Global ",%GN," is translated to ",$E(ZR,4,10)
 .W !,"It may not be changed from this UCI"
 Q
