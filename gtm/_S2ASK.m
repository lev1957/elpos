%S2ASK ; ;%Q("Z") - ASK,%Q("U") - DEFAULT.,%Q("V")-POSSIBLE POINT ;- YES=1 - YES,0 - NO      [ 15.03.19 07:08 ] [ 01.03.04 10:26 ] [ 09.02.04 13:44 ] 
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%Q,YES) D ^%L1C
BG I $D(%Q(1)) S %GET(1)=""
 I %ENGLISH,$D(%Q("U")) S:%Q("U")="l" %Q("U")="N" S:%Q("U")="k" %Q("U")="Y"
 I %ENGLISH G ^%S1ASK
 N %ECHO,%HBRY S %HBRY=""
 S YES="E" U 0 I $D(%Q("U"))#2,%Q("U")'="l",%Q("U")'="k" W *7,!,"*** %S2ASK .ERROR IN PARAMETR'S VALUES: %Q(""U"")=",%Q("U") G END
 I '($D(%Q("Z"))#2) W !,"*** %S2ASK . ISN'T (%Q(""Z"")) !" G END
 I $$HZGTOUCH^%L2MOUSE D  G END
 .N %GET S %GET("IS")=$TR(%Q("Z"),"{}","")
 .I $D(%Q("U")) S %GET("DEF")=$S(%Q("U")="l":1,1:2)
 .D IS^%L1GET
 I '$D(%Q("X"))!'$D(%Q("Y")) G N ;W *7,!,"*** %S2ASK .UNFEFINED COORDINATS" G END
 I $D(%Q("X")),$D(%Q("Y")),$D(%Q("C"))  S %XX=0,%YY=%Q("Y") X %POSIC W %chists
 I $D(%Q("X")),$D(%Q("Y"))  S %XX=%Q("X"),%YY=%Q("Y") X %POSIC W $$^%L1HBR("? (l\k) "_%Q("Z")) S %XX=%XX-2,$X=%XX,$Y=%YY S %S=$G(%Q("U")) S CIST="klFK",%LS=1,%INV="" D ^%L1ZMS K %INV S YES=%S
 I $D(%Q("V")) I YES="."&($D(%Q("U")))!(YES=""&('$D(%Q("U")))) S YES="." G END
 I $D(%Q("B")) I YES="."!(YES="^") G END
 I YES="k"!(YES="F") S YES=1 G END
 I YES="l"!(YES="K") S YES=0 G END
 I YES="" G:'($D(%Q("U"))#2) ER S YES=$S(%Q("U")="k":1,1:0) G END
 I YES="?" G:$D(%Q("H"))>9 INSTR W !?30,"HASN'T HELP !" G %S2ASK
 G ER
END X %XCL Q
 ;-
 ;;ER W *8,*8,$S($A(YES)<97&($A(YES)>64):$TR($TR("<CAPS LOCK> ugl",%TES1,%TES2),%TEN,%THB),1:"")_$TR($TR(" *** d`iby",%TES1,%TES2),%TEN,%THB),%chists H 1 W *13,%chists G %S2ASK
ER W *8,*8,$S($A(YES)<97&($A(YES)>64):$$W^%L1C("<CAPS LOCK> ugl"),1:"")_$$W^%L1C(" *** d`iby"),%chists H 1 W *13,%chists G %S2ASK
 ;-
INSTR S PROGR=%Q("H") I PROGR["^W" D @PROGR G %S2ASK
 K PROGR W ! F %J=1:1 Q:'$D(%Q("H",%J))  W !?3,%Q("H",%J)
 G %S2ASK
N N Q,L S Q=$$RPL^%L1FRM(%Q("Z"),%LIGHT1,"")
 S Q=$$RPL^%L1FRM(%Q("Z"),%CLI,"")
 S Q=$$RPL^%L1FRM(%Q("Z"),%CCL,"")
 S L=$L(Q)-2
 S %Q("X")=80-L\2
 S %Q("Y")=24,%Q("C")=""
 G %S2ASK
 
