%S1ASK ; ;%Q("Z") - ASK,%Q("U") - DEFAULT.,%Q("V")-POSSIBLE POINT ;- YES=1 - YES,0 - NO [ 22.02.04 11:57 ] [ 07/04/94  4:03 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%Q,YES) D ^%L1C
BG S YES="E" U 0 I $D(%Q("U"))#2,%Q("U")'="Y",%Q("U")'="N" W *7,!,"*** %S1ASK .ERROR IN PARAMETR'S VALUES: %Q(""U"")=",%Q("U") G END
 I '($D(%Q("Z"))#2) W !,"*** %S1ASK . ISN'T (%Q(""Z"")) !" G END
 ;
 S:'$D(%Q("Y")) %Q("Y")=$Y
 S:'$D(%Q("X")) %Q("X")=0
 S %XX=%Q("X"),%YY=%Q("Y") X %POSIC W %chists W %Q("Z")_" (Y/N) ? " S %S="" S:$D(%Q("U")) %S=%Q("U") S %LS=1 S $Y=%YY D ^%ZMSL S YES=%S G BDK
 I '$D(%Q("U")) W !!,%Q("Z")_" (Y/N) ? " W:$D(%Q("U")) "<"_%Q("U")_"> " S %LS=1,%S="" D ^%ZMSL S YES=%S
 ;
BDK I $D(%Q("V")) I YES="."&($D(%Q("U")))!(YES=""&('$D(%Q("U")))) S YES="." G END
 I $D(%Q("B")) I YES="."!(YES="^") G END
 I YES="D"!(YES="Y")!(YES="y")!(YES="h") S YES=1 G END
 I YES="N"!(YES="n")!(YES="n") S YES=0 G END
 I YES="" G:'($D(%Q("U"))#2) ER S YES=$S(%Q("U")="Y":1,1:0) G END
 I YES="?" G:$D(%Q("H"))>10 INSTR W !?30,"A HELP TEXT IS NOT EXIST !" G BG
 G ER1
END X %XCL Q
 ;-
ER ;;I $D(%Q("X")),$D(%Q("Y")) W "  *** ERROR IN %Q PARAMETERS" H 1 G END
ER1 W ?30," *** ERROR ! " H 1 G BG
 ;-
INSTR S PROGR=%Q("H") I PROGR["^W" D @PROGR G BG
 K PROGR W ! F %J=1:1 Q:'$D(%Q("H",%J))  W !?3,%Q("H",%J)
 G BG
N S %Q("X")=5,%Q("Y")=24 G BG
