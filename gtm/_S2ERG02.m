%S2ERG02 ; [ 08.12.24 13:12 ] [ 30.10.23 09:53 ] [ 13.02.04 10:52 ] 
5 U $P:(ECHO) S TXT="    UPDATE : " D STR1 R %SS G 550:%SS=""
 D WT("YF"," TO : ") R %S  D WT("YF","  VERIFICATION ?(Y/N) ") R YES
 F J=0:0 Q:"DNY"[YES&(YES'="")  R YES
 U $P:(NOECHO:NOWRAP:ESCAPE)
 I "DYdy"[YES S YES="Y" S TXT="UPDATE - Y, NO UPDATE - N, EXIT - ^" D STR1 S Y1=%Y,U1=U D CH1 S TXT="END OF UPDATING. PRESS <ENTER>" D STR1 U $P:(ECHO) R YES S %Y=1,U=U1,%X=0,L=0,RL=(%GWUL+1),R=%GWUL,%K=L K Y1,U1,X1 D P G M2
 I %S'=%SS F J=U:1 Q:'$D(^(J))  S %K1=%K D CH
 D P K %K1 G M2
550 G 3
CH S %PZC=$F(^(J),%SS,%K1) Q:'%PZC
 S ^(J)=$E(^(J),1,%PZC-$L(%SS)-1)_%S_$E(^(J),%PZC,999) S %K1=%PZC-$L(%SS)+$L(%S)
 G CH
CH1 S %PZC=0 I '$D(%PRHBR) S %PZC=%K F J=U:1 Q:'$D(^(J))  S %PZC=$F(^(J),%SS,%PZC) Q:%PZC>0
 I '%PZC!('$D(^(J))) W *7,%vverxe,"  NOT FOUND",%chists H 2 Q
 S %PZC=%PZC-$L(%SS)-1,%Y=%Y+(J-U),%X=%X+(%PZC-%K),U=J,%K=%PZC
 I %X<RL,%X'<0,%Y<24 D CH12,CH13 Q:"^"[%A  s %YY=%Y,%XX=0 X %POSIC W $E(^(U),L+1,R+1),%chists G CH1
 S %XX=0,%YY=1 X %POSIC
 W $E(^(U),1,80),%chists,!,$E(^(U),81,160),%chists,!,$E(^(U),161,240),%chists,!,$E(^(U),241,255),%chists
 S %Y=$L(^(U))\80+3 s %YY=%Y,%XX=0 X %POSIC,%chiste
 S L=0,RL=(%GWUL+1),R=%GWUL
 F I=1:1:23-%Y Q:'$D(^(I+U))  s %YY=I+%Y,%XX=0 X %POSIC W $E(^(I+U),L+1,R+1)
CH11 S %X=%PZC#80,%Y=%PZC\80+1,%K=%PZC D CH12,CH13 Q:"^"[%A
 S %PZC=$F(^(J),%SS,%PZC+$L(%S)+1)
 S %XX=0,%YY=1 X %POSIC W $E(^(U),1,80),%chists,!,$E(^(U),81,160),%chists,!,$E(^(U),161,240),%chists,!,$E(^(U),241,255),%chists I '%PZC H 1 S %Y=1 D P G CH1
 S %PZC=%PZC-$L(%SS)-1
 G CH11
CH12 W:%FLI %vverxe,"+",U,":",$L(^(U)),":",%K+1,":",%Y,":",%X+1,%chists S %YY=%Y,%XX=%X X %POSIC
 Q
CH13 S %FLZ=0 R *%A
 F J1=0:0 S %A=$C(%A) Q:"^NYyn"[%A&(%A'="")  R *%A
 Q:"^"[%A  S:"DYy"[%A %FLZ=1
 I %FLZ S ^(J)=$E(^(J),1,%PZC)_%S_$E(^(J),%PZC+$L(%SS)+1,999) S %K=%PZC+$L(%S)+1,%X=%K-L
 E  S %K=%PZC+$L(%SS)+1,%X=%K-L
 Q
 ;
6;
 ;;S ^AA("S2ERG02","RAZ")=$G(RAZ)
 K %ECHO U $P:(NOECHO:NOWRAP:ESCAPE) S %FL="",%GET="     FIND :++0,16,EE,,,C#"_$G(RAZ)_"++30,E,I" D ^%L1GET S %PZC=%S
 I %PZC="" K RAZ G ERCOM
 S RAZ=%PZC,J=%K+2 I '$D(%PRHBR) F %PZC=U:1 Q:'$D(^S000($P,%PZC))  S J=$F(^(%PZC),RAZ,J) Q:J
 I $D(%PRHBR) F %PZC=U:1 Q:'$D(^(%PZC))  S:%PZC>U J=RL D  I J1&'J0 S J=J1 Q
 .S J1=0,J0=0 F  S J0=$F(^(%PZC),RAZ,J0) S:J0'<J J0=0 Q:'J0  S J1=J0
 I $D(%PRHBR),J=RL!(J=(%K+2)&(%PZC=U)) S J=0
 W:'J *7 W %LIGHT1 S %SAY=$S('J:" NOT",1:"")_" FOUND++0,44,EE++CF,AA" X %XMSG G 3:'J S J=J-$L(RAZ)-1
 S %Y=%PZC-U+%Y,%X=J-%K+%X,U=%PZC,%K=J I %X<RL,%X'<0,%Y<24 G 3
 I %X'<RL!(%X<0&(J-RL>0)) S L=J,R=L+RL-1 G M12
 I %X<0,J-RL<0 S L=0,R=L+RL-1,X1=J,Y1=1 G M12
 S %Y=1,X1=%X G M12
STR1 W %vverxe,%chists S %YY=0,%XX=16 X %POSIC D WT("YF",TXT) K TXT
 Q
P S %YY=%Y,%XX=0 X %POSIC X %chiste
 F I=0:1:23-%Y Q:'$D(^(I+U))  S %YY=I+%Y,%XX=0 X %POSIC W $E(^(I+U),L+1,R+1),%chists
 Q
M2 I '$D(%PRHBR) G M2^%S2ERG
 E  G M2^%S2ERG1
M12 I '$D(%PRHBR) G M12^%S2ERG
 E  G M12^%S2ERG1
3 I '$D(%PRHBR) G 3^%S2ERG
 E  G 3^%S2ERG1
ERCOM G ERCOM^%S2ERG
WT(CV,TXT) X %LIGHT W %CV(CV),TXT X %XCL
 Q
 
 
 
