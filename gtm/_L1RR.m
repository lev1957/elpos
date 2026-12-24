%L1RR ;DJM;MSM: ROUTINE RESTORE; [ 11/01/93  1:23 PM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP. (c) 1985
 S $ZT="S zr=$R "_^ZT_"ZG "_$ZL_":ERR^%L1RR",NAME=" ROUTINE ",ZAP=0 W %ENG ; ---
 W !?10,$C(27,91,55,109)," ",$$^%L1ZU(0)," ",$C(27,91,48,109),"   ",$P($P($ZV,","),"-")," - Routine Restore Utility "
 D IN^%SDEV Q:$D(QUIT)
INT ; Bypass device selection, %DEV=input dev, must be already open
 S %TAP=%DEV>46&(%DEV<51)
 S (%RNUM,%C,%S,QUIT)=0,%SEQ=1 D:%TAP %SET^%MTCHK
 U %DEV R %TIME,%CMT G:%TIME="" L4 I %TIME?1"DISK#"1N.N S %TIME=%CMT R %CMT
 U 0 W !,"Routine(s) saved at ",%TIME,!,"Header comment is: ",%CMT
L1 U 0 R !,"Selective restore? (allows rename) <N>: ",%RT I %RT="" W "NO" S %RT=1 G L2
  ; ---
  S %FNN=$P(%FN,".")_"."_$E($P(%FN,".",2),1,2)_"#" U %DEV D:$$^%L1ZOS(10,%FNN)'>0 DIR^%L1RGR1 G:$$^%L1ZOS(10,%FNN)>0 ZAP
  U 0
  ; ---
 I $E("YES",1,$L(%RT))=%RT W $E("YES",$L(%RT)+1,3) S %RT=0 G L2
 I $E("NO",1,$L(%RT))=%RT W $E("NO",$L(%RT)+1,2) S %RT=1 G L2
 I $E("yes",1,$L(%RT))=%RT W $E("yes",$L(%RT)+1,3) S %RT=0 G L2
 I $E("no",1,$L(%RT))=%RT W $E("no",$L(%RT)+1,2) S %RT=1 G L2
 G:%RT="^"!(%RT="^Q") EXIT
 I %RT'="?" W *7,"  ??" G L1
 W !,?5,"If you chose selective restore (reply YES), you will be prompted"
 W !,?5,"for each routine. You must then respond to each prompt to restore"
 W !,?5,"the routine, possibly with a different name."
 W !,?5,"Enter NO to restore all routines that were saved."
 W !,?5,"Enter ^  to exit without restoring any routines.",!
 G L1
L2 I %RT U 0 W !,"Restoring...",!
 S $ZT="S zr=$R "_^ZT_"ZG "_$ZL_":ERR1^%L1RR"
 F %I=1:1 U %DEV R %RN Q:%RN=""  D:%RN="*EOF*" NEXTFILE Q:QUIT  D RESTORE Q:QUIT
 I 'QUIT,%TAP U %DEV I @(%MTTMK_"=0") W *12
L4 U 0 W !!,%RNUM," Routine",$S(%RNUM=1:"",1:"s")," restored."
 I $D(%DEV),%DEV>58,%DEV<63 U %DEV S %RN=$ZA U 0 W !,"Last block read in: ",%RN
EXIT ;
 I $D(%DEV) I %DEV'=$P C %DEV
 C 63 I $D(%TAP) D:%TAP %KILL^%MTCHK
 K %DEV,%I,%RN,%RNN,%RR,%RNUM,%RT,%PCODE,%SBP,%S,%C,%RC,%FN,%SEQ,%SIZE,%X,%ZA,QUIT,%TAP,%TIME,%CMT Q
RESTORE ;
 I %RT S %RNN=%RN G R1
 U 0 W !,"Routine: ",$P(%RN,":"),?19 S %RNN=%RN I ZAP,R'[%RN U 0 W *7," ERROR !!! ",*7 H 1 W *7 Q  ; ---
 I %S G:%RC]%RN R0 S %S=0
 I %C G:%RC]%RN R1 S %C=0
 R "Restore (Y/N/R/S/C) <N>? ",*%RR S:%RR>96&(%RR<123) %RR=%RR-32 I %RR=13 S %RR=78 W "N"
 G R1:%RR=89,R0:%RR=78,R3:%RR=82,R5:%RR=83,R7:%RR=67
 I %RR=94 S QUIT=1 Q
 I %RR'=63 W *7,"  ??" G RESTORE
 W !!,"Enter 'Y' to restore the routine using the same name."
 W !,"Enter 'N' to bypass restoring this routine."
 W !,"Enter 'R' to restore the routine and rename it."
 W !,"Enter 'S' to skip without restoring up to a specified routine."
 W !,"Enter 'C' to continue restoring without prompts up to a specified routine."
 W !,"Enter '^' to end the entire restore process.",!
 G RESTORE
R0 D PCSKIP I %PCODE U %DEV F  R %I Q:%I=""!$ZC
 U 0 W " --Not restored" W:%RT ! Q
R1 ;
 I $ZN=$P(%RNN,":") U 0 W !,"  ***  ",$ZN," cannot restore over itself" G R0
 D PCZLOAD I %PCODE U %DEV X "ZL  ZS @%RNN"
 S %RNUM=%RNUM+1
 U 0 I %RT W:'(%RNUM-1#8) ! W ?%RNUM-1#8*10,%RNN Q
 W " --Restored" Q
PCZLOAD I $P(%RN,":",2)="" S %PCODE=1 Q
 D ZLOAD Q
R2 W !,?44,"R"
R3 R "ename to: ",%RNN I %RNN=$ZN W !,"  *** Cannot restore ",$ZN," over itself",*7 G R2
 I %RNN="?" W !,"Enter the new name under which to restore the routine,",!,"or '^' to return to the previous question." G R2
 I $L(%RNN)<9,%RNN?1A.AN!(%RNN?1"%".AN) G R1
 I %RNN="^" G RESTORE
 W *7,"  Invalid" G R2
R4 W !,?44,"S"
R5 R "kip until: ",%RC
 I %RC="?" W !,"Enter the routine name where the skipping should stop,",!,"or '^' to return to the previous question" G R4
 I $L(%RC)<9,%RC?1A.AN!(%RC?1"%".AN) S %S=1 G RESTORE
 I %RC="^" G RESTORE
 W *7,"  Invalid" G R4
R6 W !,?44,"C"
R7 R "ontinue until: ",%RC
 I %RC="?" W !,"Enter the routine name where restoring should stop,",!,"or '*' to restore all remaining routines,",!,"or '^' to return to the previous question" G R6
 I $L(%RC)<9,%RC?1A.AN!(%RC?1"%".AN) S %C=1 G RESTORE
 I %RC="^" G RESTORE
 I %RC="*" S %RT=1 W !,"Restoring...",! G RESTORE
 W *7,"  Invalid" G R6
ERR ;
 I $F($ZS,"<INRPT>") U 0 W !!,"...Aborted." G L4
 Q
ERR1 ;
 I $F($ZS,"<MTERR>") G ERRTAP
 I $F($ZS,"<INRPT>") U 0 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
PCSKIP ;
 I $P(%RN,":",2)="" S %PCODE=1 Q
 N (%DEV,%RNN,%PCODE) S %ZERO=$C(0,0,0,0)
 I %DEV>50,%DEV<55 D SKIPHFS S %PCODE=0 Q
 I %DEV>58,%DEV<64 D SKIPSBP S %PCODE=0 Q
 I %DEV>46,%DEV<51 D SKIPTAP S %PCODE=0 Q
 U 0 W !!,"*** Cannot restore compiled routines through device #",%DEV,!,*7
 W 1/0 Q
SKIPHFS S %DLMS=24 D GETDLM U %DEV:(:::::"") D SKIPRTN U %DEV:(:::::%DLMS) Q
SKIPSBP S %DLMS=20 D GETDLM U %DEV:(:::"":"V") D SKIPRTN U %DEV:(:::%DLMS:"S") Q
SKIPTAP S %DLMS=44 D GETDLM U %DEV:("N":::"") D SKIPRTN U %DEV:(:::%DLMS) Q
SKIPRTN F %X=1:1 R %BLK#1024 Q:$E(%BLK,1013,1016)=%ZERO  Q:$ZC
 S %PCODE=0 Q
ZLOAD N (%DEV,%RNN,%PCODE)
 S %RNN=$P(%RNN,":") X "ZR  ZI %RNN_"" "" ZS @%RNN" ;create dummy routine
 S %BN=$ZBN(^ (%RNN)),%BNHDR=%BN,%PTR=#1000000
 S %UI=$$^%L1ZU(0),%UI=$ZU($P(%UI,","),$P(%UI,",",2)),%VGI=$P(%UI,",",2),%UI=+%UI,UCITAB=$V($V($V(10,-5)+(%VGI*4))+20)
 S RP=$V(UCITAB+(%UI-1*32)+20,-3,2)*512 K UCITAB,%UI,%VGI
 O 63::0 E  U 0 W !,"Waiting for device 63" O 63
 G LOADHFS:%DEV>50&(%DEV<55),LOADSBP:%DEV>58&(%DEV<64),LOADTAP:%DEV>46&(%DEV<51)
 U 0 W !!,"*** Cannot restore compiled routines through device #",%DEV,!,*7
 C 63 S %PCODE=1 Q
LOADHFS S %DLMS=24 D GETDLM U %DEV:(:::::"") D XFER U %DEV:(:::::%DLMS) Q
LOADSBP S %DLMS=20 D GETDLM U %DEV:(:::"":"V") D XFER U %DEV:(:::%DLMS:"S") Q
LOADTAP S %DLMS=44 D GETDLM U %DEV:("N":::"") D XFER U %DEV:(:::%DLMS) Q
XFER R %BLK#1024
XFER10 V 0:0:%BLK:1024:1 G:'$ZC XFER20:$V(1012,0,4) ;continuation block present
 S %BNTAB($V(1016,0,4))=%BN V 1016:0:%BN:4,-%BN,%BNHDR
 F %Z=18,24 S %X=$V(%Z,0,4),%Y=%X#%PTR,%X=%X\%PTR,%Y=%X*%PTR+%BNTAB(%Y) V %Z:0:%Y:4
 V -%BNHDR C 63 S %PCODE=0 Q
XFER20 ;there will be a continuation block
 S %BNX=$ZBN("",RP),%BNTAB($V(1016,0,4))=%BN
 V 1016:0:%BN:4,1012:0:%BNX:4,-%BN S %BN=%BNX G XFER
GETDLM S %SV=$V(44),%SVA=%SV+$V(%SV+8,-3,2),%DDBTB=$V(%SVA+28),%DDB=$V(%DEV*4+%DDBTB)
 S %DLMS=$V(%DDB+%DLMS+1,-3,$V(%DDB+%DLMS,-3,1),1) Q
ERRTAP U %DEV I @%MTTMK U 0 W !,"Unexpected tape mark encountered.",! G L4
 U 0 W !,$ZS,!,"Tape status:" D %ERR^%MTCHK Q
NEXTFILE ;
 G:%TAP NEXTTAPE
 C %DEV U 0 W !,"Sequence #",%SEQ," restored"
 W !,"Please put sequence #",%SEQ+1," into the drive and"
 S %SEQ=%SEQ+1
NEXTFIL1 R !,"Press <RETURN> when ready",%X
 I %X?1"?".E W !!,"Press <RETURN> to continue restoring from sequence #",%SEQ,!,"or abort the restore by entering 'control C'" G NEXTFIL1
 O %DEV:%FN U %DEV I '$ZA R %X I '$ZC
 U 0 E  W !!,"Cannot access ",%FN,", please correct" G NEXTFIL1
 I %X?2NP1":"2N1" ".E S %X=1
 I %X?1"DISK#"1N.N S %X=$P(%X,"#",2)
 I %X'=%SEQ W !!,"Out of sequence, this file is #",%X,", please correct" G NEXTFIL1
 I %RT U 0 W !,"Restoring...",!
 U %DEV R %RN S QUIT=0 Q
NEXTTAPE ;
 U 0 W !,"End of tape sequence number ",%SEQ," has been reached."
 W !,"After this tape rewinds, mount the next tape.",!
 S %SEQ=%SEQ+1
NT0 U %DEV W *16 U 0
NT1 W !,"Enter 'GO' when tape sequence number ",%SEQ R " is ready: ",%X
 I %X="?" W !,"Mount the next tape (sequence number ",%SEQ,") and enter 'GO' when it is ready.",!,"Or enter '^' to abort the restore.",! G NT1
 I %X["^" S QUIT=1 Q
 I %X'="GO",%X'="go" W *7,"  ??" G NT1
 U %DEV W *10 I @(%MTON_"=0") U 0 W *7,!,"Tape is not ready" G NT1
 R %I,%RR
 S %X=$P(%I,%TIME_"  (sequence ",2) I %X'?1.N1")" U 0 W !,"This is not a correct tape:",!,%I,!,%RR,! G NT0
 G:+%X=%SEQ NT4
 U 0 W !,"This is sequence number ",+%X,", not number ",%SEQ
NT2 W !,"Do you want to proceed with number ",+%X R "? <N> ",%I S:%I="" %I="N"
 I %I="?" W !,"Enter 'YES' to continue restoring with tape number ",+%X," instead of number ",%SEQ,!,"Enter 'NO' if you want to mount the correct tape",!,"Enter '^' to end the restore." G NT2
 I %I["^" S QUIT=1 Q
 S %I=$ZB(%I,"_",1) I %I=$E("NO",1,$L(%I)) G NT0
 I %I'=$E("YES",1,$L(%I)) W "  ??" G NT2
 S %SEQ=+%X
NT4 I %RT U 0 W !,"Restoring...",!
 U %DEV R %RN S QUIT=0 Q
 Q
ZAP ;
  K ^L1ADR($J) S ZAP=1
  O %DEV:(%FNN:"R") U %DEV F  R STR Q:STR=""  S ^L1ADR($J,$P(STR,"|",2))=$P(STR,"|")
  C %DEV U 0 S %RT=0 S NAME=" ROUTINE "
  ; W !?5,"Routine : " R %ROU Q:%ROU=""  I '$D(^L1ADR($J,%ROU)) W "   No Routine...",*7 G Z
  D ^%L1RGR1 Q:%NAM=""
Z S %RN=%NAM O %DEV:(%FN:"R":^L1ADR($J,%RN)) U %DEV R R ; I R'[%RN U 0 W *7," ERROR ",*7 H 1 W *7
  D RESTORE I %RR'=94 S %NAM=$O(^L1ADR($J,%RN)) Q:%NAM=""  G Z
  ; D RESTORE I %RR'=94 S %NAM=$O(^L1ADR($J,%RN)) S:%NAM="" %NAM=$O(^L1ADR($J,"")) G Z
  ; --- E  D RESTORE I %RR'=94 S %NAM=$O(^L1ADR($J,%RN)) Q:%NAM=""  G Z
  S GLO=%NAM D PROG^%L1RGR1 Q:%NAM=""  G Z
  W *27,"["_(LIN+2)_";"_(COL-1*10+1)_"H" D WRIN^%L1RGR1,MAIN^%L1RGR1 Q:%NAM=""  G Z
  Q
