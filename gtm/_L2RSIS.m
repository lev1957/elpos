%L1RSIS(TIME) ; [ 19.05.08 11:39 ] [ 02.01.08 12:09 ] [ 29.10.06 18:42 ]
 N MAX,%WT S %WT=0
 S MAX=19
 S CARDONLY=+$G(^[^UCI("MGG")]P1PRM("IOCARD"))
 I $$^%L1ZU(0)="MLY" S CARDONLY=0
 S SIS=$$READ(MAX,$G(^[^UCI("MGG")]P1PRM("IOCARD")))
 I $L(SIS)=12 S SIS=+$E(SIS,3,10)
 I $L(SIS)=18 S SIS=+$E(SIS,6,13)
 Q SIS
READ(MAX,CARDONLY) ;
 N %pn,J,S,TSTART,SIS S SIS=""
 S %pn=MAX X %levon
 U $P:(NOWRAP:NOECHO)
 S SIS="",%BEG=1 F J=1:1:MAX D READS Q:S=13!(S=27)!(S=0)  D
 .I J=1 S TSTART=$P($H,",",2)
 .I S=8!(S=127),$L(SIS)>0 S SIS=$E(SIS,1,$L(SIS)-1) W $C(8)," ",$C(8) S J=J-2 Q
 .I S=8!(S=127),'$L(SIS) Q
 .S SIS=SIS_$C(S) W "*"
 ;
 I $$TCHONLY D
 .D PUT^%L1NMB
 .S %SAY="" X %XMSGN
 ;
 I $G(CARDONLY),$D(TSTART),$P($H,",",2)-TSTART>+$G(TIME),$E(SIS,$L(SIS))'="!" S %SAY="  ! cala qihxk  " X %XMSGV(1) Q 0
 I $E(SIS,$L(SIS))="!" S SIS=$E(SIS,1,$L(SIS)-1)
 I S=27!(S=0) D  Q 0
 .F  R *S:0 Q:S=-1
 ;
 I $ZB=27!(SIS="") Q ""
 I $E(SIS)=";"!($E(SIS)="s") S SIS=$E(SIS,2,255)
 I $P($G(^[^UCI("MGG")]PL("BF")),"<>")=$E(SIS) S SIS=$E(SIS,2,20)
 I $P($G(^[^UCI("MGG")]PL("BF")),"<>",2)=$E(SIS,$L(SIS)) S SIS=$E(SIS,1,$L(SIS)-1)
 Q SIS
READS ;
 N %C I '$D(%WT) S %WT=.5
RS0 R *%C:%WT I %C>0 S S=%C,%WT=1 Q
 I $$TCHONLY D  S:'$D(S) S=0 Q
 .K %L1NMB("ALB") S %L1NMB("ZY")=$G(%YY,23)
 .W *27,7
RS1 .S %NMB=7,S=$$^%L1NMB("") S %WT=$S($G(%PRKB):1,1:.1) K %PRKB
 .I S="ENTER" S S=13 G ERS1
 .I S="ESC" S S=27 G ERS1
 .I S="DEL" S S=8 G ERS1
 .I $L(S)>1 G RS1
 .S S=$A(S)
ERS1 .
 .W *27,8
 ;
 R *S S %WT=1
 Q
TCHONLY(STAM) ;
 I $$TCHONLY^%L2MOUSE&$G(^P1PRM("SISTCH")) Q 1
 Q 0
