%L1XM ;RTM;MSM CPU<->CPU TRANSMIT; [ 14.07.06 09:54 ] [ 31.01.06 20:24 ] [ 23.11.05 10:13 ]
 ; COPYRIGHT MICRONETICS DESIGN CORP. @1985
 ; If you need to send $C(1) or $C(2) through as data,
 ; pick another character and change the line INIT+1.
 ; %HT = wait time for READs (0 or 1)
 ; %DT = # of READs from IO device since last terminal read
 ; %DC = # iterations thru fast loop with no data received
 ; %RS = 1 if recording, 0 if not
 S %INT=0 K %MSM N GLD ; $D(%MSM) flag for calling from %TRANS
 N $ZT S $ZT="ZG "_$ZL_":ERROR^%L1XM"
 N %HB,%PRHB D ^%L1TS S GLD=$$^%L1GLD
GO S %HT=0,%DT=0,%DC=0,%RS=0,FLSTART=1,%HB=0 G:%INT INIT
 u $p W !?10,$P($P($ZV,","),"-")," - Transmission Utility"
 S %IO=$$MDPORT^%L1PORT I %IO S %IO=$G(@$$^W4DEV@(%IO)) I $L(%IO) G ASK1
ASK R !!,"I/O PORT? > ",%IO G:%IO="" EXIT
 G:%IO?1"^".E EXIT I %IO?1"?".E D QUE G ASK
 I '$D(^[GLD]dev(%IO)) U 0 W !,"Device ",%IO," is not defined ",*7 G ASK
 S %IO=^[GLD]dev(%IO)
ASK1 U $P I $I=%IO W !!,"Cannot select your own device.",*7 G ASK
 N $ZT S $ZT="ZG "_$ZL_":NOPEN^%L1XM"
 U $P:(CENABLE:CTRAP=$C(3))
 ;
 I '$$^%L1MDLCK(%IO) S %GET="A PORT OF MODEM IS BUSY !" D N^%L1GET G EXIT
 O %IO::0 E  W *7,"..line in use..waiting.." O %IO W "ready"
 S $ZT="ZG "_$ZL_":ERROR^%L1XM"
INIT U 0 W ! ;;S %ESC=$ZB($ZA,64,1) ; save escape processing status
 S %EXIT=$C(1),%RECORD=$C(2),%PRHB=$C(4)
 ;;V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 ; Turn off pass-all, esc processing, & tab control. Set terminators
 U %IO:(NOECHO:NOWRAP:TERM=$C(3,13))
 U $P:(NOECHO:NOWRAP:NOCENABLE:TERM=$C(3,13))
 S %ECHO=1
TERM ;
 U $P S %CR=13
 ;;D ^%L1DIAL(^PL("MDXON"),TEL)
 I $G(TEL) I $G(FLSTART)=1 S %X="AT"_$G(^PL("MDXON"))_"DTW"_TEL_$C(13) K FLSTART S %CR=13 I 1 S %ECHO=0 G TERM10
 R *%X0:%HT ;-- WAIT FOR COMMAND FROM KEYBOARD
 I %X0>31 S %HT=1
 I %X0=13 S %HT=0
 I %X0=$A(%EXIT) G EXIT
 I %X0=$A(%PRHB) S %HB=1-%HB
 ;
 S %X=$C(%X0),%X2=0
 ;
TERM10 U %IO W:$L(%X) %X
 S:$L(%X)!$T %DC=0,%HT=0 S %DT=0
 I %X["DT",%X["AT" S %ECHO=0
PORT ;
 U %IO R %Y:0 G:%INT!(%Y[$C(1)) EXIT ; %INT=1 - FROM ^TRANS
 I %Y[%PRHB S %HB=1-%HB
 S %Y1="" I $L(%Y) R %Y1:2
 S %Y=%Y_%Y1
 U $P W:$L(%Y) $TR(%Y,TS0,$S('$G(%HB):TS0,%XMSG(0)<0:TSS,1:TS1)) W:$T $C(%CR) W:%Y="+++" !
 I %Y="NO CARRIER"!(%Y="+++") S %ECHO=1
 S:$L(%Y)!$T %DC=0,%HT=0,%DT=%DT+1
 G TERM
EXIT ;
 D:%RS HALT ;;I $D(%ESC),%ESC U 0:(::::64)
 K %ESC,%X,%Y,%RS,%XN,%XE,%XS,%DC,%DT,%HT,%CR,%EXIT,%RECORD
 U $P:(ECHO:TERM=$C(13))
 I %INT!$D(%MSM) U $P:(CENABLE:CTRAP=$C(3)) K %INT Q  ; return to %TRANS
 I %IO'="" C %IO D CLOSE^%L1MDLCK(%IO) U 0 K %IO,%INT
 W:'$F($ZS,"DSCON") !,"Transmission Complete",!!
 Q
RECORD ;
 S:'$D(^XMIT) ^XMIT(0)=1
 S %XN=^XMIT(0),^XMIT(0)=%XN+1,%RS=1
 S %XS="",%XE=1,%X=$E(%X,2,999),^XMIT(%XN)=$H
 U 0 W !!,"Recording Started in ^XMIT(",%XN,",1)",!
 Q
HALT ;
 S:$L(%XS) ^XMIT(%XN,%XE)=%XS S %RS=0
 U 0 W !!,"Recording halted, last node is ^XMIT(",%XN,",",%XE,")",!!
 Q
NOPEN S %IO="" ; avoid <NOPEN> on <INRPT>
ERROR ;
 ;;I $F($ZS,"MXSTR") F %XE=%XE:1 G:%XS="" ERROR1 S ^XMIT(%XN,%XE)=$E(%XS,1,255),%XS=$E(%XS,256,9999)
 I $F($ZS,"CTRAP") U 0 W !!,"...Aborted." D EXIT Q
 I $F($ZS,"DSCON") DO:$I'=$P  D EXIT
 .U 0 W !!,"...Disconnected."
 U $P W !,$ZS
 D EXIT
 Q
ERROR1 S $ZT="ZG "_$ZL_":ERROR^%L1XM" Q ; resume after <MXSTR>
 ;
INT ;FROM TRANSFER UTILS
 S %INT=1 U $P:(NOCENABLE) G GO
 ;
QUE W !! F %IO=1:1 S %X=$T(TEXT+%IO) Q:%X=""  W $P(%X,";",2),!
 Q
TEXT ;
 ;Enter the port number to be used for the transmission.
 ;While the transmission is in progress, all characters except CTRL/A
 ;and CTRL/B will be passed through to the port.
 ;Use CTRL/B to start or stop recording of the information in the XMIT
 ;global, and CTRL/A to exit the program.
