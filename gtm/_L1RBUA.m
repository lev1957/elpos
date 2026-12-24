%L1RBUA ; INPUT X1,X2,Y1,Y2 [ 15.03.19 12:22 ] [ 26.04.07 21:42 ] [ 12.12.06 23:06 ] 
RBUA ; INPUT X1,X2,Y1,Y2
RBUA1 N I,J,%YY,%XX W %ENG U $P:(NOECHO:NOWRAP)
 ;
 I $D(%L1RBCL) D CLEAR(Y1,X1,Y2,X2)
 ;
 I %TYPCRT["PC",%XMSG(0)'<0 D  G END
 .W *27,"["_Y1_";"_X1_"H" W $S($G(%L1RBCL)=%CV("MB"):%CV("MB"),1:%CV("CB"))
 .F I=X1:1:X2 W " "
 .F I=Y1+1:1:Y2-1 F J=X1,X2 W *27,"["_I_";"_J_"H"," "
 .W *27,"["_Y2_";"_X1_"H" F I=X1:1:X2 W " "
 .X %XCL
 ;
 I %TYPCRT["PC",%XMSG(0)<0 D  G END
 .W *27,"["_Y1_";"_X1_"H"
 .D LVUG F I=X1+1:1:X2-1 D GLIN
 .D PVUG
 .F I=Y1+1:1:Y2-1 F J=X1,X2 W *27,"["_I_";"_J_"H" D VLIN
 .W *27,"["_Y2_";"_X1_"H" D LNUG F I=X1+1:1:X2-1 D GLIN
 .D PNUG
 .X %XCL
 ;
 I %TYPCRT["-" D TV1(Y1-1,X1-1,Y2-1,X2-1) G END
 I %TYPCRT["VT" W *27,"(0"
 I %TYPCRT="VT100" W *27,"["_Y1_";"_X1_"H",$C(104) F I=X1+1:1:X2-1 W $C(116)
 E  D
 .W *27,"["_Y1_";"_X1_"H",$C(108)
 .N I F I=X1+1:1:X2-1 W *27,"["_Y1_";"_I_"H",$C(113)
 ;
 W *27,"["_Y1_";"_X2_"H" W $C(107)
 I %TYPCRT="VT100" F I=Y1+1:1:Y2-1 F J=X1,X2 W *27,"["_I_";"_J_"H",$C(112)
 E  F I=Y1+1:1:Y2-1 F J=X1,X2 W *27,"["_I_";"_J_"H",$C(120)
 I %TYPCRT="VT100" W *27,"["_Y2_";"_X1_"H",$C(105) F I=X1+1:1:X2-1 W $C(116)
 E  W *27,"["_Y2_";"_X1_"H",$C(109) W $TR($J("",X2-X1-1)," ",$C(113)) ; F I=X1+1:1:X2-1 W $C(113)
 W *27,"["_Y2_";"_X2_"H" W $C(106)
 I %TYPCRT["?",'$D(%MENU) H 1
 I %TYPCRT["VT" W *27,"(B"
END ;;K %L1RBUA,%L1RBCL
 Q
DELAY I %TYPCRT="PC1" F %II=1:1:%DELAY
 Q
TV(Y1,X1,Y2,X2) ;
 N P F P="Y1","X1","Y2","X2" S @P=$J(@P,0,0)
 I Y1=Y2 D  Q ;-- LINE
 .N %XX,%YY
 .I $E(%TYPCRT,1,2)["PC" D  Q
 ..S %XX=X1,%YY=Y1 X %POSIC N %I F %I=X1:1:X2 W $C(196)
 .W $C(27),"(0" S %XX=X1,%YY=Y1 X %POSIC N %I F %I=X1:1:X2 W $C(113)
 .W $C(27),"(B"
 D BDK ;
 G RBUA
TV1(Y1,X1,Y2,X2) ;
 N %XX,%YY,%I
 S %XX=X1,%YY=Y1 X %POSIC
 F %I=X1:1:X2 W "-"
 F %I=Y1+1:1:Y2-1 S %XX=X1,%YY=%I X %POSIC W "|" S %XX=X2,%YY=%I X %POSIC W "|"
 S %XX=X1,%YY=Y2 X %POSIC
 F %I=X1:1:X2 W "-"
 Q
CLEAR(Y1,X1,Y2,X2) ;
 D BDK
 N %XX,%YY,I
 I %TYPCRT["VT5",%L1RBCL=%CV("BB")!'%CVET W $C(27,91),Y1+1,";",X1+1,";",Y2,";",X2-1,"$z" Q
 I $G(%CVET),$L($G(%L1RBCL)) N %N S %N="" F  S %N=$O(%CV(%N)) Q:%N=""  I %L1RBCL=%CV(%N) W %L1RBCL Q
 U $P:(NOECHO:NOWRAP) F I=Y1:1:Y2-1 S %XX=X1,%YY=I X %POSIC W $J("",X2-X1-1)
 Q
BDK ;
 I X1<0,X2>0 D
 .N R S R=X2-X1,X1=X2,X2=X2+R
 I X1>X2 D
 .N X0 S X0=X1,X1=X2,X2=X0
 Q
LVUG ;
 I $D(%L1RBUA("DOUBLE")),%TYPCRT="PC" W $C(201) Q
 W $C(218)
 Q
PVUG ;
 I $D(%L1RBUA("DOUBLE")),%TYPCRT="PC" W $C(187) Q
 W $C(191)
 Q
GLIN ;
 I $D(%L1RBUA("DOUBLE")),%TYPCRT="PC" W $C(205) Q
 W $C(196)
 Q
VLIN ;
 I $D(%L1RBUA("DOUBLE")),%TYPCRT="PC" W $C(186) Q
 W $C(179)
 Q
LNUG ;
 I $D(%L1RBUA("DOUBLE")),%TYPCRT="PC" W $C(200) Q
 W $C(192)
 Q
PNUG ;
 I $D(%L1RBUA("DOUBLE")),%TYPCRT="PC" W $C(188) Q
 W $C(217)
 Q
 
 
 
 
 
 
 
 
