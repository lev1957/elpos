%L2RTR ; [ 01/12/94  4:42 PM ]
  ; HAGDARAT PORT: 1200+EP+7B+1,0,NO ECHO,PALL ?
  D ^%L1C X %chista
Z0 S %GET="PORT:++6,10,E#++2,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
  S PORT=%S
Z S %GET="ROUTINE NAME:#8" D NE^%L1GET I %S=""!($G(%TO)="END") G Z0
  I '$D(^ (%S)) W "   ???",*7 G Z
  S ROU=%S
  U 0 W #
  O PORT::2 E  S %SAY=" LINE IN USE " X %XMSGV(1) G Z0
  ;U PORT:(0::::8388608+(9*4096)+(5*16)+9)
  U PORT:(0::::#840001)
  F  R A:1 Q:'$T
  W $C(7),$C(13),$C(7),$C(13),"%L2RTR1",$C(13)
  S ST=$C(2)_$C(4)_%S
  W ST_$C(13)
  F  R A:1 Q:'$T
  S X0="S ER=0 X X1 W:'ER $C(6),$C(13) W:ER $C(7),$C(13)"
  S X1="ZR  ZL @ROU U PORT F I=1:1 Q:$T(+I)=""""  S ST=$T(+I),OK=1 S ST2=I_$C(2)_ST X X2 Q:ER"
  S X2="S A=0 X X4 S:IJ=6&'$T ER=1 Q:ER"
  S X4="F IJ=1:1:6 U PORT W ST2_$C(13) X X5 U 0 W:OK ST2,! W:'OK ""?"",IJ Q:OK"
  S X5="S OK=0 F IJ1=1:1:10 U PORT R A:6 U 0 W:IJ1>1 ""."" I $TR(A,$C(2),"""")=$TR(ST2,$C(2),"""") S OK=1 Q"
  X X0
