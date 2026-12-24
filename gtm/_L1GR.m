%L1GR ;CDS;GLOBAL RESTORE [ 08/08/94 11:33 PM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP @1982
 S $ZT="ZG "_$ZL_":ERR^%L1GR",NAME=" GLOBAL" W %ENG K ^L1ADR($J),PRIZ
 W !?10,$P($P($ZV,","),"-")," - Global Restore Utility"
SDEV D IN^%SDEV G:$D(QUIT) EXIT
 S %TAP=%DEV>46&(%DEV<51) D:%TAP %SET^%MTCHK
 ;I %TAP U %DEV I @(%MTON_"=0") U 0 W !,"Tape is not ready" C %DEV G SDEV
 U %DEV R %TIME,%CMT I %TIME="" G BADSAVE
 U 0 S %S=0,%SEQ=1,%LG="",%POS=0
 W !!,"Global(s) saved at ",%TIME,".",!,"Header comment is : ",%CMT,!
L1 R !,"Selective restore (allows rename) <N>: ",%SEL I %SEL="" W "NO" S %SEL=0,%ANS="Y" G START
  I $E("YES",1,$L(%SEL))=%SEL W $E("YES",$L(%SEL)+1,3)
  I $E("NO",1,$L(%SEL))=%SEL W $E("NO",$L(%SEL)+1,2) S %SEL=0,%ANS="Y" G START
  I $E("yes",1,$L(%SEL))=%SEL W $E("yes",$L(%SEL)+1,3)
  I $E("no",1,$L(%SEL))=%SEL W $E("no",$L(%SEL)+1,2) S %SEL=0,%ANS="Y" G START
  G:%SEL="^"!(%SEL="^Q") EXIT
  I %SEL="?" G HELP
  I "Yy?"'[$E(%SEL) W *7,"  ??" G L1
  S %FNN=$P(%FN,".")_"."_$E($P(%FN,".",2),1,2)_"#" U %DEV D:$$^%L1ZOS(10,%FNN)'>0 DIR^%L1RGR1 G:$$^%L1ZOS(10,%FNN)>0 ZAP
  U 0
 I $E("YES",1,$L(%SEL))=%SEL S %SEL=1 G START
 I $E("yes",1,$L(%SEL))=%SEL S %SEL=1 G START
HELP ;
 W !,?5,"If you chose selective restore (reply YES), you will be prompted"
 W !,?5,"for each global. You must then respond to each prompt to restore"
 W !,?5,"the global, possibly with a different name."
 W !,?5,"Enter NO to restore all globals that were saved."
 W !,?5,"Enter ^  to exit without restoring any globals."
 G L1
START U 0 W !!,"Restoring..."
NXTGBL K %GSEL S %POS=1
NG1 U %DEV R %GN,%GV
  I %GN="*E" D NEXTFILE G NG1:'QUIT,DONE2
 G DONE:$E(%GN,1,2)="**",BADSAVE:%GN="",NXTGBL:%GN="*"
 I $E(%GN)="*" S %GSEL=$E(%GN,2,999) G NG1
 ; --- 07.03.94 S %GNN=%GN,%GNL=$L(%GNN)+1 S:'$D(%GSEL) %GSEL=%GNN S %NAM=$G(%NAM) I %GN'="*",%GN'[%NAM S %GSEL=%NAM
                S %GNN=$P(%GN,"("),%GNL=$L(%GNN)+1 S:'$D(%GSEL) %GSEL=%GNN S %NAM=$G(%NAM) I %GN'="*",%GN'[%NAM S %GSEL=%NAM
 S %POS=2
ASK ; U 0 W !,"Global: ",%GSEL W:$X>17 "  " W ?18 I %GN'="*",%GN'[%NAM U 0 W *7," ERROR ",*7 H 1 W *7 Q
    ; U 0 W !,"Global: ",%GN W:$X>17 "  " W ?18 I %GN'="*",%GN'[%NAM U 0 W *7," ERROR ",*7 H 1 W *7 Q
  U 0 W !,"Global: ",%GSEL W:$L(%GSEL)'=$L(%GN) ?18,"first index : ",%GN W:$X>17 "  " W ?18 I %GN'="*",%GN'[%NAM U 0 W *7," ERROR ",*7 H 1 W *7 Q
 G:'%SEL SET
 I %S G:%RC]%GNN SET S %S=0
 R "Restore (Y/N/R/S/C/K) <N>? ",*%ANS S:%ANS>96&(%ANS<123) %ANS=%ANS-32 I %ANS=13 S %ANS=78 W "N"
 S %ANS=$C(%ANS)
 G SET:%ANS="Y",READ:%ANS="N",REN:%ANS="R",EXIT:%ANS="^",SKP:%ANS="S",CNT:%ANS="C"
 I %ANS="K",%GN[%NAM K @%GN S %ANS="Y" G SET
 I %ANS'="?" W *7,"  ??" G ASK
 W !,"Enter 'Y' to restore the global using the same name."
 W !,"Enter 'N' to bypass restoring this global."
 W !,"Enter 'R' to restore the global and rename it."
 W !,"Enter 'S' to skip without restoring up to a specified global."
 W !,"Enter 'C' to continue restoring without prompts up to a specified global."
 W !,"Enter '^' to end the entire restore process.",!
 G ASK
READ U %DEV R %GN,%GV G:%GN="" BADSAVE I %GN="*E" D NEXTFILE G READ:'QUIT,DONE2
 I %GN="*" U 0 W:%SEL&(%ANS="N") " ... Not Restored" W:'(%SEL&(%ANS="N")) " ... Restored" Q:$G(PRIZ)  G NXTGBL
SET S %LG=%GN G READ:%ANS="N",NXTGBL:%GN="*",DONE:$E(%GN,1,2)="**"
 S @(%GNN_$E(%GN,%GNL,255))=%GV G READ
REN0 W !,?43,"R"
REN R "ename to: ",%I
 I %I="?" W !,"Enter the new name for the global,",!,"or '^' to return to the previous question." G REN0
 I %I="^" S %ANS="N" G ASK
 S:$E(%I,1)'="^" %I="^"_%I
 I $L(%I)<10,$L(%I)>1,%I?1"^"1A.AN!(%I?1"^%".AN) S %GNN=%I G SET
 W *7,"  Invalid" G REN0
SKP0 W !,?43,"S"
SKP R "kip until: ",%RC
 I %RC="?" W !,"Enter the global name where skipping should stop,",!,"or '^' to return to the previous question." G SKP0
 I %RC="^" G ASK
 S %RC="^"_%RC I $L(%RC)<10,%RC?1"^"1A.AN!(%RC?1"^%".AN) S %S=1,%ANS="N" G ASK
 W *7,"  Invalid" G SKP0
CNT0 W !,?43,"C"
CNT R "ontinue until: ",%RC
 I %RC="?" W !,"Enter the global name where restoring should stop,",!,"or '^' to return to the previous question." G CNT0
 I %RC="^" G ASK
 S %RC="^"_%RC I $L(%RC)<10,%RC?1"^"1A.AN!(%RC?1"^%".AN) S %S=1,%ANS="Y" G ASK
 W *7,"  Invalid" G CNT0
DONE I %TAP U %DEV I @(%MTTMK_"=0") W *12
DONE2 U 0 W !,"Restore Complete"
EXIT U 0
 I $D(%TAP) D:%TAP %KILL^%MTCHK
  C:$D(%DEV) %DEV K %GN,%GNL,%GNN,%GV,%SBP,%TIME,%CMT,%GSEL,%I,%SEQ,%SIZE,%X,%ZA,QUIT,%TAP,%POS,%LG
 ; --- C:$D(%DEV) %DEV K %GN,%GNL,%GNN,%GV,%DEV,%SBP,%SEL,%ANS,%TIME,%CMT,%GSEL,%RC,%S,%I,%FN,%SEQ,%SIZE,%X,%ZA,QUIT,%TAP,%POS,%LG
 Q
BADSAVE U 0 W !,*7,"Invalid backup format...unable to restore." G EXIT
ERR ;
 I $F($ZS,"<MTERR>") U 0 G ERRTAP
 I $F($ZS,"<INRPT>") U 0 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
ERRTAP U %DEV ; I @%MTON,@%MTEOT G NEXTTAPE
 I @%MTTMK G NEXTTAPE ; U 0 W !,"Unexpected tape mark encountered. Last node processed was ",$G(%LG),! G EXIT
 U 0 W !,$ZS,!,"Tape status:" U %DEV D %ERR^%MTCHK Q
NEXTTAPE ;
 S $ZT="ZG "_$ZL_":ERR^%L1GR" U 0
 W !,"End of tape sequence number ",%SEQ," has been reached.",!,"Last node processed is ",%LG,"."
 W !,"After this tape rewinds, mount the next tape.",!
 S %SEQ=%SEQ+1
NT0 U %DEV W *16 U 0
NT1 W !,"Enter 'GO' when tape sequence number ",%SEQ R " is ready: ",%X
 I %X="?" W !,"Mount the next tape (sequence number ",%SEQ,") and enter 'GO' when it is ready.",!,"Or enter '^' to abort the restore.",! G NT1
 I %X["^" G EXIT
 I %X'="GO",%X'="go" W *7,"  ??" G NT1
 U %DEV W *10 I @(%MTON_"=0") U 0 W *7,!,"Tape is not ready" G NT1
 R %GN,%GV
 S %X=$P(%GN,%TIME_"  (sequence ",2) I %X'?1.N1")" U 0 W !,"This is not a correct tape:",!,%GN,!,%GV,! G NT0
 I +%X=%SEQ G NT3
 U 0 W !,"This is sequence number ",+%X,", not number ",%SEQ
NT2 W !,"Do you want to proceed with number ",+%X R "? <N> ",%GN S:%GN="" %GN="N"
 I %GN="?" W !,"Enter 'YES' to continue restoring with tape number ",+%X," instead of number ",%SEQ,!,"Enter 'NO' if you want to mount the correct tape number ",%SEQ,!,"Enter '^' to end the restore." G NT2
 G:%GN["^" EXIT
 S %GN=$ZB(%GN,"_",1) I %GN=$E("NO",1,$L(%GN)) G NT0
 I %GN'=$E("YES",1,$L(%GN)) W "  ??" G NT2
 S %SEQ=+%X
NT3 I %POS=2 U 0 W !,"Restoring ",%GSEL,"  "
 G NG1:%POS=1,READ:%POS=2 S $ZS="<Unknown tape error>" G ERR
NEXTFILE ;
 U 0 W !,"Sequence #",%SEQ," restored",!
 U %DEV R %X U 0 I $E(%X,1,2)="**" S QUIT=1 Q
 W !,"Please put sequence #",%SEQ+1," into the drive and"
 S %SEQ=%SEQ+1
NEXTFIL1 R !,"Press <RETURN> when ready",%X
 I %X?1"?".E W !!,"Press <RETURN> to continue restoring from sequence #",%SEQ,!,"or abort the restore by entering 'control C'" G NEXTFIL1
 C %DEV O %DEV:%FN U %DEV I '$ZA R %X I '$ZC
 U 0 E  W !!,"Cannot access ",%FN,", please correct" G NEXTFIL1
 I %X?2NP1":"2N1" ".E S %X=1
 I %X'=%SEQ W !!,"Out of sequence, this file is #",%X,", please correct" G NEXTFIL1
 S QUIT=0 Q
ZAP ;
  O %DEV:(%FNN:"R") U %DEV F  R STR Q:STR=""  S ^L1ADR($J,$P(STR,"|",2))=$P(STR,"|")
  C %DEV U 0 S %SEL=1,PRIZ=1,NAME=" GLOBAL"
  ; W !?5,"Routine : " R %ROU Q:%ROU=""  I '$D(^L1ADR($J,%ROU)) W "   No Routine...",*7 G Z
  ; --- O %DEV:(%FN:"R":^L1ADR($J,%ROU)) S %GN=%ROU U %DEV R R D START G Z
  D ^%L1RGR1 Q:%NAM=""
Z O %DEV:(%FN:"R":^L1ADR($J,%NAM)) U 0 D NXTGBL C %DEV U 0
  I $G(%ANS)'="^" S %NAM=$O(^L1ADR($J,%NAM)) Q:%NAM=""  G Z
  ; I $G(%ANS)'="^" S %NAM=$O(^L1ADR($J,%NAM)) S:%NAM="" %NAM=$O(^L1ADR($J,"")) G Z
  S GLO=%NAM D PROG^%L1RGR1 Q:%NAM=""  G Z
  Q
Z ; --- O %DEV:(%FN:"R":^L1ADR($J,%NAM)) U 0 D NXTGBL C %DEV U 0
  W *27,"["_(LIN+2)_";"_(COL-1*10+1)_"H" D WRIN^%L1RGR1,MAIN^%L1RGR1 Q:%NAM=""  G Z
  Q
