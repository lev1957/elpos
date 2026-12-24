%L2RTR2 ; [ 02/23/94 12:52 PM ]
 X %chista S %SAY=" %L2RTR dxard " X %XMSGV K ^B
Z0 ;
 U 0 S %GET="PORT:++6,10,E#++2,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 S PORT=%S S PRT=$P
 O PORT::2 E  S %SAY=" LINE IN USE " X %XMSGV(1) G Z0
 S PRM="(0::::#840001)" ;"(0::::8388608+(9*4096)+(5*16)+9)"
 S CL="U @(""PORT:""_PRM) F  R B:1 Q:'$T" X CL
 S PST=""
 K ^S000(PRT) X "ZR  ZL %L2RTR1 F I=1:1 S A=$T(+I) Q:A=PST  S ^S000(PRT,I)=A"
 U @("PORT:"_PRM)
 W "S Z=0 K ^S000($P) F I=1:1 R A Q:A[""^ZZZ^""  S ^S000($P,I)=A,Z=Z+$ZCR(A,1)",$C(13)
 X CL
 S ZCR=0 F I=1:1 Q:'$D(^S000(PRT,I))  U @("PORT:"_PRM) S A=^(I) W A,$C(13) X CL U 0 W !,A S ZCR=ZCR+$ZCR(A,1)
 U @("PORT:"_PRM) W $C(13),"^ZZZ^"_ZCR_$C(13) X CL
 W "S ^a=""X """"F I=1:1 Q:'$D(^S000($P,I))  I $L(^(I)) ZI ^(I)"""" ZS %L2RTR1""",$C(13) X CL
 W "S ^a(""C"")=A_""=""_+Z I +$P(A,""^ZZZ^"",2)=+Z ZR  X ^a W ""S OK=1"",$C(13)",$C(13)
 U @("PORT:"_PRM)
 I 1 S B="" F I=1:1 R B:1 Q:'$T  S ^B(I)=B Q:B["OK=1"
 E  U 0 W !!," NO CONNECTION" G END
 U 0 W !!,"TRANSFER OF %L2RTR1 -- "_$S(B["OK=1":"",1:"NOT")_" OK"
END C PORT Q
