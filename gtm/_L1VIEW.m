%L1VIEW ; VT220 OR PC [ 09/27/93  3:34 PM ]
 U 0
 S %MM="$J($E(@%M,1,%LL),%LL)"
 W %ENG S %CLEAR=""
 I '$D(MAC) W *7,!!?5,"*** HASN'T NAME ARRAY !" Q
 I $D(@MAC)<10 W *7,!!?5,"*** HASN'T DATA !" Q
 I '$D(%POSIC) D ^%L1C
 S %M=MAC_"(%SH)" S %LL=0,%SH=0
 F %SH=1:1 Q:'$D(@%M)  I $L(@%M)>%LL S %LL=$L(@%M)
 I %LL>60 S %LL=60
 S %I1=%SH I %I1>16 S %I1=16
 S %SH=0
 I '$D(%SM) S %SM=80-%LL-4\2
 I %SM<1!(%SM>70) S %SM=80-%LL-4\2
 S:%SM<3 %SM=3
 S %SMX=%SM S:'$D(%SMY) %SMY=23-%I1-4\2
 I %SMY>22 S %SMY=23-%I1-4\2
 S:%SMY<2 %SMY=2
 I %I1>(23-%SMY) S %I1=23-%SMY
 X:'$D(%CLEAR) %chista
 ;------------------------------- BODY ----------------
 D CLEAR
 D PHON
 D PC
 S %I=1,%SH=1
CYC0 D INV
CYC R *%A
 I $L($ZB)=4,$D(%UPRCOD($ZB)) S %A=$ZB G COM
 I %A=27 R *%A1:0 G:%A1=-1 27 R *%A:0 G:%A=-1 27 S %A=%A1_%A G COM
 I %A=0 R *%A1:0 I %A1>0 S %A="0"_%A1 G COM
 G:%A=13 ENDPR
COM I $D(%UPRCOD(%A)),$T(@%UPRCOD(%A))'="" G @%UPRCOD(%A)
 G CYC
 ;-
27 S %I=""
ENDPR S %L1VNM=@%M,%L1VIN=%MSH(%SH) K %MSH,%A,%B,%M,@MAC,%LL,%I1,%B1,%B2
 X %XCL
 I '$D(%CLEAR) X %chista
 E  S %XX=0,%YY=%SMY-2 X %POSIC,%chiste
 K %SM,%SMX,%SMY W:$D(%HBRY) %HBR
 Q
 ;-
SERV ;
VVERX G:%I=1 VVM D CL S %I=%I-1,%SH=%SH-1 W %vverx D INV G CYC
VNIZ G:'$D(@(MAC_"(%SH+1)")) CYC
 G:%I=%I1 VNM D CL S %I=%I+1,%SH=%SH+1 W %vniz D INV G CYC
PGDN G:'$D(@(MAC_"(%SH+%I1-%I-1)")) CYC S %SH=%SH+%I1-%I,%I=1 D CLEAR,PC S %SH=%SH+1 G CYC0
PGUP I %SH-%I1-%I<1 S %SH=0,%I=1 G PGUP1
 S %SH=%SH-%I1-%I,%I=1
PGUP1 D CLEAR,PC S %SH=%SH+1 G CYC0
END G:'$D(@(MAC_"(%SH+%I1-%I)")) CYC
 F %J=1:1 Q:'$D(@(MAC_"(%J)"))
 S %SH=%J-%I1-1,%I=1 G PGUP1
HOME S %SH=0,%I=1 G PGUP1
 ;-
VVM G:%SH'>1 CYC S %SH=%SH-2 D CLEAR,PC S %SH=%SH+1 G CYC0
VNM G:'$D(@(MAC_"(%SH+1)")) CYC
 S %SH0=%SH+1,%SH=%SH-%I+1 D CLEAR,PC S %SH=%SH0 K %SH0 G CYC0
 ;-
CL X %XCL D PC1
 Q
 ;-
INV W %CLI D PC1
 Q
 ;-
PHON ;
 X %XCL
 S %XX=%SM-1,%YY=%SMY+1 ;S %XX=%SM-3,%YY=%SMY-2
 S Y1=%YY,X1=%XX,Y2=%YY+%I1+1,X2=%XX+%LL+4
 D RBUA
 Q
 ;-
PC ;
 X %XCL N %I S %SHOLD=%SH
 F %I=1:1:%I1 S %SH=%SH+1 Q:'$D(@%M)  D PC1
 S %SH=%SHOLD K %SHOLD
 Q
PC1 S %XX=%SMX,%YY=%I+%SMY X %POSIC W %HBR,$J($E(@%M,1,%LL),%LL),%ENG
 Q
 ;-
CLEAR ;
 X %XCL N %I S %SHOLD=%SH
 F %I=1:1:%I1 S %XX=%SM-1,%YY=%I+%SMY X %POSIC W $J("",%LL+3)
 S %SH=%SHOLD K %SHOLD
 Q
 ;-
CVET W $J("",%LL+4)
 I $D(%CL0) W *27,*91,%CL0,"m"
 E  X %XCL
 Q
RBUA ;
 D ^%L1RBUA
 Q
