%DEBUGI1 ;BPS;EXECUTION DEBUGGING AID;[ 07/31/90  5:36 PM ] [ 04/25/98 10:35 AM ] [ 07/31/90  5:36 PM ] [ 04/25/98 10:07 AM ]
 ;COPYRIGHT 1988 (C) MICRONETICS DESIGN CORP.
 W *7,!!,"Routine must be called at an entry point" Q
CMD ;
 N D,X S D=$V(280,$J,4,8),%DEBUG02=$E(%DEBUG00,2),X=$F("BCEHLRST",%DEBUG02)-1
 I $D(^%dbg($P,"B")) D  G BRKSET ;*** LEV
 .N N,N1,OK S N="" F  S N=$O(^%dbg($P,"B",N)) Q:N=""  D
 ..S OK=0 F N1=1:1:10 Q:$V(N1*48+D+160)=0
 ..I N1<9 S %BRKPT(N1)=^(N)_":1;" K ^(N)
 .D ZR
 D ZR
 I X<0 S X=$F("bcehlrst",%DEBUG02)-1
 G:X>0 @$P("BRK,CTR,ENVIRON,HELP,LTR,RET,STACK,TOG",",",X)
 W !,"** INVALID '/' COMMAND **" Q
STACK ; Format the Execution Stack
 N D,XL,RL,LI,NA,LE,ET S D=$V(280,$J,4,8),XL=$V(D+16),ET=1
 F LE=$V(D+22,-3,2):-1:0 W !,$J(LE,2),") " S RL=$V(XL+4) D PRINTLEV S XL=$V(XL) Q:XL=0
 Q
PRINTLEV ;
 S:$R'["%dbg" zr=$R
 D ZR
 I $V(XL+8,-3,1)=0 W "*XECUTE*" S NA=$V(XL+68,-3,4),LI=$V(XL+66,-3,2) G:'LI PRTLINE1 V D+42::LI:2,D+752::$V(NA,-3,LI,9)::9 G PRTLINE
 S NA=$V(XL+78,-3,2),LI="+"_$S(NA>0:NA,1:1),NA="^"_$V(RL+12,-3,$V(RL+11,-3,1),1)
 W LI,NA Q:NA="^"
 L ^%dbg:0 I  U 0 S ^%dbg=$P_"^"_$$^%L1ZU(0),^%dbg($P)=LI_NA X "S LI=$P($T("_LI_NA_"),"" "",2,999)"
 D ZR
 V D+42::$L(LI):2,D+752::LI::9
PRTLINE ;
 V D+40::$V(XL+60,-3,2):2,D+3::1:1 ZM 3 S LI=$V(D+38,-3,2)
 W ":",$V(D+32,-3,2),":",$V(D+34,-3,2) W ":",$V(XL+60,-3,2),": "
 I LI=65535 W "<NO source available> "
 E  W $V(D+752+LI+$S($ZB($V(0,-4,2),128,1):LI,1:0),-3,$V(D+42,-3,2)-LI,9)
PRTLINE1 ;
 S LI=$V(XL+84,-3,1)
 I ET,LI W !,"    $ZTRAP=""",$V(XL+85+($ZB($V(0,-4,2),128,1)'=0),-3,LI,9),""""
 Q
BRK N BP,CMD,ENT,DSP,ROUT,%BRKPT,B,E,A,F S F=0
 S E=$E(%DEBUG00,3,999) G:$L(E)=0 BRKDISPA
 I $E(E)="=" F B=1:1:9 Q:$V(B*48+D+160)=0
 E  I $E(E)?1N S B=+E,E=$E(E,2,999)
 E  W *7,!,"Invalid Break Number" Q
 I $L(E)=0 D BRKDISP W:'F " ... Breakpoint not defined" Q
 I $E(E)'="=" W *7,!,"Invalid Syntax" Q
 I $L(E)>1 S %BRKPT(B)=$E(E,2,999) G BRKSET
 F  R " EntryRef: ",ENT Q:ENT'="?"  W !,"Specify a MUMPS entry reference; i.e. Label+no^routine",!,?20," or RETURN to delete current break point",!
 I ENT="" S %BRKPT(B)="" G BRKSET
 F  R " Command Number: ",CMD Q:CMD'="?"  W !,"Specify a relative command number in line; First command is number 1",!
 I CMD'="" S ENT=ENT_":"_CMD
 F  R " Action: ",A Q:A'="?"  W !,"Specify MUMPS code to be executed at the time the break point is reached",!
 I A'="" S:CMD="" ENT=ENT_":" S ENT=ENT_";"_A
 S %BRKPT(B)=ENT
BRKSET F B=-1:0 D  Q:B=-1
   . S B=$N(%BRKPT(B)) Q:B=-1  I %BRKPT(B)="" V B*48+D+160::0:2 Q
   . S E=$P(%BRKPT(B),";",1),A=$P(%BRKPT(B),";",2)
   . I E["^" S ENT=$P(E,"^",1),ROUT=$P(E,"^",2),CMD=$P(ROUT,":",2),ROUT=$P(ROUT,":",1)
   . E  S ENT=$P(E,":",1),CMD=$P(E,":",2),ROUT=""
   . S DSP=0 D BRKSET1
 V D+3::2:1 ZM 3 ;RECOMPILE ALL BREAK POINTS
 F B=-1:0 D  Q:B=-1  I E V BP::0:2 W !,"B",B,": *** ",$P("Routine,Line,Command",",",E)," not found ***"
   . S B=$N(%BRKPT(B)) Q:B=-1  S BP=B*48+D+160,E=0 Q:'$V(BP,-3,2)
   . I '$V(BP+40,-3,4) S E=1 Q
   . I '$V(BP+44,-3,2) S E=2 Q
   . ;I '$V(BP+46,-3,2) S E=3 Q
   . Q
 Q
BRKSET1 I $F(ENT,"+") S DSP=$P(ENT,"+",2),ENT=$P(ENT,"+",1) S:ENT="" DSP=DSP-1
 S BP=B*48+D+160
 S:$L(ENT)>8 ENT=$E(ENT,1,8) S:$L(ROUT)>8 ROUT=$E(ROUT,1,8) S:$L(A)>272 A=$E(A,1,272)
 I ROUT="" S ROUT=$V($V(D+16)+4),ROUT=$V(ROUT+12,-3,$V(ROUT+11,-3,1),1) I ROUT="" W !,"*** No active routine ***" V BP::0:2 Q
 V BP+16::DSP:2,BP+18::$L(ENT):1,BP+19::ENT::1 S:CMD CMD=CMD-1
 V BP+27::$L(ROUT):1,BP+28::ROUT::1,BP+36::CMD:2,BP+38::0:2
 I $L(A) V BP::3:2,D+752::A::9,D+42::$L(A):2,D+52::BP:4:8,D+3::3:1 ZM 3
 E  V BP::1:2 ;NO ACTION STRING
 Q
BRKDISPA F B=0:1:9 D BRKDISP
 ;F B=1:1:6 S BP=B-1*16+64+D D BRKMAIN
 I 'F W !,"*** No Break Points set ***"
 Q
BRKDISP S BP=B*48+D+160 Q:$V(BP,-3,2)=0  I 'F S F=1 W !,"BrkPt = Entry point         : Cmnd ;  Action"
 W !," B",B,"   = " S E=$V(BP+18,-3,1),DSP=$V(BP+16,-3,2),A=$V(BP+27,-3,1),CMD=$V(BP+36,-3,2)
 I E W $V(BP+19,-3,E,1) W:DSP "+",DSP
 E  W:DSP "+",DSP+1
 W "^",$V(BP+28,-3,A,1) I CMD W ?28,":  ",CMD+1
 S A=$V(BP+10,-3,2) I A S E=$V(BP+12,-3,4) W ?35,";  ",$V(E,-3,A,9)
 Q
BRKMAIN I $V(BP,-3,2) W $P("LS,CS,AR,ER,CT,BK",",",B),"="
 E  Q
 S A=$V(BP+10,-3,2) I A W ";",$V($V(BP+12,-3,4),-3,A)
 W ! Q
TOG I $V(D+21,-3,1) V D+21::0:1,D+4::$V(D+8,-3,2):2
 E  V D+21::1:1,D+8::$V(D+4,-3,2):2,D+4::$V(D+22,-3,2):2
 ;I $V(D+21,-3,1) V D+21::0:1,D+4::32767:2,D+8::32767:2
 ;E  V D+21::1:1,D+4::$V(D+22,-3,2):2,D+8::$V(D+22,-3,2):2
 W ! G ENVSTEP
LTR V D+64::1:2,D+80::0:2 Q
CTR V D+80::1:2,D+64::0:2 Q
HELP ;DISPLAY HELP INFORMATION
 S %HELP="HELP" W # D ^%DEBUGI2
 Q
RET V D+8::$V(D+4,-3,2):2,D+4::$V(D+22,-3,2)-1:2 ;,D+80::1:2,D+64::0:2
 K %DEBUG00 Q
ENVIRON ;
 N XL,FL,IO S XL=$V(D+16)
 W !,"SYSTEM VARIABLES: $TEST=",$V(D+20,-3,1)," $JOB=",$J," $PO=" S IO=$V(D+56,-3,2)
 W $S(IO:IO,1:$P)," $X=",$V(D+58,-3,1)," $Y=",$V(D+59,-3,1)
 W !?18,"$ZUCI(0)=",$ZUCI(0)," $ZSRROR=",$ZS
 W !?18,"$ZREFERENCE=",$R
 S IO=$V(D+645,-3,1) I IO W !?18,"Last GOTO from +",$V(D+654,-3,2),"^",$V(D+646,-3,IO,1)
 I $E($V(0,$J,2,3),11) W !?18,"Old Error Trapping Mode"
 ;I $V(D+64,-3,2) W !,"Line Step active"
 ;I $V(D+80,-3,2) W !,"Command Step active"
 W !,?18
ENVSTEP W "Step ",$S($V(D+21,-3,1):"Over",1:"Into")," mode"
 W ! Q
ZR S:$G(zr)["^" z=$O(@zr)
 Q
