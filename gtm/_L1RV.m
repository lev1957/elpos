%L1RV ; VIEW ROUTINES [ 20.04.07 13:44 ] [ 18.05.05 10:51 ] [ 08.08.03 11:06 ]
 N (%RNAME,%UPRCOD,%XMSG,%XMSGV,%XMSGN,%Z,%S2V,%HBRY) D ^%L1C S $ZT="ZG "_$ZL_":ER"
Z ;;W !,"UCI:" S (%S,%UCIOLD)=$$^%L1ZU(0),%LS=7
 N L1RVZDIR S L1RVZDIR=$ZDIR
M I '$D(%RNAME) D  G:%RNAME="" END
 .I '$D(%W1JSP) W !!,"ROUTINES NAME : "
 .E  W !!,"JSP FILE NAME : "
 .S %LS=20,%S="" D ^%ZMSL S %RNAME=%S
 D M1 G:'$D(%RNAME) M
END K %RNAME
 S $ZDIR=L1RVZDIR
 Q
ER U 0 W *7,$ZS," ???" G END
 ;
M1
 I '$D(%W1JSP),%RNAME'["." D GETS1(%RNAME)
 I $D(%W1JSP)!(%RNAME[".") D VW^%W1JSP(%RNAME)
ERG u $P K U,L,R N $ZT
 s $ZT="" S %TIP="R" S %S2V("NOHB")="" d ^%S2VIEW
 Q
RNOOPEN U $P W *7 W "  ERROR !" Q
 ;
GETS1(%RNAME) ;
 N (%RNAME,%UPRCOD,%XMSG,%XMSGV,%XMSGN,%Z,%S2V,%FLI,TXT1,%HBRY) D ^%L1C
 s %R=$TR(%RNAME,"%","_")_".m"
 S %L1DIR=$$DIR^%L1ED(%R)
 I $L(%L1DIR),$E(%L1DIR,$L(%L1DIR))'="/" S %L1DIR=%L1DIR_"/"
 S %R=%L1DIR_%R
 ;
 o %R:(readonly:record=2048:rewind)
 S $ZT="G REOF"
 k ^TMPS111($J) S I=0
 f  u %R r X S I=I+1,^TMPS111($J,I)=X
REOF    ;
 c %R Q
