%L1RB(X1,X2,Y1,Y2) ; [ 09.06.03 08:48 ] [ 10/23/99   6:40 AM ]
 I $G(%XMSG(0))>1 S X1=X1-1,X2=X2-1
RBUA1 N I,J W %ENG U $P:(NOECHO:NOWRAP)
 I $D(%L1RBCL) D
 .I %TYPCRT["VT5",'%CVET W $C(27,91),Y1,";",X1,";",Y2,";",X2,"$z" Q
 .I $G(%CVET),$L($G(%L1RBCL)) N %N S %N="" F  S %N=$O(%CV(%N)) Q:%N=""  I %L1RBCL=%CV(%N) W %L1RBCL Q
 .F I=Y1:1:Y2-1 S %XX=X1,%YY=I X %POSIC W $J("",X2-X1-1)
 ;I %TYPCRT["PC" W $C(27,91),Y1,";",X1,";",Y2,";",X2,"b" Q
 ;I %TYPCRT["VT5" W $C(27,91),Y1,";",X1,";",Y2,";",X2,"b" Q
 ;;W *27,"(0"
 ;;W *27,")0"
 I %TYPCRT="VT100" W *27,"["_Y1_";"_X1_"H",$C(104) F I=X1+1:1:X2-1 W $C(116)
 E  W *27,"["_Y1_";"_X1_"H",$C(108) F I=X1+1:1:X2-1 W $C(113)
 W *27,"["_Y1_";"_X2_"H" W $C(107)
 I %TYPCRT="VT100" F I=Y1+1:1:Y2-1 F J=X1,X2 W *27,"["_I_";"_J_"H",$C(112)
 E  F I=Y1+1:1:Y2-1 F J=X1,X2 W *27,"["_I_";"_J_"H",$C(120)
 I %TYPCRT="VT100" W *27,"["_Y2_";"_X1_"H",$C(105) F I=X1+1:1:X2-1 W $C(116)
 E  W *27,"["_Y2_";"_X1_"H",$C(109) F I=X1+1:1:X2-1 W $C(113)
 W *27,"["_Y2_";"_X2_"H" W $C(106)
 ;;W *27,"(B"
 ;;W *27,")B"
 W %HBR
 Q
DELAY I %TYPCRT="PC1" F %II=1:1:%DELAY
 Q
