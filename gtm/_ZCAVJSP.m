%ZCAVJSP ; wrapper for Mumps for JSP interaction. [ 07.12.20 10:57 ] [ 30.06.18 15:31 ] [ 01.10.17 12:31 ] 
 ; A single M job will handle many JSP pages, one at a time.
 ;----------------------------------------------------------
 ;------------------------ MAIN ----------------------------
 S D="_"
 D EXEC
 Q
 ;-----------------------------------------------------------
 ;
INIT ; init the job
 ;D INJ^%INTGET
 Q
 ;
CLEAR ; clear the job, on the beginning of each page handling
 ;D EXJ^%INTGET
 K
 ZD
 Q
 ;
EXEC ; main loop
 S $ZT="ZG "_$ZL_":ERR^MJSP"
 D NOECHO
 D U00
 W "~","~~> "
 ;;U 0 H 0
 R %COMMAND
 ;;S ^ZCAVCMD(+$G(JB),$O(^ZCAVCMD(+$G(JB),""),-1)+1)="EXEC:"_%COMMAND
 X %COMMAND
 G EXEC
 ;
REMSAVE(CODE) ; save M code for later execution by a remote browser
 ; CODE - The code to execute later
 ; generate a random key to save this code in
 ;-----------------------------------------------
 ;
 N $ZT S $ZT="ZG "_$ZL_":ERRS^MJSP"
 S CODE="D CWD^MJSP("""_$$PWD^MJSP()_""") "_CODE
 I $D(JB) S CODE="S JB="""_JB_""" "_CODE
 N KEY
 F  D  Q:'$D(^[$$^W3MAIN]CacheTempJSP(KEY)) ; Was ^["USER"]Ca... -- *** LEV
 .S KEY=$$KEYGEN()
 S ^[$$^W3MAIN]CacheTempJSP(KEY)=CODE
 ;;S ^ZCAVCMD(+$G(JB),$O(^ZCAVCMD(+$G(JB),""),-1)+1)="REMSAVE:"_CODE
 W KEY
 Q
 ;
KEYGEN() ; generate a random key. key is a 56 char long alphanumeric sequence
 N KEY,CHAR,I S KEY=+$H_$TR($J($G(JB),10)," ",0)_$TR($J($P($H,",",2),5)," ",0)
 F I=1:1:16  D  ; --- WAS 36
 .S CHAR=$R(36)
 .I CHAR>9 S CHAR=$C(55+CHAR) ; English capital letters
 .S KEY=KEY_CHAR
 Q KEY
 ;
REMEXEC(KEY)  ; remote execution of M label, called from the browser
 ; KEY - a one time random key, that will lead us to the M label
 ;       That was previously stored in it
 ;
 ; ARGS - optional arguments passed by the javascript, in the form
 ;       of AVG1=VAL1,ARG2=VAL2,...
 ;--------------------------------------------------------------------
 ;
 Q:$G(KEY)=""
 N $ZT S $ZT="ZG "_$ZL_":ERRS^MJSP"
 N %COMMAND
 S %COMMAND=$G(^[$$^W3MAIN]CacheTempJSP(KEY))
 ;;S ^ZCAVCMD(+$G(JB),$O(^ZCAVCMD(+$G(JB),""),-1)+1)="REMEXEC:"_%COMMAND
 I %COMMAND="" W "ERROR: key "_KEY_" not found",! Q
 I '$G(JB) S JB=+$E(KEY,6,15)
 I $G(ARGS)'="" D URI("ARGS",ARGS) S @ARGS
 X %COMMAND
 Q
 ;
ERR  ; Error trap
 H 1
 S $ZT="ZG "_$ZL_":HALT^MJSP"
 D NOECHO
 ;;W "ERR> ",$ZS,!
 N DATE S DATE=$$DATE
 N ZH S ZH=$O(^ERR(DATE,99999999),-1)+1 ; *** LEV
 S ^ERR(DATE,ZH,+$G(JB))=$ZS
 S ^ERR(DATE,ZH,+$G(JB),"$H")=$H ; *** LEV
 S ^ERR(DATE,ZH,+$G(JB),"CMD")=$G(%COMMAND)
 N I F I=0:1:$STACK D
 . S ^ERR(DATE,ZH,+$G(JB),I,"MCODE")=$STACK(I,"MCODE")
 . S ^ERR(DATE,ZH,+$G(JB),I,"PLACE")=$STACK(I,"PLACE")
HALT H  ;H 2 G EXEC
 ;
ERRS  ; Error trap
 H 1
 N $ZT S $ZT="ZG "_$ZL_":ERRSE^MJSP"
 D NOECHO
 N DATE S DATE=$$DATE
 N ZH S ZH=$O(^ERR(DATE,99999999),-1)+1 ; *** LEV
 S ^ERR(DATE,ZH,+$G(JB))=$ZS
 S ^ERR(DATE,ZH,+$G(JB),"$H")=$H ; *** LEV
 S ^ERR(DATE,ZH,+$G(JB),"CMD")=$G(%COMMAND)
 N I F I=0:1:$STACK D
 . S ^ERR(DATE,ZH,+$G(JB),I,"MCODE")=$STACK(I,"MCODE")
 . S ^ERR(DATE,ZH,+$G(JB),I,"PLACE")=$STACK(I,"PLACE")
ERRSE W "SE.NOK",!
 Q
 ;
DATE() ; Return the date in format YYYYMMDD
 N ZV S ZV=$$ZV
 ;;I ZV["MVX" Q $ZDATE($H,8) ;; *** LEV
 I ZV["GTM" Q $ZDATE($H,"YEARMMDD")
 Q "UNKNOWN"
 ;
ZV() ; Return system type
 ; for Cache open/M ISM all intersystems mumps "MVX"
 ; for GTM (sanches mumps) "GTM"
 ; for micronetics "MSM"
 ; for dsm "DSM"
 ; for dtm "DTM"
 ;---------------------------------------------------
 N SYS
 S SYS=$$SYS
 I SYS?1"Cache".E  Q "MVX"
 I SYS?1"M/S".E    Q "MVX"
 I SYS?1"Open M".E Q "MVX"
 I SYS?1"MSM".E    Q "MSM"
 I SYS["DSM"       Q "DSM"
 I SYS?1"DTM".E    Q "DTM"
 I SYS?1"GT.M".E   Q "GTM"
 Q "UNKNOWN"
 ;
NOECHO ; Turn off the echo on the terminal device
 N ZV,PLT S ZV=$$ZV,PLT=$$PLT
 U 0:(NOECHO:NOWRAP:NOCENABLE) ; NOWRAP - *** LEV
 ;;I ZV["MSM" U 0:(::::1) ;;*** LEV
 ;;I ZV["MVX" U 0:(:"+S") ;;*** LEV
 Q
 ;
U00 ; Cancel line wrap on terminal device
 N ZV,PLT S ZV=$$ZV,PLT=$$PLT
 U 0:(NOECHO:NOWRAP:NOCENABLE) ; NOWRAP - *** LEV
 ;;I PLT["VAX"!(ZV["GTM") U 0:WIDTH=0 Q
 ;;I ZV["MSM"!(ZV["MVX") U 0:0 ;; *** LEV
 Q
 ;
PLT() ; PLATFORM
 ; /**
 ;  * return Operating system platform
 ;  * example for linux the unix vendor (IBM/HP/SUN...)
 ;  * for windows-nt and 2000 "NT"
 ;  * for vms "VAX"
 ;  * for GTM "PC386"
 ;  * see also $$ZV
 ;  */
 ;--------------------------------------------------------
 ;
 N SYS,ZV S SYS=$$SYS,ZV=$$ZV
 I ZV="MVX" Q $P($P(SYS,")",1),"(",2) ;; *** LEV
 I SYS["MSM-PC/PLUS" Q "PC386"
 I SYS["MSM-PC/386" Q "PC386"
 I ZV="MSM",$$ZVER="2.2.6" Q "PC386"
 I SYS["MSM-PC" Q "PC"
 I ZV="DSM",SYS["PDP" Q "PDP"
 I ZV="DSM",SYS["VAX" Q "VAX"
 I ZV="GTM" Q:$P(SYS," ",4)="x86" "PC386" Q $P(SYS," ",4)
 Q "UNKNOWN"
 ;
ZVER() ;
 ; /**
 ;  * return system type version (see also $$ZV)
 ;  * for example cache 4.1.5 $$ZVER="4.1.5|
 ;  */
 ; VERSION (NUMBER.NUMBER.NUMBER OR NUMBER.NUMBER-NUMBER.NUMBER)
 ;--------------------------------------------------------------
 ;
 N SYS,ZV S SYS=$$SYS,ZV=$$ZV
 I ZV="MVX" S SYS=$P(SYS,")",2) Q $P(SYS," ",2)
 I ZV="MSM" Q $P(SYS,"Version ",2)
 I ZV="GTM" Q $E($P(SYS," ",2),2,99) ;GT.M V4.2-000 Linux x86
 Q $P(SYS," ",3)
 ;
CWD(%UCI) ; SWITCH TO ANOTHER NAMSPACE (A.K.A. UCI)
 ;    !! DONT USE THIS LABEL !! FOR INTERNAL USE ONLY !!
 ; (IN MSM MUST BE="UCI,VOL")
 ; (IN MSQL MUST BE="/dir/dir/")
 ;----------------------------------------------------------
 ;
 ;;S ^TEST("1")=%UCI
 ;
 ;-------------------------------- *** LEV --> COMMENT -----
 ;; I $$SYS?1"Cache".E D  q
 ;;.ZN %UCI
 ;;.I $D(^ROUTINE("HAVILA")) D ON^HAVILA
 ;;I $$ZV["MVX" D  Q
 ;;.I $ZU(39,$$MGR)
 ;;.I $ZU(5,%UCI)
 ;;.I $D(^ROUTINE("HAVILA")) D ON^HAVILA
 ;;I $$ZV["MSM" D  Q
 ;;.N %UCN
 ;;.I %UCI'["," S %UCI=%UCI_","_$P($ZU(0),",",2)
 ;;.S %UCN=$ZU($P(%UCI,",",1),$P(%UCI,",",2)),%UCN=$P(%UCN,",",2)*32+%UCN
 ;;.V 2:$J:%UCN:2
 ;;I $$ZV["DSM",$$OS="VMS" D  Q
 ;;.I %UCI'["," S %UCI=%UCI_","_$P($ZU(0),",",2)
 ;;.X "I $ZC(%SETUCI,$P(%UCI,"","",1),$P(%UCI,"","",2))"
 ;---------------------------------------------------------------
 ;
 I $$ZV["GTM" D  Q
 .S $ZPROMPT=%UCI_">"
 .
 ;.S $ZGBL=$$GBL^%ZUCIMAP(%UCI)
 ;.S ^TEST(1)="KUKU"
 ;.I %UCI="MGR" S $ZROU=$$RTN^%ZUCIMAP("MGR") Q
 ;.S $ZROU=$$RTN^%ZUCIMAP(%UCI)_" "_$$RTN^%ZUCIMAP("MGR")
 ;.S $ZGBL=$$GBL^%ZUCIMAP(%UCI)
 ;;ZT "UNKNOWN SYSTEM"
 Q
 ;
PWD() ; GET CURRENT WORKING NAMESPACE
 ; /**
 ;  * Return mumps current UCI or NameSpace
 ;  * in cache return Namespace. in Openm return directory.
 ;  * in gtm return UCI "MLI" in msm return UCI
 ;  *
 ;  * example S MYUCI=$$UCI^%ZCAVV S GLO=$NA(^[MYUCI]W(JB))
 ;  */
 ;-----------------------------------------------------------
 N A
 I $$ZV["GTM" S A="MGR" Q A   ;; *** dima
 ;;I $$ZV["MVX" S A=$ZU(5)    ;; *** LEV
 ;;E  S A=$ZU(0)              ;; *** LEV
 S A=$TR(A,"_")
 Q A
 ;
OS() ;
 ; /**
 ;  * return Operating system type (above the mumps)
 ;  * example for linux and other unix "UNIX"
 ;  * for windows-nt and 2000 "NT"
 ;  * for vms "VMS"
 ;  * see also $$ZV
 ;  */
 ;--------------------------------------------------
 N SYS,ZV S SYS=$$SYS,ZV=$$ZV
 I SYS["Unix" Q "UNIX"
 I SYS["UNIX" Q "UNIX"
 I SYS["VMS" Q "VMS"
 I SYS["VAX DSM" Q "VMS"
 I SYS["MSM-PC" Q "DOS"
 I SYS["DSM" Q "DSM"
 I SYS["DTM" Q "DOS"
 I SYS["Windows NT" Q "NT"
 I SYS["Windows 95" Q "WINDOWS"
 I ZV="GTM",SYS["Linux" Q "UNIX"
 Q "UNKNOWN"
 ;
MGR() ;
 ; /**
 ;  * Return mgr UCI name
 ;  *
 ;  */
 ;-----------------------
 I $$NS Q "MGR"
 ;;I $$ZV["MVX" Q $ZU(12)
 I $$ZV["GTM" Q "MGR"
 ;;Q $ZU(1,0)            ;;*** LEV
 Q
 ;
NS() ; =1 IF NAMESPACE METHOD
 I $$ZV'["MVX" Q 0
 I $$OS="NT" Q 1
 I $$SYS?1"Cache".E Q 1
 Q 0
 ;
SYS() Q $ZV
 ;
 ;
 ;------------------------------------------------
 ;          Test labels for the examples         ;
 ;------------------------------------------------
 ;
TBLTEST ;
 W "NAME=id,TYPE=N",!
 W "NAME=first,TYPE=E",!
 W "NAME=last,TYPE=E",!
 W "NAME=address,TYPE=E",!
 W ">>>DATA",!
 W "1_sidney_Levy_Rechasim",!
 W "2_Yishai_Pinchover_Haifa",!
 W "3_Uri_Schor_Zichron Ya'akov",!
 W "4_Dima_Sandratski_Tel Aviv",!
 Q
 ;
MULTTEST(T) ;
 N I,J
 W "NAME="_$$H2U^%L1FRM("al")_",TYPE=H",!
 F I=1:1:T W "NAME="_$$H2U^%L1FRM($C(95+I))_",TYPE=N",!
 W ">>>DATA",!
 F I=1:1:T D
 . W I
 . F J=1:1:T W "_"_(I*J)_$$H2U^%L1FRM($C(95+J))
 . W !
 Q
 ;
SQRTEST; return arg^2
 Q:'$D(arg)
 W arg*arg
 Q
 ;
URI(IND,CONT) ; 
 I $G(IND)="" Q 
 ;;S ^URI(IND)=$G(CONT)
 Q 
 
 
 
 
 
 
 
 
 
