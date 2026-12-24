%L2MENU ; VT220 OR PC               [ 15.03.19 08:21 ] [ 08.10.06 09:35 ] [ 17.09.06 13:15 ] 
 ;-- INPUT: MAC - NAME OF OPTIONS ARRAY
 ;          %L2MN("LEFT") - LEFT; %L2MN("TOP") - TOP
 ;          %L2MN("IND") - FOCUS,  $D(%L2MN("NOCLR")) - NO CLEAR IN FINISH
 ;          %L2MN("T2") - MUMPS COMMAND
 ;          $D(%L2MN("VIEW")) - VIEW ONLY
 ;          $D(%L2MN("NOCLB")) - NO CLEAR BACKGROUND (IN START)
 ;          $D(%L2MN("POP")) - EXIT TO LEFT, EXIT TO RIGHT
 ;
 ;-- OUTPUT: %I      - OPTION NUMBER
 ;           %L3MOPT - OPTION NAME
 ;           %TOMN   - EXIT FLAG ("LEFT" OR "RIGHT")
 ;---------------------------------------------------------------
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,MAC,@MAC,%L2MN,%CLEAR,%L3MOPT,%I,%HBRY,%TOMN) D ^%L1C
 I $$HZGTOUCH^%L2MOUSE,'$$KB^%L2MOUSE D  S %I=INDEX Q
 .D PRE
 .k ^l2mn0($p) M ^l2mn0($p)=^l2mn($p)
 .K ^l2mn($p)
 .M ^l2mn($p)=@MAC
 .I $D(^l2mn($P,0)) S %L1("T1")=^(0) K ^(0)
 .S MAC="^l2mn($p)"
 .S %L1("EU")=2 D ^%L1NU I FLAG'="" S INDEX=1
 .K ^l2mn($p) m ^l2mn($p)=^l2mn0($p)
 S F("CHISTS")=1,F("CHISTE")=2,F("SBROS")=3,F("IND")=4
 S F("ADDL")=5,F("DELL")=6,F("COR")=7,F("FIND")=8
 S F("SAVE")=9,F("REST")=10
 D USE I %XMSG(0)'>1 S %HBRY=""
 W %ENG K %L3MOPT S %TOMN=""
 I '$D(MAC) W *7,!!?5,"*** HASN'T NAME ARRAY !" Q
 I $D(@MAC)<10 W *7,!!?5,"*** HASN'T DATA !" Q
 S %L1TXT=MAC_"(0)"
 S %M=MAC_"(%I)" S %LL=0
 F %I=1:1 Q:'$D(@%M)  I $L($G(@%M))+6>%LL S %LL=$L($G(@%M))+6
 S %I1=%I-1 I %I1>20 D ^%L4MENU S:%I=0 %I=1 S %L2MN("IND")=%I G END
 S F10=0 I $D(%L2MN("F10")),%I1'>10 S F10=1
 I $D(%L2MN("LEFT")) S %SM=%L2MN("LEFT")
 I $D(%L2MN("TOP")) S %SMY=%L2MN("TOP")
 I $D(%L2MN("TOP0")) S %SMY0=%L2MN("TOP0")
 I $D(%L2MN("NOCLR")) S %CLEAR=%L2MN("NOCLR")
 I '$D(%SM) S %SM=80-%LL-4\2
 I %SM<1!(%SM>70) S %SM=80-%LL-4\2
 S:%SM<3 %SM=3
 S %SMX=%SM S:'$D(%SMY) %SMY=24-%I1-1\2
 I %SMY>22 S %SMY=24-%I1-1\2
 S:%SMY<1 %SMY=1
 D PRE
 I $D(@%L1TXT) D
 .S:'$D(%SMY0) %SMY0=$G(%SMY)-2 S:%SMY0=0 %SMY0=1 S:%SMY0<0 %SMY0=0
 .S %SAY=@%L1TXT_"++"_%SMY0_","
 .I '$D(%L2MN("LEFT")) S %SAY=%SAY_(78-(80-$L($TR(@%L1TXT,"{}",""))\2))_",H,I" X %XMSG
 .I $D(%L2MN("LEFT")) S %SAY=%SAY_(%L2MN("LEFT")+$L(@%L1TXT))_",H,I" X %XMSG
 D CL0 ;;N %CL0 S %CL0=$C(27,91)_"45;37m"
 D PHON F %I=1:1:%I1 D
 .S %XX=%SMX,%YY=%I+%SMY X %POSIC D PCST
 I $D(%L2MN("VIEW")) K %L2MN Q
 S %XX=%SM,%YY=%SMY X %POSIC S %I=$G(%L2MN("IND"),1) D INV S %NOM=""
CYC ;
 S (%A1,%B)=0
 I 1 F  R *%A:1 Q:$T  D ^%L1MSGBR I $P($H,",",2)\60-%L2MT D  S %L2MT=$P($H,",",2)\60
 .N %M,%L,%I,%NP S %TIM=$ZD($H,"24:60")
 .W *27,7 S %SAY="  "_$$^%L1DC($H,1)_"   "_%TIM_"  ++0,59,E" X %XMSG W *27,8
READ G:%TYPCRT="PC" 27 S ZB="",ZB0=$ZB
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $A(ZB0,1)=27,$D(%UPRCOD(ZB)),$T(@%UPRCOD(ZB))'="" G @%UPRCOD(ZB)
 I $A($E(ZB0))=27,ZB=113 G ESC
27 ;
 I %A=27 D DELAY R *%A1:%WAIT G:%A1<0 ESC D DELAY R *%B:%WAIT G:%B>0&(%A1'=79) SERV I %A1<0 G ESC
 I %A=25 G ESC
 I %A=24 W *27,7 N %XXMNU,%YYMNU S %XXMNU=%XX,%YYMNU=%YY D ^%L1CLC W *27,8 S %XX=%XXMNU,%YY=%YYMNU X %POSIC S $X=%XX,$Y=%YY G CYC
 I %A=20,$G(^zms($I))?1"^"."%"1U.E W *27,7 N %XXMNU,%YYMNU S ($X,%XXMNU)=%XX,($Y,%YYMNU)=%YY,%LS=2 D ^%L1ZMST W *27,8 S %XX=%XXMNU,%YY=%YYMNU X %POSIC S $X=%XX,$Y=%YY G CYC
 G:%A=13 END
 I $G(%UPRCOD($ZB))="ESC" G ESC
 I $G(%A1)>0,$G(%B)>0 N %A1B S %A1B=%A1_%B I $D(%UPRCOD(%A1B)),$D(F(%UPRCOD(%A1B))) S %B=F(%UPRCOD(%A1B))+49 G SERV
 I $L($ZB)>3,$D(%UPRCOD($ZB)),$D(F(%UPRCOD($ZB))) S %B=F(%UPRCOD($ZB))+49 G SERV
 I $L($ZB)>3,$D(%UPRCOD($ZB)) S %B=$G(@("%"_%UPRCOD($ZB))) G SERV
 I %A=27 G SERV
 I $C(%A)?1N S %NOM=%NOM_$C(%A)
 I %NOM?2N,(%NOM+1)>%I1 S %NOM=$E(%NOM,2)
 I (%NOM+1)>%I1 S %A=8 U 0 W *7
 I %A=8 S %NOM="" D CL S %IOLD=%I S %I=1 D VSV D SDVIG K %IOLD D INV G CYC
 I $C(%A)?1N D CL S %IOLD=%I S %I=%NOM+1 D VSV D SDVIG K %IOLD D INV G CYC
 G CYC
END D CL0 ;;S %CL0=$C(27,91)_"44;37m"
 S %L3MOPT=$G(@%M) K %A,%B,%M,@MAC,%LL,%B1,%B2,%NOM
 X %XCL ;W %ENG W *27,*91,0,"m"
 I '$D(%CLEAR) X %chista
 ;E  I %CLEAR=1 S %XX=0,%YY=%SMY-2 X %POSIC,%chiste
 ;E  I %CLEAR=2 S %XX=0,%YY=%SMY+%I1+2 X %POSIC,%chiste
 K %SM,%SMX,%SMY,%I1,%L2MN W:$D(%HBRY) %HBR I $D(^HBB) W ^HBB
 Q
VSV W *27,7 X %XCL S %SAY=$J($S(%NOM=""&(%I=1):" ",1:%I-1),2) X %XMSGN W *27,8 X %XCL
 Q
SDVIG ;
 Q:%I=%IOLD
 I %I>%IOLD F %KK=1:1:%I-%IOLD W %vniz
 F %KK=1:1:%IOLD-%I W %vverx
 Q
 ;-
ESC D CL S:'$D(%L2MN("ESC")) %I=1 G END
SERV ;;G:%B'=%VVERX&(%B'=%VNIZ)&(%B'=%LEVO)&(%B'=%PRAVO)&($C(%B)'?1N.N) CYC
 I %B=%VVERX G VVERX
 I %B=%VNIZ G VNIZ
 I %B=%PRAVO G PRAVO
 I %B=%LEVO G LEVO
 I %B>78,%B<90,%A1=79 S %B=%B-30 ;----- F1
 G:%B<48!(%B>(%I1+48)) CYC
 S %B1=%B-48,%B2=%I-%B1
 I %B2<0 D CL S %I=%B1,%pn=-%B2-1 X %vverxn D INV G:F10 END G CYC
 I %B2>0 D CL S %I=%B1,%pn=%B2-1 X %vnizn D INV G:F10 END G CYC
 G CYC
VVERX G:%I=1 VNM D CL S %I=%I-1 W %vverx D VSV,INV G:$G(@%M)["~" SERV G CYC
VNIZ G:%I=%I1 VVM D CL S %I=%I+1 W %vniz D VSV,INV G:$G(@%M)["~" SERV G CYC
PRAVO G:'$D(%L2MN("POP")) CYC D CL S %TOMN="RIGHT" G END
LEVO G:'$D(%L2MN("POP")) CYC D CL S %TOMN="LEFT" G END
 ;-
CL D CL0 X %XCL S %XX=%SMX,%YY=%I+%SMY X %POSIC D PCST Q
PCST ;
 W %HBR
 N A,WD S A=$G(@%M),WD=%LL-$L(A)+9
 ;;I $E($TR(A," ",""))="~" W $$KAV($E($$SPL^%L1FRM(A),2,255),WD) Q
 I $E($TR(A," ",""))="~" W $$KAV($E($$SPL^%L1FRM(A),2,255),%LL) Q
 I %ENGLISH W " "_$G(@%M),$J("",%LL-$L($G(@%M))-6)," - ",$$OPT(%I-1) Q
 W "- "_$$OPT(%I-1)_" -"_$J($$W^%L1C($G(@%M)),%LL-6) Q
 Q
OPT(%NMB) Q $S(F10:$S(%NMB=0:"ESC",1:"F"_%NMB),1:$J(%NMB,2))
 ;-
INV W:'$G(%CVET) *27,*91,7,"m" W:$G(%CVET) %CV("RF"),%CV("WB") S %XX=%SMX,%YY=%I+%SMY X %POSIC D PCST X %XCL
 Q
 ;-
KAV(%KOT,%DL) N KAV S KAV="" I %TYPCRT["VT" S KAV=$C(27)_"(0"
 D CL0
 S KAV=KAV_$TR($J("",%DL-$L(%KOT)\2+1)," ",$S(%TYPCRT["VT":$C(113),1:"-"))
 I %TYPCRT["VT" S KAV=KAV_$C(27)_"(B"
 S KAV=KAV_%LIGHT1_%CV("YF")_%KOT_%CCL
 I %TYPCRT["VT" S KAV=KAV_$C(27)_"(0"
 S KAV=KAV_$TR($J("",%DL-$L(%KOT)\2-1)," ",$S(%TYPCRT["VT":$C(113),1:"-"))
 I %TYPCRT["VT" S KAV=KAV_$C(27)_"(B"
 Q KAV
CL0 ;
 N BCGR
 S BCGR="MB"
 I %TYPCRT'="PC",%CVET S BCGR="BCB"
 I $D(%L2MN("CVB")) S BCGR=%L2MN("CVB")
 S %CL0=%CV(BCGR)_%CV("WF")
 S %CCL=$C(27,91,48,109)_%CL0
 S %L1RBCL=%CL0
 Q
PRE ;
 X:'$D(%CLEAR)&'$D(%L2MN("NOCLB")) %chista D
 .N %M,%L,%I,%NP S %TIM=$ZD($H,"24:60")
 .I %TYPCRT="PC",'$D(%L2MN("NOCLB")) D ^%L1CH
 N %AT S %AT=$$^%L1HEAD("")
 I $L(%AT) S %SAY=%AT_"++0,"_(80-(80-$L(%AT)\2))_",H,I" X %XMSG X %XCL
 S %SAY="  "_$$^%L1DC($H,1)_"   "_%TIM_"  ++0,59,E" X %XMSG S %L2MT=$P($H,",",2)\60
 I $D(^MSGSEND(+$$^%L1MRK("")))>9 W $C(27,91,72)_">>>"
 I $D(^PARSEND(+$$^%L1MRK("")))>9 S %SAY="<P>++0,4,EE,I" X %XMSG
 I $$NO^%L1CRDTC S %SAY="<X>++0,6,EE,I" X %XMSG
 D HZGDEV
 I $D(%L2MN("T2")) X %L2MN("T2")
 Q
PHON ;
 W %ENG X %XCL
 S %XX=%SM-1,%YY=%SMY+1 ;S %XX=%SM-3,%YY=%SMY-2
 S Y1=%YY,X1=%XX,Y2=%YY+%I1+1,X2=%XX+%LL+4
 D RBUA
 Q
CVET W %CL("RB") W $J("",%LL+4)
 I $G(%CVET) W *27,*91,%CL0,"m"
 E  W *27,*91,0,"m"
 Q
VNM D CL S %I=%I1,%pn=%I1-1 X %vnizn D VSV,INV G CYC
VVM D CL S %I=1,%pn=%I1-1 X %vverxn D VSV,INV G CYC
 Q
RBUA ; INPUT X1,X2,Y1,Y2
 S %L1RBCL="",%MENU=""
 I $D(%L2MN("CVB")) S %L1RBCL=$G(%CV(%L2MN("CVB")))
 D ^%L1RBUA K %L1RBCL
 Q
DELAY I %TYPCRT="PC1" F %II=1:1:%DELAY
 Q
USE ;
 I %TYPCRT="PC" U $P:(NOWRAP:NOECHO:NOESC) Q
 U $P:(NOWRAP:NOECHO:ESC)
 Q
HZGDEV ;
 N POS,DEV S POS=$$FUNC^%UCASE($$POS^%L2MOUSE) I POS=0 S POS=""
 S DEV=$P($P,"/",$L($P,"/")-1,$L($P,"/"))
 I $P(DEV,"/")="dev" S DEV=$P(DEV,"/",2)
 S %SAY=" "_%L3MYDVN_" "_$J($$FUNC^%UCASE(DEV),5)_" "_$J(POS,5)_" "_$J(%TYPCRT,5)
 S %SAY=%SAY_"++1,"_(79-$L(%SAY))_",EE,I" X %XMSG
 Q
 
