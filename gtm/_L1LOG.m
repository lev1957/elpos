%LOGON ;MJ;LOGON ROUTINE; [ 8/20/90  3:15 PM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP. 1990
 O 0::0 E  H
 U 0 U $P:(NOCENABLE) I $ZB($ZA,8,1) H 1 ; modem control timing
 S SV=$V(44),MU=$ZB($V(SV,-3,2),16,1),%PS=$S(MU:20480,1:51200)
 L  ZD  D EXPDATE S %RETRY=3,%PB=$V(SV+8,-3,2)
 S %UT=$V(SV+%PB+4) K BASELINE
 I $V(SV+2,-3,2)#2=0 D ^STU S SV=$V(44),MU=$ZB($V(SV,-3,2),16,1),%PS=$S(MU:20480,1:51200),%UI=1 S:$D(BASELINE) %VGI=0 G PGMR:$D(BASELINE),%LOGON ;AUTO STARTUP
 V 0:$J:$ZB($V(0,$J,2),250,1):2
LOGON ;
 S LOGON=$V(SV+4,-3,2)\64#2,CONSOLE=$V(SV+4,-3,2)\2048#2,SSD=$V(SV+4,-3,2)\32768#2
 I LOGON!CONSOLE!SSD,$P'=1 W !,"Signon not allowed now." H
 V 2:$J:1:2 ;SWITCH TO MGR's uci
 S CNFG=0 I $D(^SYS("CONFIG"))#2 S CNFG=$P(^SYS("CONFIG"),";",2) I CNFG="" S CNFG=0
 S CNFG=+^SYS("CONFIG",CNFG)
 U $P:(:::::1) I $D(^SYS(CNFG,"DDB",$P))#2 U $P:(:::::#FDFF) U $P:($P(^($P),",",5)::::$ZH($P(^($P),",",6)))
 I $ZB($ZA,258,1) HALT  ; check for nolog and output only bits
 S:$D(^SYS(CNFG,"PSIZE")) %PS=^SYS(CNFG,"PSIZE") I %PS=20480 S:$ZV["MSM-PC"!($ZV["MUMPS L-PC")&'MU %PS=51200
 G:'MU TTT S DDPBASE=$V($V(44)+388),VCNO=$V(DDPBASE+68,-3,2),SLNO1=$V(DDPBASE+72,-3,2),SLNO=SLNO1
 I VCNO F I=1:1:$V(DDPBASE+70,-3,2) S SLNO=SLNO+1,SLNO=$S(SLNO=2:3,SLNO=20:64,SLNO=200:256,1:SLNO)
 I VCNO&($P'<SLNO1)&($P<SLNO) S DI=$V($V($V(SV+300)+(4*$P))+72),SRVSTR=$V(DI+101,-3,$V(DI+100,-3,1),1) D  I VCNO&($P(SRVSTR,"`",4)'="") G TIEDLAT Q:'VCNO
 .S VCNO=0 F I=0:1 Q:$ZU(1,I)=""  I $D(^[$ZU(1,I)]SYS("LAT_SERV",1)) D  Q:VCNO
 ..S SLNO=-1 F  S SLNO=$N(^(SLNO)) Q:SLNO=-1  I $P(^(SLNO),"`")=SRVSTR S SRVSTR=^(SLNO),VCNO=1 Q
TTT S TTT=0 I $D(^SYS(CNFG,"DDB",$P))#2 S TTT=+$P(^($P),",",4) I $D(^SYS(CNFG,"TTT",TTT))#2 G TIEDTERM
 S %PB=$V(SV+8,-3,2) G:$D(^SYS("PASSWD"))#2=0 PROMPT
 U $P:(NOECHO:NOWRAP) W !,":" R %ID:180 U $P:(ECHO:WRAP) G ABORT:'$T,ABORT:%ID'=^SYS("PASSWD") K %ID
PROMPT ;
 I $ZB($V(2,-4,2),#200,1) D:$D(%) LOGPARMS(%) I $D(%ID) G:TIED TIEDTERM ; check for signon parms
 S:'$D(%INT) %INT=1
 I %INT W !,$ZV,"  Line #",$ZDEV($P) R "  UCI: ",%ID:180 G:'$T ABORT
 S %UCI=$P(%ID,":",1) I $L(%UCI)<1 G:$ZB($ZA,8,1) RETRY Q
 I %UCI[$C(0) W "       ...Invalid" G RETRY
 S %VGNA=$P(%UCI,",",2),%UCI=$P(%UCI,",",1)
 S:%VGNA="" %VGNA=$P($$^%L1ZU(0),",",2)
 I %UCI="" W "       ...Invalid" G RETRY
 I $D(^SYS("LOGON",%UCI)) I $P(%ID,":",2)'=$P(^SYS("LOGON",%UCI),":",4) S %OUI=$V(2,$J,2) G:$ZU(%UCI,%VGNA)'="" PROMPT1 W " ...Invalid" G RETRY
 I $D(^SYS("LOGON",%UCI)) S %ID=$P(^SYS("LOGON",%UCI),":",1,3),%VGNA=$E(%ID,5,7),%UCI=$P(%ID,",")
PROMPT1 I $P(%ID,":",3)'="" S %PS=$P(%ID,":",3)*1024 S:%PS<12288!(%PS>262144) %PS=$S($D(^SYS(CNFG,"PSIZE")):^("PSIZE"),1:20480)
 S %ID=$P(%ID,":",2)
UCINUM S %OUI=$V(2,$J,2),%UI=+$ZU(%UCI,%VGNA),%VGI=+$P($ZU(%UCI,%VGNA),",",2)
 I %UI=0 W "   ...UCI not found" G RETRY
PGMTST ;
 S %VGTB=$V($V(40+%PB+SV)+(%VGI*4))
 S %UCITB=%UI-1*32+$V(%VGTB+20)
 I $V(%UCITB+24,-3,3,1)'=$C(0,0,0) G:%ID=$V(%UCITB+24,-3,3,1) PGMR
 G:'$D(^SYS(CNFG,"PAC")) NOPAC
 I $V(%UCITB+24,-3,3,1)=$C(0,0,0) G:%ID=^SYS(CNFG,"PAC") PGMR
 I %ID="" W *7," ... invalid 'null' application id" G RETRY
NOPAC ;
 I $D(^%) ;CLEAR NAKED
 I $D(^%E) ;CLEAR NAKED
 V 2:$J:%VGI*32+%UI:2,108:$J:%PS:4 ;SWITCH TO NEW UCI
 G:%ID="" PGMR
 I %ID'?1.AN,%ID'?1"%".AN,%ID'?1"^".AN,%ID'?1"^%".AN W *7," ..invalid application id" G RETRY
 S:'$F(%ID,"^") %ID="^"_%ID
 I $D(^ ($P(%ID,"^",2)))=0 W *7," ..invalid application id" G RETRY
 K (%,%ID) G @%ID
PGMR ;
 I $D(^%) ;CLEAR NAKED
 V 0:$J:$V(0,$J,2)\2*2+1:2,2:$J:%VGI*32+%UI:2,108:$J:%PS:4 W:%INT "  Job #",$J K  X "ZR  Q"
 Q
TIEDTERM ;TIED TERMINAL
 I $G(TIED) ; from logon parms
 E  S TIED="",%UCI=$P(^(TTT),",",2),%ID=$P(^(TTT),",",1),%PS=$P(^(TTT),",",3)
 V 108:$J:%PS:4 S %UI=$ZU($P(%UCI,":"),$P(%UCI,":",2)),%VGI=$P(%UI,",",2),%UI=+%UI G RETRY:%UI'>0,PROMPT:%UI=1&(%ID="%LOGON"),NOPAC
TIEDLAT ;TIED TERMINAL FOR LAT
 S TIED="",SRVSTR=$P(SRVSTR,"`",4),%UCI=$P(SRVSTR,":",1),%ID=$P(SRVSTR,":",2),%PS=$S($P(SRVSTR,":",3)="":%PS,1:$P(SRVSTR,":",3)*1024)
 S %UCI=%UCI_","_$P($ZU(1,I),",",2)
 V 108:$J:%PS:4 S %UI=$ZU($P(%UCI,","),$P(%UCI,",",2)),%VGI=$P(%UI,",",2),%UI=+%UI G RETRY:%UI'>0,PROMPT:%UI=1&(%ID="%LOGON"),NOPAC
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
LOGPARMS(X) ; parse MSM logon parms
 ; TIED=1 -> UCI:PAC or UCI:RTN
 ; TIED=0 -> LABEL^RTN
 V 2:-4:$ZB($V(2,-4,2),#FDFF,1):2 ; turn off parms flag
 S X=$P(X," ",2,99)
 FOR  Q:'($E(X)="-"!($E(X)="/"))  DO  ; strip out unwanted parms
 . S %ID=$P(X," ")
 . I $E(%ID)="/" S X=$P(X," ",2,99) Q  ; /autoconfig
 . I %ID="-E"!(%ID="-e") S X=$P(X," ",2,99) Q  ; EMS flag
 . I %ID="-P"!(%ID="-p"),$E(%ID,4)'?1N S X=$P(X," ",2,99) Q  ; pause
 . S X=$P(X," ",3,99) Q  ; all other parms are two part
 S X=$P(X," ") ; ignore extra '-' parms
 I X="" K %ID Q  ; no signon specified
 I X?3U1":"1.ANP!(X?3U1","3U1":"1.ANP) S %ID=X,TIED=0,%INT=0  Q
 S %ID=$P(X,"["),%UCI=$P(X,"[",2)
 I %UCI="" S %UCI=$ZU(1,0) ; default to MGR
 E  S %PS=$P(%UCI,":",2),%UCI=$P(%UCI,":")
 I $G(%PS)="" S %PS=^SYS(CNFG,"PSIZE") ; partsize not entered
 E  S:%PS<1024 %PS=%PS*1024
 S %UCI=$TR(%UCI,"""]","") ; strip out " and ]
 I %UCI?3U S %UCI=%UCI_":"_$P($$^%L1ZU(0),",",2)
 E  S $E(%UCI,4)=":" ; for TIEDTERM subroutine
 S TIED=1,%INT=0 Q
EXPDATE ;
 G:$V(176,-4,4)>94599 EXPIRED
 Q:$H<($V(176,-4,4)-10)
 I $H+1<$V(176,-4,4) W !!,*7,"WARNING: ***THIS COPY OF MSM WILL EXPIRE IN ",$V(176,-4,4)-$H," DAY(S)" Q
 I $H+1=$V(176,-4,4) W !!,*7,"WARNING: ***THIS COPY OF MSM WILL EXPIRE TOMORROW" Q
EXPIRED ;
 W #,!,*7
 W !,*7,"***************************************************************"
 W !,*7,"*                                                             *"
 W !,*7,"*               ----  W  A  R  N  I  N G ----                 *"
 W !,*7,"*                                                             *"
 W !,*7,"*            !!! THIS COPY OF MSM HAS EXPIRED !!!             *"
 W !,*7,"*                                                             *"
 W !,*7,"*        CONTINUED USE WILL CAUSE UNPREDICTABLE RESULTS       *"
 W !,*7,"*                                                             *"
 W !,*7,"*..Please contact your MSM dealer for renewing this license...*"
 W !,*7,"*                                                             *"
 W !,*7,"***************************************************************"
 H
