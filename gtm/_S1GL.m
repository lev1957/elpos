%S1GL N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%S1GL) D ^%L1C ; [ 13.01.06 11:22 ] [
 S USTR=0 K OLDMAC N %HBRY,%S2V
ZAPR1 N $ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":ER^%S1GL" K %INV S %TO=""
 I $G(%S1GL("MAC"))="" K %S1GL("MAC")
 I $D(%S1GL("MAC")) S MAC=%S1GL("MAC") K %S1GL G M
 S %S="^",%BE="E"
M0 K %HBRY W %ENG U $P W #!," NAME OF GLOBAL (EXIT - <ESC> : " D ^%ZMSL
 K %INV S MAC=%S
M I MAC="??"!(MAC="^??")!(MAC="^^D")!(%TO="F7") D ^%GD G ZAPR1
 G:MAC=""!(MAC="^")!(%TO="END") END I MAC="?"!(MAC="^?") D INSTR K MAC G M0
 I $E(MAC)'="^" S MAC="^"_MAC
 I $$^%L1DISP(USTR) U $P:(ECHO:WRAP:NOESC) W !! K %Q,%HBRY S %Q("Z")="HEBREW",%Q("U")="Y" S %Q("X")=1,%Q("Y")=$Y D ^%S1ASK I YES W %HBR S %S2V("HBRY")=""
 I $$^%L1DISP(USTR) K:'YES %HBRY
 I $E(MAC,$L(MAC))=":" S MAC=$E(MAC,1,$L(MAC)-1) D ^%L4NU G:FLAG'="" ZAPR1
 S OLDMAC=MAC
 I '$D(@MAC) W !,*7,"*** ISN'T GLOBAL !!! " G ZAPR1
 S %S3G("MAC")=MAC,%S3G("VIEW")="" D B^%S3GLKR G ZAPR1
 Q
END K USTR Q
INSTR W !,"***********************************************************"
 W !,"  ENTER REFERENCE"
 W !,"  OR REFERENCE & ':' IN ORDER TO SEARCH A NODE"
 W !,"  OR ?? TO TYPE GLOBAL DIRECTORY "
 W !,"***********************************************************",!
 Q
ER I $ZS["CTRAP" U 0 W !,*7,"INTRERUPT..." G Z
 W !,*7,"ERROR:",$ZS G Z
 W !,"$R=",$R
 Q
Z U $P W !! S %S=0,CIST="03",%LS=1 W "DEVICE ? (0,3)> " D ^%ZMSL S USTR=%S G END:USTR=""
 I USTR'=0&(USTR'=3) W *7,!?20,"*** ERROR !" G Z
 G ZAPR1
