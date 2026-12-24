%L1GCH ;MJ;GLOBAL CHARACTERISTICS %STAT -> %GLB [ 05/23/99  4:42 PM ] [ 10/20/97  4:50 PM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP @1990
  ; INPUT %GLB - GLOBALS NAME, %STAT - LIST OF STATUS ; SHEER
  ; EXAMPLE :
  ;        %STAT="1,2,3,4" --- NONE - System, R - World, RW - Group, RWD - User
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%GLB,%STAT,%L1GCHER)
 I $ZV[" 4." Q
 S $ZT="ZG "_$ZL_":ERROR^%L1GCH" S %L1GCHER=0
 O 63::0 I '$T W !!,"View Buffer busy.. Please retry later" G EXIT
 D GETVG^%VGUTIL S:'$D(%MGR) %MGR=($ZU($P($$^%L1ZU(0),","),$P($$^%L1ZU(0),",",2))="1,0")
 ;W !?10,$P($P($ZV,","),"-")," - Global Characteristics Utility"
%GLOBAL S %UCI="",%VGN=$P($$^%L1ZU(0),",",2)
 ; W !!,"Enter Global Name > " R %GLB G:%GLB=""!(%GLB="^")!(%GLB="^Q") EXIT S %QF=0,%EF=0
 S %QF=0,%EF=0
 ; I %GLB["?" S %HLP=1 D ^%GCH2 G %GLOBAL
 ; I %GLB["^D" D INT^%GD G %GLOBAL
 S:%GLB?1"^".E %GLB=$E(%GLB,2,99)
 I %GLB["[" S %UCI=$P(%GLB,"]"),%GLB=$P(%GLB,"]",2)
%CHECK I %UCI["""" F %I=1:1:$L(%UCI) I $E(%UCI,%I)="""" S $E(%UCI,%I)="",%I=%I-1
 I %UCI'="",%UCI'?1"["3U1","3U,%UCI'?1"["3U W *7,"   Invalid cross UCI notation " S %L1GCHER=1 G EXIT
 I %UCI'="" S:$L(%UCI)<5 %UCI=%UCI_","_%VGN ;S %GLB="["""_$P(%UCI,"[",2)_"""]"_$P(%GLB,"]",2)
 I %UCI'="" S %VGN=$P(%UCI,",",2) S %UCI=$E(%UCI,2,4) S %UI=$ZU(%UCI,%VGN) I %UI<1  W *7," Nonexistent UCI name" S %L1GCHER=1 G EXIT
 ;I (%UCI'="")&('%MGR) W !,*7,"Cross UCI is notation not available from non manager UCI" G %GLOBAL
 S %UI=$S(%UCI'="":+%UI,1:$V(2,$J,2)#32),(%VGI,VGI)=VG(%VGN),%VGSLOT="G"_%VGI D GETVOL^%VGUTIL
 I '(%GLB?1"%".AN!(%GLB?1A.AN)) W " Invalid global name  ",*7 S %L1GCHER=1 G EXIT
 I $L(%GLB)>8 W " Global name must be 8 characters or less ",*7 S %L1GCHER=1 G EXIT
 S %PTRS=$V($V(44)+8,-3,2),%USZ=$V($V(44)+14,-3,2),%VGPTR=$V(40+%PTRS+$V(44)),%VGPTR1=$V(%VGI*4+%VGPTR),%UT=%UI-1*32+$V(%VGPTR1+20)
UCINUM ;
 S %GBN=$V(%UT+4,-3,4),GN=%GLB,%GLB=%GLB_$C(0)
%GDBLK V %GBN:%VGSLOT S OF=$V(1022,0),TYP=1,TFL=$E($V(1021,0,1,3))
 S K="" K KEY S I=$S(TYP=1&TFL&($V(0,0,4)=0):13,1:0)
 F I=I:0:OF-1 S CC=$V(I,0,1),UC=$V(I+1,0,1),K=$E(K,1,CC)_$V(I+2,0,UC,1),KEY(I)=K,I=I+UC+2+$S(TYP=8:$V(I,0,1)+1,TYP=1&TFL:11,1:3)
 S %F=0,%X=-1
%GDENT S %X=$N(KEY(%X)) I %X'<0 G:$S(TFL:%GLB]KEY(%X),1:KEY(%X)]%GLB) %GDENT  S:%GLB=KEY(%X) %F=1
 I 'TFL,'%F S %GBN=$V(%X+2+$V(%X+1,0,1),0,3) G %GDBLK
 I TFL,'%F S %GBN=$ZB($V(1012,0,4),#FFFFFF,1) G:%GBN>0 %GDBLK
 I '%F&%EF W !!,"GLOBAL NOT FOUND IN DIRECTORY!!,  CALL SYSTEM MANAGER" G EXIT
 I '%F W "  does not exist.. ",*7
%GDENT1 S %HLP=2
 I '%F S %RSP="Y" ; W !,"Do you want to create global ^",$S(%UCI="":"",1:"["""_%UCI_$S(%VGN="":"",1:""","""_%VGN)_"""]"),GN," <Y> " R %RSP I (%RSP'="Y")&(%RSP'="N")&(%RSP'="")&(%RSP'="^")&(%RSP'="^Q")&(%RSP'="?") W " ?? ",*7 G %GDENT1
 I '%F S:%RSP="" %RSP="Y" D ^%GCH2:%RSP["?" G %GDENT1:%RSP["?",EXIT:%RSP["^Q"!(%RSP["^")!($E(%RSP,1)="N")
 I '%F S:%UCI="" %UCI=$P($$^%L1ZU(0),",") J %L1GCH1(%UCI,%VGN,GN)[%UCI] S %EF=1 W !,"Global created" S %GLB=GN G UCINUM
 S %OF=%X+2+$V(%X+1,0,1)+4
 S %USTS=(($V(%OF,0,1)#4)=3)
 G %OPT
ERROR ;
 I $F($ZS,"<INRPT>") U 0 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
EXIT ;
 I %L1GCHER=0 U 0 W "  ------ DONE",!
 I $D(^ZZZZZZZZ)!($D(^UTILITY)) ; FLUSHES LOCAL COPY OF CHANGED GLOBAL
 C 63
 K %,%ANS,%BLK,%DIV,%DN,%DR,%DT,%EF,%GBN,%GLB,%HLP,%I,%MF,%NB,%OPT,%PC,%PT,%QF,%QST,%QUE,%RSP,%RSPHLD,%T,%X,CLASS,GN,PRO,PROTECT,KEY,%OF,XEM,%F,%MAX,%UI,%USZ,%UT,CC,I,K,OF,TFL,TYP,UC,XE
 K %B,%DB,%GNUM,%GSN,%MGR,%NAM,%PR,%ST,%UCI,%USTS,COL,NEW,SEQ,%GVN,VG
 Q
%OPT ; --- S %QUE=1,%HLP=3 D %SEL G EXIT:%QF=2,%GLOBAL:%QF
 ; --- G ^%GCH1:%OPT=1,%GRO^%GCH1:%OPT=2,%PRO:%OPT=3,%JRN^%GCH1:%OPT=4
 S %NUM=1
%PRO ; I ('%MGR)&('%USTS) W !,*7,"Protection access denied to ^",GN G %OPT
 ;W !!,"Current Status -->"
 D %LST S PROTECT=$V(%OF,0,1)
 ; S %QUE=2,%HLP=4 D %SEL G EXIT:%QF>1,%OPT:%QF
 S %OPT=+$P(%STAT,",",%NUM)
 S PRO=$S(%OPT=1:0,%OPT=2:1,%OPT=3:2,%OPT=4:3,1:4)
 ;
%CLASS S %QUE=3,%HLP=5 S %OPT=%NUM ; D %CLASS1 D %SEL G EXIT:%QF>1,%PRO:%QF
 ;
%CLASS1 F %I=1:1 S XE=$P(%OPT,",",%I) Q:XE=""  S %PT(XE)=PRO
%UPDT S PROTECT=0,%DIV=256
 F %X=1:1:4 S %DIV=%DIV\4,PROTECT=PROTECT+(2*%DIV*(%PT(%X)\2)+(%DIV*(%PT(%X)#2)))
 V %OF:0:PROTECT:1
 ;W !!,"    New Status --> " D %LST
 D %LST V -%GBN:%VGSLOT
 B
%AGAIN G:%NUM=4 EXIT S %NUM=%NUM+1 G %PRO
%LST S %DIV=256 F %X=1:1:4 S %DIV=%DIV\4,%PC=$V(%OF,0,1)\%DIV#4,%PT(%X)=%PC ;W ?(%X-1*15+20),$P("System,World,Group,User",",",%X)," = ",$P("NONE,R,RW,RWD",",",%PC+1)
 Q
%SEL ;OPTION DRIVER
 S %OPT=3 Q  ; ---
 S %MF=0
 W !!,"Select ",$P($T(@("MENU"_%QUE)),";",2,99)
 W !! F %I=1:1 S %T=$T(@("MENU"_%QUE)+%I) Q:$P(%T,";",2)="*"  W !,?5,%I,?10,$P(%T,";",2)
 W !!,$P($T(@("MENU"_%QUE)+%I+1),";",2)
%SEL1 W " ^",$S(%UCI="":"",1:"["""_%UCI_$S(%VGN="":"",1:""","""_%VGN)_"""]"),GN," > " R %RSP S %QF=$S("^Q"=%RSP:2,"^"[%RSP:1,""=%RSP:1,1:0) Q:%QF
 I %RSP?1"?".E D ^%GCH2 G %SEL
 I %RSP["," D %SEL4
 I %RSP'["," D %SEL2
 G %SEL1:%QF>1,%SEL:'%QF S %QF=0 Q
%SEL2 I %RSP?1N.N G %SEL3
 ;SELECTION BY LEADING CHARACTER
 S %QF=0 F %I=1:1 S %T=$P($T(@("MENU"_%QUE)+%I),";",2) Q:%T="*"  I %RSP=$E(%T,1,$L(%RSP)) S %QF=%QF+1,%OPT=%I Q:%QUE=2
 I %QF=0 G %SEL5
 I (%QF=1)&(%MF=1) W $E($P($T(@("MENU"_%QUE)+%OPT),";",2),1,255) Q
 E  W $E($P($T(@("MENU"_%QUE)+%OPT),";",2),$L(%RSP)+1,255) Q
 W !!,*7,"Please be more specific ",!
 F %I=1:1 S %T=$P($T(@("MENU"_%QUE)+%I),";",2,99) Q:%T="*"  I %RSP=$E(%T,1,$L(%RSP)) W !,?5,%I,?10,%T
 W !!,$P($T(@("MENU"_%QUE)+%I+1),";",2)," " Q
%SEL3 I (%RSP<%I&%RSP>0) W "  ",$P($T(@("MENU"_%QUE)+%RSP),";",2,99) S %QF=1,%OPT=%RSP Q
 E  S %QF=0 G %SEL5
%SEL4 I %QUE'=3 W !!,*7,"Enter one choice only ",! S %QF=0 Q
 S %RSPHLD=%RSP,%MF=1
 W "  "
 F %X=1:1 S %RSP=$P(%RSPHLD,",",%X) Q:%RSP=""  D %SEL2 Q:%QF'=1  S $P(%RSPHLD,",",%X)=%OPT W:$L(%RSPHLD,",")'=%X ","
 S %MF=0,%RSP=%RSPHLD
 Q:%QF'=1
 S %OPT=%RSPHLD
 Q
%SEL5 W !!,*7,"Invalid option selection, enter '?' for more help" Q
%L1GCH1(%UCI,%VGN,GN) ;
 S @("^["""_%UCI_$S(%VGN="":"",1:""","""_%VGN_"""]")_GN_"(1)")=1 K ^(1) ZF
 Q
MENU1 ;OPTION
 ;Collating Sequence
 ;Global Growth
 ;Protection
 ;Journaling
 ;*
 ;Enter option for
MENU2 ;PROTECTION STATUS
 ;N   - None
 ;R   - Read
 ;RW  - Read/Write
 ;RWD - Read/Write/Delete
 ;*
 ;Enter protection for
MENU3 ;CLASS
 ;System
 ;World
 ;Group
 ;User
 ;*
 ;Enter class for
