%LOGON ;MJ;LOGON ROUTINE; [ 03/08/99  8:46 AM ] [ 11/23/93  11:15 AM ]
 ;Copyright Micronetics Design Corp. @1990
 K % S %LOGON=1
SYSTEM ;
 O 0::0 E  H
 U 0 U $P:(NOCENABLE) I $ZB($ZA,8,1) H 1 ; modem control timing
 S MU=$ZB($V(0,-4,2),16,1),%PS=$S(MU:20480,1:51200)
 G:$V(121,-4,1) LICENSE^%LOGON0
 L  ZD  D EXPDATE^%LOGON0 S %INT=1,%RETRY=3
 K BASELINE
 I $V(2,-4,2)#2=0 D ^STU S MU=$ZB($V(0,-4,2),16,1),%PS=$S(MU:20480,1:51200),%UI=1 S:$D(BASELINE) %VGI=0 G PGMR:$D(BASELINE),SYSTEM ;AUTO STARTUP
 V 0:$J:$ZB($V(0,$J,2),250,1):2
LOGON ;
 W $C(27,41,76)
 S LOGON=$V(4,-4,2)\64#2,CONSOLE=$V(4,-4,2)\2048#2,SSD=$V(4,-4,2)\32768#2
 I LOGON!CONSOLE!SSD,$I'=1 W !,"Signon not allowed now." H
 V 2:$J:1:2 ;SWITCH TO MGR's UCI
 S CNFG=0 I $D(^SYS("CONFIG"))#2 S CNFG=$P(^SYS("CONFIG"),";",2) I CNFG="" S CNFG=0
 S CNFG=+^SYS("CONFIG",CNFG)
 U $I:(:::::1) I $D(^SYS(CNFG,"DDB",$I))#2 U $I:(:::::#FDFF) U $I:($P(^($I),",",5)::::$ZH($P(^($I),",",6)))
 IF  I $ZB($ZH($P(^($I),",",6)),258,1) HALT  ; check for nolog and output only bits
 S:$D(^SYS(CNFG,"PSIZE")) %PS=^SYS(CNFG,"PSIZE") I %PS=20480 S:$V(0,-4,2)#16=8&'MU %PS=51200
 G:'MU TTT S LATBASE=$V($V(29,-5)+8,-3,0)
 I LATBASE,'$G(%LOGON) S DI=$V(4*$I+$V(7,-5),-3,0) I $ZB($V(DI+20,-3,4),#10000000,1) S DI=$V(DI+72,-3,0),SRVSTR=$V(DI+101,-3,$V(DI+100,-3,1),1) D  G:VCNO&($P(SRVSTR,"`",4)'="") TIEDLAT I 'VCNO W !!,"This LAT service has been disabled or deleted" H
 .S SRVSTR=$$UPCASE(SRVSTR)
 .S VCNO=0 F I=0:1:$V($V(58,-5)+8,-3,2)-1 D  Q:VCNO
 ..D VGINFO^%VGUTIL2(I,1) I '$ZB(VGFLAGS,#100,1) Q
 ..I $ZU(VGSYSUCI,I)="" Q
 ..I '$D(^[$ZU(VGSYSUCI,I)]SYS("LAT_SERV",1)),I=0 Q
 ..S SLNO="" F  S SLNO=$O(^(SLNO)) Q:SLNO=""  I $P(^(SLNO),"`")=SRVSTR,$P(^(SLNO),"`",3)="Y" S SRVSTR=^(SLNO),VCNO=1 Q
TTT S TTT=0 I $D(^SYS(CNFG,"DDB",$I))#2 S TTT=+$P(^($I),",",4) I $D(^SYS(CNFG,"TTT",TTT))#2 G TIEDTERM
 I $I>1,$D(^SYS(CNFG,"DDB",$I))#2=0,$D(^SYS(CNFG,"TTT","DYNAMIC"))#2 S TTT=^("DYNAMIC") G TIEDTERM
 G:$D(^SYS("PASSWD"))#2=0 PROMPT
 U $P:(NOECHO:NOWRAP) W !,":" R %ID:180 U $P:(ECHO:WRAP) G ABORT:'$T,ABORT:%ID'=^SYS("PASSWD") K %ID
PROMPT ;
 I $ZB(+$P($$LICINFO^%MSMOPS,"^",2),32,1) D
 .I $D(%),$ZUCASE(%)'["MGR:XXX" S %=%_" MGR:XXX"
 .I '$D(%) S %=" MGR:XXX"
 D:$D(%) LOGPARMS^%LOGON0(%) I $D(%ID) G:$G(TIED) TIEDTERM ; check for signon parms
 S:'$D(%INT) %INT=1
 I %INT W !,$ZV,"  Line #",$I,"  UCI: " D READ G:'$T ABORT
 S %UCI=$P(%ID,":",1) I $L(%UCI)<1 G:$ZB($ZA,8,1) RETRY Q
 I %UCI[$C(0) W "       ...Invalid" G RETRY
 S %VGNA=$P(%UCI,",",2),%UCI=$P(%UCI,",",1)
 S %USERVGNA=1 I %VGNA="" S %VGNA=$P($$^%L1ZU(0),",",2) S %USERVGNA=0
 I %UCI="" W "       ...Invalid" G RETRY
 I $D(^SYS("LOGON",%UCI)) I $P(%ID,":",2)'=$P(^SYS("LOGON",%UCI),":",4) S %OUI=$V(2,$J,2) G:$ZU(%UCI,%VGNA)'="" PROMPT1 W " ...Invalid" G RETRY
 I $D(^SYS("LOGON",%UCI)) S %ID=$P(^SYS("LOGON",%UCI),":",1,3),%VGNA=$E(%ID,5,7),%UCI=$P(%ID,",")
PROMPT1 I $P(%ID,":",3)'="" S %PS=$P(%ID,":",3)*1024 S:%PS<12288!(%PS>262144) %PS=$S($D(^SYS(CNFG,"PSIZE")):^("PSIZE"),1:20480)
 S %ID=$P(%ID,":",2)
UCINUM S %OUI=$V(2,$J,2),%UI=+$ZU(%UCI,%VGNA),%VGI=+$P($ZU(%UCI,%VGNA),",",2)
 I %UI'=0 G PGMTST
 S %TEMPVGNA=%VGNA
 I %UI=0 F %VGI=0:1:$V($V(58,-5)+8,-3,2)-1 S %TEMPVGNA=$P($ZU(1,%VGI),",",2) I %TEMPVGNA'="" S %UI=+$ZU(%UCI,%TEMPVGNA) Q:%UI
 I %UI=0 W "   ...UCI not found" G RETRY
 S:'%USERVGNA %VGNA=%TEMPVGNA
 S %UI=+$ZU(%UCI,%VGNA),%VGI=+$P($ZU(%UCI,%VGNA),",",2)
 I %UI=0 W "   ...Invalid Volume Group" G RETRY
PGMTST ;
 S %PGMR=$$UCIPSWD^%VGUTIL2(%VGI,%UI)
 I %PGMR'="" G:%ID=%PGMR PGMR
 G:'$D(^SYS(CNFG,"PAC")) NOPAC
 I %PGMR="" G:%ID=^SYS(CNFG,"PAC") PGMR
 I %ID="" W *7," ... invalid 'null' application id" G RETRY
NOPAC ;
 I $D(^%) ;CLEAR NAKED
 I $D(^%E) ;CLEAR NAKED
 V 2:$J:%VGI*32+%UI:2,108:$J:%PS:4 ;SWITCH TO NEW UCI
 G:%ID="" PGMR
 S:'$F(%ID,"^") %ID="^"_%ID
 S I=$P(%ID,"^",2) I I'?1A.7AN,I'?1"%".7AN W *7," ..invalid application id" G RETRY
 S I=$P(%ID,"^") I I'="",I'?1A.7AN,I'?1"%".7AN,I'?1.8N W *7," ..invalid label" G RETRY
 I $E($P(%ID,"^",2))'="%",$D(^ ($P(%ID,"^",2)))=0 W *7," ..invalid application id" G RETRY
 K (%,%ID) G @%ID
PGMR ;
 I $D(^%) ;CLEAR NAKED
 V 0:$J:$ZB($V(0,$J,2),1,7):2,2:$J:%VGI*32+%UI:2,108:$J:%PS:4
 S EXP=$G(EXP) I $ZB(+$P($$LICINFO^%MSMOPS,"^",2),32,1) D
 .W:'EXP $ZV,"  "
 .S:'%INT %INT=1 W "Line #",$I
 W:%INT "  Job #",$J K  X "ZR  Q"
 Q
READ ; Read user login
 ; returns $T=0 if timeout
 I $ZB($V(0,-4,2),#F0F,1)=#800 U $P:(NOECHO:NOWRAP) R %ID:180 S:%ID?3L1":".E %ID=$$UPCASE(%ID) U $P:(ECHO:WRAP) Q  ; MUMPS/VM
 NEW X,Y,BS,DEL
 U $P:(NOECHO:NOWRAP) ; echo off
 S DEL=$V(126,-4,1),BS=$V(127,-4,1)
 S X=""
 R "" ; flush type-ahead
 F  R *Y:180 Q:Y=13!'$T  DO  ; $T set here, not modified hereafter
 .I (Y=8!(Y=127)&'BS)!(Y=BS) DO  Q  ; process backspace
 ..Q:X=""  W $C(8,32,8) ; erase #
 ..S X=$E(X,1,$L(X)-1) ; remove last char
 .I (Y=21!(Y=24)&'DEL)!(Y=DEL) DO  Q  ; line delete
 ..Q:X=""
 ..F Y=1:1:$L(X) W $C(8,32,8) ; erase the line
 ..S X="" Q
 .I Y>96 S Y=Y-32
 .S X=X_$C(Y) W $C(Y) Q  ; echo * for each char
 U $P:(ECHO:WRAP) ; echo on
 S:X?3L1":".E!(X?3L1","3L1":".E) X=$$UPCASE(X) ; if UCI entered in lower case, -> upper
 S %ID=X Q
UPCASE(X) Q $TR(X,"abcdefghijklmnopqrstuvwxyz","ABCDEFGHIJKLMNOPQRSTUVWXYZ")
TIEDTERM ;TIED TERMINAL
 I $G(TIED) ; from logon parms
 E  S TIED="",%UCI=$P(^(TTT),",",2),%ID=$P(^(TTT),",",1),%PS=$P(^(TTT),",",3)
 S %UI=$ZU($P(%UCI,":"),$P(%UCI,":",2))
 G TIEDGO
TIEDLAT ;TIED TERMINAL FOR LAT
 S TIED="",SRVSTR=$P(SRVSTR,"`",4),%UCI=$P(SRVSTR,":",1),%ID=$P(SRVSTR,":",2),%PS=$S($P(SRVSTR,":",3)="":%PS,1:$P(SRVSTR,":",3)*1024)
 S %UCI=%UCI_","_$P($ZU(1,I),",",2),%UI=$ZU($P(%UCI,","),$P(%UCI,",",2))
TIEDGO ;
 V 108:$J:%PS:4 S %VGI=$P(%UI,",",2),%UI=+%UI
 I %UI=1,%ID="%LOGON" K TIED G PROMPT
 G NOPAC:%UI>0 W " ..UCI not found" G RETRY
INT ;
 S %INT=0,%UCI=%ID,%RETRY=0 G LOGON
RETRY ;
 I $D(TIED) W !," ..logon aborted" H 2 Q
 V 2:$J:1:2 ;SWITCH TO MGR's uci
 S %RETRY=%RETRY-1 G:%RETRY PROMPT
 W !!,"Logon aborted.." H 2
 I $D(%OUI) V 2:$J:%OUI:2 ;SWITCH back to original UCI
ABORT Q
%MGR ;Entry to put user back into MGR and goto error subrtn (VALIDATE)
 V 2:$J:1:2 I $D(%ZT) G:%ZT'="" @%ZT
 Q
