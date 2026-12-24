%L1XMIT ;RTM;MSM CPU<->CPU TRANSMIT; [ 14.07.06 11:25 ] [ 13.07.06 14:19 ] [ 11.02.01 10:23 AM ]
 ; COPYRIGHT MICRONETICS DESIGN CORP. @1985
 ; If you need to send $C(1) or $C(2) through as data,
 ; pick another character and change the line INIT+1.
 ; %HT = wait time for READs (0 or 1)
 ; %DT = # of READs from IO device since last terminal read
 ; %DC = # iterations thru fast loop with no data received
 ; %RS = 1 if recording, 0 if not
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S %INT=0 K %MSM ; $D(%MSM) flag for calling from %TRANS
 S $ZT="ZG "_$ZL_":ERROR^%L1XMIT"
GO S %HT=0,%DT=0,%DC=0,%RS=0,FLSTART=1 G:%INT INIT
 u $p W #?10,$P($P($ZV,","),"-")," - Transmission Utility",!
 W !?10,"CTRL+A - EXIT"
 ;;I $G(^PL("MDPORT")) S %IO=^("MDPORT") G ASK1
ASK R !!,"I/O PORT? > ",%IO G:%IO="" EXIT G:%IO?1"^".E EXIT I %IO?1"?".E D QUE G ASK
 I '$D(@$$^W4DEV@(%IO)) U 0 W !,"Device ",%IO," is not defined ",*7 G ASK
ASK1 U $P I $I=@$$^W4DEV@(%IO) W !!,"Cannot select your own device.",*7 G ASK
 S %IO=@$$^W4DEV@(%IO)
 S $ZT="ZG "_$ZL_":NOPEN^%L1XMIT"
 U $P:(CENABLE)
 O %IO::12 E  U 0 W "..line in use " C %IO G ASK
 S $ZT="ZG "_$ZL_":ERROR^%L1XMIT"
 I '$$^%L1MDLCK(%IO) S %GETIN=0,%GET="A PORT OF MODEM IS BUSY ! OPEN IT - 1, EXIT - 0" D N^%L1GET G:'%S ASK D  I '$$^%L1MDLCK(%IO) U 0 W !," MODEM IS BUSY ! " G EXIT
 .D DELLOCK^%L2MOUSE(%IO)
 .U 0 W #!!,"I/O PORT > "_$G(@$$^W4DEVI@(%IO)),!
 S %FRST=1
 U %IO
INIT U 0 W ! ;
 S %EXIT=$C(1),%RECORD=$C(2)
 ; Turn off pass-all, esc processing, & tab control. Set terminators
 U %IO:(NOECHO:NOWRAP:TERM=$C(3,13))
 U $P:(NOECHO:NOWRAP:NOCENABLE:TERM=$C(3,13))
TERM ;
 U $P
 I $G(TEL) I $G(FLSTART)=1 S %X="AT"_$G(^PL("MDXON"))_"DTW"_TEL K FLSTART S %CR=13 I 1 G TERM10
 I $G(%FRST) S %FRST=0,%X="AT" G TERM1
 R %X:%HT ;-- WAIT FOR COMMAND FROM KEYBOARD
TERM1 S %CR=13
TERM10 G:$E(%X)=%EXIT EXIT
 D:$E(%X)=%RECORD
 .D @$S(%RS:"HALT",1:"RECORD") S %X=$E(%X,2,$L(%X)) Q
 ;
 U %IO W:$L(%X) %X W:$T $C(%CR) S:$L(%X)!$T %DC=0,%HT=0 S %DT=0
PORT ;
 U %IO R %Y:%HT G:%INT&(%Y[$C(1)) EXIT ; %INT=1 - FROM ^TRANS
 S %CR=13 U $P W:$L(%Y) %Y W:$T $C(%CR)
 S:$L(%Y)!$T %DC=0,%HT=0,%DT=%DT+1
 S:$L(%Y)&%RS %XS=%XS_%Y ;-- FOR RECORD
 I $T,%RS S ^XMIT(%XN,%XE)=%XS,%XE=%XE+1 K:%XS["OK" FLSTART S %XS=""
PORT1 I %DT>20 G TERM ; heavy incoming data, force check of CRT
 G TERM:$L(%X),PORT:$L(%Y)
 S %DC=%DC+1 G:%DC<500 TERM
 S %HT=1 ; READ timeout 1, goto slow mode
TERMWAIT ; TERMWAIT and PORTWAIT handle periods in which no data has been
 ; received from either side for %DC iterations through the
 ; TERM & PORT loop.
 U $P R %X#1:%HT E  G PORTWAIT
 G:%X=%EXIT EXIT
 I %X=%RECORD D @$S(%RS:"HALT",1:"RECORD") S (%DC,%DT,%HT)=0 G TERM
 S %CR=13
TW1 U %IO W %X W:'$L(%X) $C(%CR) S (%DC,%DT,%HT)=0 G TERM
 ;
PORTWAIT ;
 U %IO R %Y#1:%HT E  G TERMWAIT
 G:%INT&(%Y[%EXIT) EXIT ; %TRANS rtn or gbl selection finished
 S %CR=13
 U $P W %Y W:'$L(%Y) $C(%CR) S (%DC,%DT,%HT)=0
 ; If recording...
 S:$L(%Y)&%RS %XS=%XS_%Y ; add to captured string
 ; or terminate & file captured string
 I '$L(%Y),%RS S ^XMIT(%XN,%XE)=%XS,%XE=%XE+1,%XS=""
 G PORT
 ;
EXIT ;
 D:%RS HALT ;;I $D(%ESC),%ESC U 0:(::::64)
 K %ESC,%X,%Y,%RS,%XN,%XE,%XS,%DC,%DT,%HT,%CR,%EXIT,%RECORD
 ;;U:(%IO?.N)&(%IO'="") %IO:(:::::#001001:::$C(13,27))
 U $P:(ECHO:TERM=$C(13,27))
 I %INT!$D(%MSM) U $P:(CENABLE) K %INT Q  ; return to %TRANS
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
 ;;I $F($ZS,"INRPT") U 0 W !!,"...Aborted." D EXIT
 ;;I $F($ZS,"DSCON") DO:$I'=$P  D EXIT
 .U 0 W !!,"...Disconnected."
 U $P W !,$ZS
 D EXIT
 Q
ERROR1 S $ZT="ZG "_$ZL_":ERROR^%L1XMIT" G PORT1 ; resume after <MXSTR>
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
