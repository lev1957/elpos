%L4GCH ;MJ;GLOBAL CHARACTERISTICS--DRIVER [ 10/20/97  4:42 PM ]
 ;Copyright Micronetics Design Corp. @1990
 S $ZT="ZG "_$ZL_":ERROR^%L4GCH"
 O 63::0 I '$T W !!,"View Buffer busy.. Please retry later" G EXIT
 D GETVG^%VGUTIL S %MGR=($V(2,$J,2)=1)
 W !?10,$P($P($ZV,","),"-")," - Global Characteristics Utility"
%GLOBAL D SELECT^%GSEL($S(%MGR:"UN",1:"N"))
 G:'$D(^UTILITY($J)) EXIT
 K %COLLSEQ,%JOURNAL,%PROTECT
 I %GSEL=1 D  G %GLOBAL:%QF=1,EXIT:%QF D %OPT G EXIT:%QF=2,%GLOBAL
 .S (%GN,%GLB)=$O(^UTILITY($J,""))
 .U 63:(:::"P"),0
 .D FIND
 .U 63:(:::"C"),0
 ; Process multiple globals
 D %OPT G:%QF=2 EXIT
 I '$D(%COLLSEQ),'$D(%JOURNAL),'$D(%PROTECT),'$D(%DELPROT) G %GLOBAL ; nothing changed
 W !!,"Changing characteristics for ",%GSEL," globals."
 S (%COUNT,%GN)=""
LOOP S (%GN,%GLB)=$O(^UTILITY($J,%GN)) G:%GN="" EXIT
 S %W=0,%DD=$D(@("^"_%GN))
 I $D(%COLLSEQ),%DD>1 W !,*7,"Global ^",%GN," has subscripts.  Cannot change collating sequence."
 U 63:(:::"P"),0
 D FIND I %QF U 63:(:::"C"),0 G EXIT:%QF=2,LOOP
 I $D(%COLLSEQ),%DD<10 DO
 .S %X=$V(%OF-1,0,1)
 .I %X#2'=%COLLSEQ V %OF-1:0:$ZB(%X,1,6):1 S %W=1 ;toggle cs bit
 I $D(%JOURNAL) D %JRN1^%L4GCH1 S %W=1
 I $D(%PROTECT) V %OF:0:%PROTECT:1 S %W=1
 I $D(%DELPROT) DO
 .S %X=$V(%OF-1,0,1)
 .I $ZB(%X,#20,1)\32'=%DELPROT V %OF-1:0:$ZB(%X,#20,6):1 S %W=1
 I %W V -%GBN:"G"_VGI
 U 63:(:::"C"),0
 I $G(%TPTR),$ZMSM(5,%TPTR) ; invalidate top ptr blk in all nakeds
 S %COUNT=%COUNT+1
 ; print status line - allow for message from collseq subrtn
 I $X W !,$J(%COUNT,$L(%GSEL))," globals processed.",*13
 E  W $J(%COUNT,$L(%GSEL)),*13
 G LOOP
EXIT ;
 C 63
 K %ANS,%BLK,%DIV,%DN,%DR,%DT,%EF,%GBN,%GLB,%GN,%HLP,%I,%MF,%NB,%OPT,%PC,%PT,%QF,%QST,%QUE,%RSP,%RSPHLD,%T,%VGN,%X,BTMLEVEL,CLASS,FBLK,GN,PRO,KEY,%OF,%F,%MAX,%UI,CC,I,K,OF,UC,VGI,VGVOL
 K %ACCESS,%B,%COLLSEQ,%COUNT,%DB,%GNUM,%GSN,%JOURNAL,%MGR,%NAM,%PR,%PROT,%PROTECT,%UCI,%NEW,%GVN,VG,%GSEL,%W,%DD
 Q
ERROR ;
 I $F($ZS,"<INRPT>") U 63:(:::"C"),0 C 63 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
 ;
%OPT ; Select characteristic to be changed
 K %GDFLT ; dflt value only for jrnl menu
 S %QUE=1,%HLP=3 D %SEL Q:%QF
 ; All 4 of the following subroutines goto %OPT when done
 G ^%L4GCH1:%OPT=1,%GRO^%L4GCH1:%OPT=2,%PRO:%OPT=3,%JRN^%L4GCH1:%OPT=4,%DEL^%L4GCH1:%OPT=5
 ;
 Q
FIND ; Find directory block and patch offset for the global
 ; Returns with %GBN (gdir blk containing the global) in the VIEW buffer
 ;  %OF=offset of protection byte, %ACCESS=1 if user has access
 ;  %TPTR=top pointer block
 S %QF=0,%EF=0
 I %GLB["["!(%GLB["|") D  Q:%QF
 .S %UCI=$E(%GLB,3,5),%VGN=$E(%GLB,7,9),%GLB=$E(%GLB,12,$L(%GLB))
 .S %UI=+$ZU(%UCI,%VGN)
 .I '%UI W *7,!,"Global ",%GN," is not on a mounted volume group" S %QF=1
 E  S %UCI="",%VGN=$P($$^%L1ZU(0),",",2),%UI=+$ZU("")
 S VGI=VG(%VGN) D  Q:%QF
 .N (%QF,VGI,%GSEL,%GN) D VGINFO^%VGUTIL2(VGI)
 .I VGRVG S %QF=1 W:%GSEL=1 !  W !,"%L4GCH not allowed on Remote Volume Group" W:%GSEL>1 "  ^",%GN," skipped" Q
 D GETVOL^%VGUTIL
 S GN=%GLB,%GLB=%GLB_$C(0)
FIND1 ;
 S %GBN=$$GDIR^%VGUTIL2(VGI,%UI),%TPTR=0
FIND2 ;
 I '%GBN S %F=0 G FIND35
 V %GBN:"G"_VGI S OF=$V(1022,0,2),BTMLEVEL=$V(1021,0,1)\128
 S K="" K KEY
 S I=$S(BTMLEVEL&($V(0,0,4)=0):13,1:0) ; 1st btm gdir starts at 13
 F I=I:0:OF-1 S CC=$V(I,0,1),UC=$V(I+1,0,1),K=$E(K,1,CC)_$V(I+2,0,UC,1),KEY(I)=K,I=I+UC+2+$S(BTMLEVEL:11,1:3)
 S %F=0,%X=-1
FIND3 S %X=$N(KEY(%X)) I %X'<0 G:$S(BTMLEVEL:%GLB]KEY(%X),1:KEY(%X)]%GLB) FIND3  S:%GLB=KEY(%X) %F=1
 I 'BTMLEVEL,'%F S %GBN=$V(%X+2+$V(%X+1,0,1),0,3) G FIND2
 I BTMLEVEL,'%F S %GBN=$ZB($V(1012,0,4),#FFFFFF,1) G:%GBN>0 FIND2
FIND35 ;
 I '%F,%EF W *7,!!,"Global ",%GN," has been deleted...skipped." S %QF=1 Q
 I '%F W:%GSEL>1 !,"^",GN W "  does not exist.. ",*7
 I %F DO  Q
 .S %OF=%X+2+$V(%X+1,0,1)+4,%EF=1
 .S %ACCESS=(($V(%OF,0,1)#4)=3),%TPTR=$V(%OF-4,0,3)
 .Q:%MGR!%ACCESS  ; honor protection and always give MGR access
 .W !,*7,"Access denied to ^",GN W:%GSEL>1 "...skipped." S %QF=1
 .Q
 U 63:(:::"C"),0
FIND4 ; Global does not exist in gdir
 I $E(%GN)'="[",$E(%GN)'="|" D TRCHK^%L4GCH1 Q:%QF  ; check translation
 W !,"Do you want to create global ^",$S(%UCI="":"",1:"["""_%UCI_$S(%VGN="":"",1:""","""_%VGN)_"""]"),GN," <Y>: " R %RSP
 S:%RSP="" %RSP="Y" S %RSP=$TR(%RSP,"yesnq","YESNQ")
 I %RSP["?" S %HLP=2 D ^%L4GCH2 G FIND4
 S:%RSP["^Q" %QF=2 S:(%RSP["^")!($E(%RSP,1)="N") %QF=1 Q:%QF
 I $E(%RSP,1,$L(%RSP))'=$E("YES",1,$L(%RSP)) W " ?? ",*7 G FIND4
 S @("^"_$S(%UCI="":"",1:"["""_%UCI_$S(%VGN="":"",1:""","""_%VGN)_"""]")_GN_"(1)")=1 K ^(1) ZF
 S %EF=1 W !,"Global created"
 U 63:(:::"P"),0
 G FIND1
 ;
%PRO ; Modify protection byte
 ; If >1 globals selected, pass back new protection byte in %PROTECT
 I %GSEL>1 DO  ; For multiple globals, begin with svector default
 .I $D(%PROTECT) S %PROT=%PROTECT Q
 .S %X=$O(^UTILITY($J,"")) ; get first global selected
 .S %X=($E(%X)'="%") ; Is it a non-% global?
 .S %PROT=$V(122+%X,-4,1) ; %X=0 is for % globals
 I %GSEL=1 S (%PROT,%PROTECT)=$V(%OF,0,1)
 W !!,$S('$D(%PROTECT):"Default",1:"Current")," Status -->" D %LST
 S %QUE=2,%HLP=4 D %SEL G EXIT:%QF>1,%OPT:%QF
 S PRO=$S(%OPT=1:0,%OPT=2:1,%OPT=3:2,%OPT=4:3,1:4)
 ;
%CLASS S %QUE=3,%HLP=5 D %SEL G EXIT:%QF>1,%PRO:%QF
 ;
%CLASS1 F %I=1:1 S %X=$P(%OPT,",",%I) Q:%X=""  S %PT(%X)=PRO
 S %PROT=0,%DIV=256
 F %X=1:1:4 S %DIV=%DIV\4,%PROT=%PROT+(2*%DIV*(%PT(%X)\2)+(%DIV*(%PT(%X)#2)))
 I %GSEL=1 DO  G:%QF %OPT
 .U 63:(:::"P"),0
 .D FIND1 I %QF U 63:(:::"C"),0 Q
 .V %OF:0:%PROT:1 V -%GBN:"G"_VGI
 .U 63:(:::"C"),0
 .I $G(%TPTR),$ZMSM(5,%TPTR) ; invalidate top ptr blk in all nakeds
 E  S %PROTECT=%PROT ; return new value to main procedure
 W !!,"    New Status --> " D %LST
 G %OPT
%LST S %DIV=256 F %X=1:1:4 S %DIV=%DIV\4,%PC=%PROT\%DIV#4,%PT(%X)=%PC W ?(%X-1*15+20),$P("System,World,Group,User",",",%X)," = ",$P("NONE,R,RW,RWD",",",%PC+1)
 Q
%SEL ;OPTION DRIVER
 S %MF=0
 U 0 W !!,"Select ",$P($T(@("MENU"_%QUE)),";",2,99)
 W !! F %I=1:1 S %T=$T(@("MENU"_%QUE)+%I) Q:$P(%T,";",2)="*"  W !,?5,%I,?10,$P(%T,";",2)
 W !!,$P($T(@("MENU"_%QUE)+%I+1),";",2)
%SEL1 I %GSEL=1 W " for ^",$S(%UCI="":"",1:"["""_%UCI_$S(%VGN="":"",1:""","""_%VGN)_"""]"),GN
 I $D(%GDFLT) W " <",%GDFLT,">"
 R ": ",%RSP
 I %RSP="",$D(%GDFLT) S %QF=0,%OPT=%GDFLT Q
 S %QF=$S("^Q"=%RSP:2,"^"[%RSP:1,1:0) Q:%QF
 I %RSP?1"?".E D ^%L4GCH2 G %SEL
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
MENU1 ;OPTION
 ;Collating Sequence
 ;Global Growth
 ;Protection
 ;Journaling
 ;Allow/Prevent KILL
 ;*
 ;Enter option
MENU2 ;PROTECTION STATUS
 ;N   - None
 ;R   - Read
 ;RW  - Read/Write
 ;RWD - Read/Write/Delete
 ;*
 ;Enter protection
MENU3 ;CLASS
 ;System
 ;World
 ;Group
 ;User
 ;*
 ;Enter class
MENU4 ;Journaling Option
 ;Always journal
 ;Journal only when UCI is journaled
 ;Never journal
 ;*
 ;Select Option
