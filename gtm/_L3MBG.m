%L3MBG ; INPUT FROM DISPLAY                                                            [ 16.10.08 13:49 ] [ 10.10.08 16:31 ] [ 10.07.08 07:38 ]
 ;INP - %MBG("PAR"),%MBG("VGR0"),%MBG("VGR"),%MBG("STEP"),%MBG("NGR")
 I '$D(%POSIC) D ^%L1C
 ;;N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
 N NPG,PG S NPG=1,PG(1)=0 G BEG
VSV N %XX,%YY S %XX=%X000,%YY=%Y000 X %POSIC X %XCL X:$D(%PRPL) %LIGHT
 W:$G(%NOMOD) %CLI ;;W:$D(%MBGLIGHT) %CLI
 W:$D(%MBGLIGHT) %LIGHT1
 I $P(%MBG("DR"),"\",J) W $J(%S,DL,$P(%MBG("DR"),"\",J)) G EV
 I $P(%MBG("RGS"),"\",J)="H" W $$HBR^%L1FRM($TR($TR(%S,%TES1,%TES2),%TEN,%THB),DL) G EV
 I $P(%MBG("RGS"),"\",J)="HH"!($P(%MBG("RGS"),"\",J)="EE") G EV
 W $J(%S,DL)
EV X %XCL
 Q
BEG ;
 U $P:(NOECHO:NOWRAP)
 N %BE,%GG,%LS,%S,%SOLD,%X000,%Y000,%L1DS,%YY,%L3MBGST,%YYYY,%MSC,%SCHIP
 N DL,OLDDAT,XOLD,YOLD,SHOLD,SCHOLD
 N COLS,SH,SCH,%SH00,%SCH00,%YY00,CIST,COLG,%ECHO,I,%I,%I1,%INV,J,JOLD,NPGL,OTB,%PRNEW,RKV,RSCR,RZD,%REFH1
 N STEP,VGR0,VGR,XX0,X1,X2,Y1,Y2,%MBGOU,%MODIF,%ENDSS
 N %HBRY,%HIP S %MBGOU=$G(%MBG("OU")) S %L3MBGST="" K ^mbg1($P)
BEG1 D INIT S %YY=VGR2 K %L3MBGST
 I ($G(%SC("VIEW"))="PGUP")!($G(%SC("VIEW"))="PGDW")!($E($G(%SC("VIEW")))=":")!$D(%SC("HIP")) G ZB
 D PS I $D(%SC("VIEW")) G ZB
 Q:$D(%L3MBG)  G L0
ZB0 I %TO="PGDW" S %SAY=$S(%ENGLISH:"END OF DATA",1:" mipezp seq ") X %XMSGN(1)
    I %TO="PGUP" S %SAY=$S(%ENGLISH:"BEGIN OF DATA",1:" mipezp zligz ")  X %XMSGN(1)
    G @%ZBL
ZB S %ZBL="ZB" I $G(%SC("VIEW"))="PGUP"!($G(%SC("VIEW"))="PGDW") S %TO=%SC("VIEW"),%SC("VIEW")=1 G ZB1
 I $E($G(%SC("VIEW")))=":" D  K %SC("VIEW") G POISK
 .S %L3MBGHIP=$E(%SC("VIEW"),2,20)
 .S %L3MBGHIP(1)="",%L3MBGHIP("=")="",J=1
 .S %SCHIP=""
 I $D(%SC("HIP"))#2 D  K %SC("VIEW") G POISK
 .S %L3MBGHIP=$P(%SC("HIP"),":")
 .S %L3MBGHIP(1)="",%L3MBGHIP("=")="",J=1
 .I $P(%SC("HIP"),":",2) S J=$P(%SC("HIP"),":",2)
 N %L1GET
 I %ENGLISH S %GET=" PAGE DOWN - <PGDN> , PAGE UP - <PGUP> , EXIT - <ESC> "
 E  S %GET=" <ESC> - d`ivi , <PGUP> - mcew , <PGDW>  - `ad sc "
 D N^%L1GET I %TO="END" G END
ZB1 I %TO="PGUP" G:NPG'>1 ZB0 S NPG=NPG-1 K SHOLD,SCHOLD,YOLD,%MBG("TO") G BEG1
 I %TO="PGDW" G:'$D(@(%REFH1_"SH-SCH+COLS)")) ZB0 S NPG=NPG+1,PG(NPG)=SH-SCH+COLS K SHOLD,SCHOLD,YOLD,%MBG("TO") G BEG1
 W *7 G ZB
 ;
L0 S:$D(YOLD) %YY=YOLD S:$D(SHOLD) SH=SHOLD S:$D(SCHOLD) SCH=SCHOLD
 I $D(%TO("UP")),'$G(SCH) D  D ENDP K %TO S %TO=""
 .F SH=SH+1:1:SH+COLS-1 D
 ..S %YY=%YY+STEP
 ..S SCH=SCH+1
 .S $Y=%YY,%YYYY=%YY
 .S %SH00=SH,%SCH00=SCH,%YY00=%YY
 I $D(%SC("ENDS")) S NPGOLD=NPG D ENDF S %PS=1 S:$D(%SC("ENDS","NOPS")) %PS=0 S:$G(%SC("ENDS"))'?.P %ENDSS=%SC("ENDS") K %SC("ENDS") G:NPG'=NPGOLD BEG1 D:%PS PS G L0
LOOP ; -------------------------------- NEW LINE
 K YOLD,SHOLD,SCHOLD,%MBG("TO"),%SC,%MODIF X %XCL
 F JJ=1:1 Q:'$D(@(%REFH1_"SH-SCH+JJ)"))  I $G(^(SH-SCH+JJ))'[(RZD_"@@!") Q
 S %FIRSTL=JJ
 F JJ=COLS:-1:1 I $D(@(%REFH1_"SH-SCH+JJ)")),$G(^(SH-SCH+JJ))'[(RZD_"@@!") Q
 S %LASTL=JJ
LOOP1 ;
 K %INV S SH=SH+1,SCH=SCH+1 K %PRX
 I $D(%MBG("GWUL")),SH>%MBG("GWUL") W *7 G ZP ;RSM
 I %YY+STEP>(STEP*COLS+VGR2)!(%YY>23) S:%YY>23 %YY=23 S %PRX="" G ZP
 I $D(%MBG("LINE")),$G(%SH00),$G(%YY00),$G(%SCH00) D
 .N %YY,%YYYY,SH,SCH K %MBGLIGHT S %YYYY=%YY00,SH=%SH00,SCH=%SCH00 D PL
 S %YY=%YY+STEP,$Y=%YY,%YYYY=%YY
 S %SH00=SH,%SCH00=SCH,%YY00=%YY
 I $$NOMOD(SH)=2 G LOOP1
 I $D(%MBG("LINE")) D
 .S %MBGLIGHT="" D PL
 K %PRPL,%X000,%Y000
ML ;
 S %NOMOD=$$NOMOD(SH)
 F JJ=1:1 Q:$P(%MBG("OU"),"\",JJ)?.P
 S %FIRST=JJ K JJ,%PRX
 I %YY>(STEP*COLS+VGR2)!(%YY>23) S:%YY>23 %YY=23 S %PRX="" G ZP
 S J=0 D NMB(0)
 I $D(XOLD) S J=XOLD K XOLD G LGR
 G INC
 ;------------------------------------ NEW COLUMN
LGR K %TO,%OLDTO,%FLL,%S,%L1DS,%SC S %TO="",%OLDTO=""
 D GET
 S %SAY=$P(%MBG("H"),"\",J)
 S %SAY=" "_$P(%SAY,"++")
 X "S A=1"
 I J'=$G(^mbg1($P,"H")) X %XMSGN
 S ^mbg1($P,"H")=J
 I $P(%MBG("H"),"\",J)?.P,$P(%MBG("GLOB"),"\",J)?."^"1A.E S %SAY=" <F7 > - dbvd , <F6> - my zlgzd itl yetig " X %XMSGN
 I $D(^SCR(%SCRN,"G",J,"MUMPS1")) D  S %YY=%YYYY G:$P(%MBG("OU"),"\",J)'?.P INC
 .N SHOLD,JOLD,SCHOLD
 .S SHOLD=SH,JOLD=J,SCHOLD=SCH
 .N SH,SCH,J S J=JOLD,SH=SHOLD,SCH=SCHOLD
 .X ^SCR(%SCRN,"G",J,"MUMPS1")
 .I $$HZGTOUCH^%L2MOUSE,'$D(%L1NMB),$$KB^%L2MOUSE S %L1NMB("LINE")=""
 ;----------------------------------------  PARAMETRIM HACNASA
LGR1 S %XX=$P(%MBG("X"),"\",J)
 I $P(%MBG("OU"),"\",J)?.P,J'=$G(^mbg1($P,"Z")) S %SAY=$P(%MBG("Z"),"\",J)_"++"_(VGR0+(%XX["+"))_","_%XX_",HH,I" X %XMSG S %XX=$P(%MBG("X"),"\",J) S ^mbg1($P,"Z")=J
 S %YY=%YYYY,$Y=%YY I %XX["+" S %YY=%YY+1,$Y=$Y+1,%PRPL="" X %LIGHT
 X %POSIC
 S %LS=$P(%MBG("D"),"\",J),%FL=""
 ;;S %S=$$SPA^%L1FRM($G(@$P(%MBG("O"),"\",J))) S %INV=""
 S (%MOLD,%S)=$G(@$P(%MBG("O"),"\",J)) S %INV=""
 I $D(%ENDSS),J=%FIRST S %S=%ENDSS
 S CIST=$P(%MBG("S"),"\",J) K:CIST="" CIST S %PRNEW=0
 ;;I $D(%MBG("=")) S %ZMSL=$G(%ZMSL)_"="
 ;----------------------------------------  HACNASA
 I $P(%MBG("RGS"),"\",J)="E" D
 .I $D(%MBG("=")) S %ZMSL=$G(%ZMSL)_"="
 .S %XX=%XX-%LS X %POSIC S:%XX<0 %XX=0 S $X=%XX
 .I $$HZGTOUCH^%L2MOUSE S %ZMSL("NMB")=1
 .S %FL="" K %BE S %ZMSF="" S:$D(%ENDSS) %BE="E" K:'$D(%BE) %FLINS N %HBRY D ^%ZMSL K %INV,%GET,%ENDSS I %S["=="!(%TO="END")!(%TO="=") S %S=%MOLD Q
 .I $P(%MBG("DR"),"\",J),%S'["%" S %S=$J(%S,$P(%MBG("DR"),"\",J)+1,$P(%MBG("DR"),"\",J))
 ;
 I $P(%MBG("RGS"),"\",J)="H" S $X=%XX-1 D ^%L1ZMS
 ;
 I $P(%MBG("RGS"),"\",J)="HH" D
 .N %X1,%Y1,%X2,%Y2
 .S %X1=%XX-%LS,%X2=%XX-1,%Y1=%YY,%Y2=%Y1+STEP-1,%LS=%LS*STEP D ^%L1WH
 .S %L1WH="" K %INV D ^%L1WH K %L1WH
 .Q
 ;
 I $P(%MBG("RGS"),"\",J)="EE" D
 .N %X1,%Y1,%X2,%Y2
 .S %X1=%XX-%LS,%X2=%XX-1,%Y1=%YY,%Y2=%Y1+STEP-1,%LS=%LS*STEP D ^%L1WE
 .S %L1WE="" K %INV D ^%L1WE K %L1WE
 .Q
 I $P(%MBG("RGS"),"\",J)="D" S %XX=%XX-8 S $X=%XX S %L1DS=$TR(%S,"/.:","") D ^%L1DAT S %S=%L1DAT1 ; LGR --> SET
 ;
 I $P(%MBG("RGS"),"\",J)="T" S %XX=%XX-5 S $X=%XX S %L1TS=$TR(%S,":/.","") D ^%L1TIME S %S=%L1TIME1 ; LGR --> SET
 ;
 K %ENDSS
 S DL=$S($P(%MBG("RGS"),"\",J)="D":8,1:+$P(%MBG("D"),"\",J)) ;***
 S %XX=$P(%MBG("X"),"\",J)-DL
 I $P(%MBG("OU"),"\",J)?.P D
 .I $P(%MBG("X"),"\",J)["+" W %LIGHT1
 .N %XX,%YY S %XX=$P(%MBG("X"),"\",J) S %SAY=$P(%MBG("Z"),"\",J)_"++"_(VGR0+(%XX["+"))_","_%XX_",HH" X %XMSG
 ;
 ;----------------------------------------- VIHOD
 I $D(%SCHIP) S %S=%MOLD,%MBG("NOZAPR")=1
 I %TO="HELP" D HELP S %SC("ST")=1,%TO="" G NAZAD
 I $G(%TO)="DEL",'$D(%MBG("DELAS")),$D(@(%REFH1_"SH)")),'$G(%NOMOD) D DEL G:%TO'="PGUP" BEG1 G PGUP
 I %S["==",%MBG("O")?.P S %TO="END",%S=""
 K %TOEQ I $G(%TO)="=",$D(%MBG("=")) S %TO="END",%TOEQ="" S %X000=%XX,%Y000=%YY D VSV I '$G(%MODIF) S J=%FIRST G NZ
 I $P(%MBG("D"),"\",J)[".",+%S,$P(%MBG("RGS"),"\",J)="E" S %S=$TR($J(%S,DL)," ",0)
 S %X000=%XX,%Y000=%YY I $P(%MBG("RGS"),"\",J)'="HH" D VSV
 X %XCL
 ;;S %MOLD=$$SPL^%L1FRM($P($G(@(%REFH1_"SH)")),RZD,J))
 I $P(%MBG("DR"),"\",J),$P(%MBG("OU"),"\",J)="!",%TO="" S $P(@(%REFH1_"SH)"),RZD,J)=%S G MUST
 I $P(%MBG("DR"),"\",J),%NOMOD,+%MOLD'=+%S S %SAY=" ! iepiyl ozip `l " X %XMSGV(1) S %S=%MOLD,%MODIF=0 G LGR
 I '$P(%MBG("DR"),"\",J),%NOMOD,%MOLD'=%S S %SAY=" ! iepiyl ozip `l " X %XMSGV(1) S %S=%MOLD,%MODIF=0 G LGR
MUST I $G(@$P(%MBG("O"),"\",J))'=%S!($P(%MBG("NEW"),"\",J)'?.P) S %PRNEW=1
 S @$P(%MBG("O"),"\",J)=%S S %YY=%YYYY,$Y=%YY
 S %SOLD=%S
 I $P(%MBG("RGS"),"\",J)="D",$TR(%S,"/.")=$TR(%MOLD,"./") G TOUP
 I $P(%MBG("RGS"),"\",J)="T",+$TR(%S,"/.:")=+$TR(%MOLD,"./:") G TOUP
 I %S'=%MOLD,$P(%MBG("DR"),"\",J)="" S %MODIF=$G(%MODIF)+1
 I $P(%MBG("DR"),"\",J)'="",$J(%S,0,$P(%MBG("DR"),"\",J))'=$J(%MOLD,0,$P(%MBG("DR"),"\",J)) S %MODIF=$G(%MODIF)+1
 I SH>$O(@(%REFH1_"999999)"),-1) D
 .N JJ,ZN S %MODIF=0 F JJ=1:1:$L(%MBG("O"),"\") S ZN=$G(@$P(%MBG("O"),"\",J)) I ZN'="" S %MODIF=1
 ;
TOUP I %TO="UP",'$G(%MODIF) G UP
 I %TO="ESC",'$G(%MODIF) G NZ
 S %CMD=0 F JJ=1:1:COLG D  Q:%CMD
 .I $D(^SCR(%SCRN,"G",JJ,"MUMPS1")),^("MUMPS1")'?.P S %CMD=1 Q
 .I $D(^SCR(%SCRN,"G",JJ,"MUMPS2")),^("MUMPS2")'?.P S %CMD=1 Q
 G:'%CMD BDTO
 I $G(%MODIF),%TO="F8"&($P($G(%MBG("FNC")),"\",J)'[%TO)!(%TO="PGUP")!(%TO="PGDW")!(%TO="BEGF")!(%TO="ENDS") S %TO=""
 I $G(%MODIF) I (%TO="UP"!(%TO="END"))&(J=%FIRST)!(%TO="DW")!(%TO="HOME") S %TO=""
BDTO I $G(%TO)="F8",$P(%MBG("FNC"),"\",J)'[%TO G POISK
 I $G(%TO)="PGUP" G PGUP
 ;---------------------- MOVE
 I %TO="TAB" I $D(%MBG("MOVE")),$$NOMOD(SH)!(SH'<$O(@(%REFH1_"99999)"),-1)) S %OLDTO="",%SC("ST")=1 G NAZAD
 I %TO="TAB",$D(%MBG("MOVE")) D  D PS G LOOP
 .N %ST S %ST=$G(@(%REFH1_"SH+1)"))
 .S @(%REFH1_"SH+1)")=$G(@(%REFH1_"SH)"))
 .S @(%REFH1_"SH)")=%ST
 ;
 I %TO="PGLN" I $D(%MBG("MOVE")),$$NOMOD(SH)!(SH'>1) S %OLDTO="",%SC("ST")=1 G NAZAD
 I %TO="PGLN",$D(%MBG("MOVE")),'$$NOMOD(SH),SH>1 D  D PS S %TO="UP" G UP
 .N %ST S %ST=$G(@(%REFH1_"SH-1)"))
 .S @(%REFH1_"SH-1)")=$G(@(%REFH1_"SH)"))
 .S @(%REFH1_"SH)")=%ST S SHOLD=SH-1,SCHOLD=SCH-1,YOLD=%YY-1
 ;
 I %TO="INS" I $G(%MODIF)!'$D(%MBG("MOVE"))!$$NOMOD(SH)!(SH>$O(@(%REFH1_"99999)"),-1)) S %OLDTO="",%SC("ST")=1 G NAZAD
 I %TO="INS" D  D PS G LOOP1
 .N %SHLAST S %SHLAST=$O(@(%REFH1_"99999)"),-1)+1
 .N %I,%ST F %I=%SHLAST:-1:SH+1 S %ST=@(%REFH1_"%I-1)") S @(%REFH1_"%I)")=%ST
 .S @(%REFH1_"SH)")=""
 .S %MODIF=$G(%MODIF)+120
 .S %YY=%YY-STEP,SH=SH-1,SCH=SCH-1
 ;
 ;;I %TO="DBL" D  D PS G L0
 .N %SHEND,%G
 .S %SHEND=$ZP(@(%REFH1_"99999)"))+1 Q:%SHEND>%MBG("GWUL")
 .S MAC1=%REFH1_"SH)",MAC2=%REFH1_%SHEND_")",%S1GC("R")=RZD_"@@" D ^%S1GC1
 .S YOLD=%YY,SHOLD=SH,SCHOLD=SCH
 ;
 I %TO="DBL" D  G NAZAD
 .D
 ..N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%SCRN) D ^%L1C
 ..D MENU^%L3MBGR(%SCRN)
 .N %NOVIDEO S %NOVIDEO="" D REST^%L3MBGG
 .S %TO="",%SC("ST")=1
 I %TO="F3",'$D(%MBG("NODBL")),SH>1 S @$P(%MBG("O"),"\",J)=$P(@(%REFH1_"SH-1)"),RZD,J) G LGR1
 I $G(%TO)="BEGF" S NPG=1 K SHOLD,SCHOLD,YOLD G BEG1
 I $G(%TO)="ENDS" S NPGOLD=NPG D ENDF G:NPG'=NPGOLD BEG1 G L0
 I %TO="",$G(%NOMOD),$P(%MBG("OU"),"\",J)'="!" S %TO="DW"
 I %TO="HOME" D  G L0
 .S SHOLD=SH-SCH
 .S SCHOLD=SHOLD-PG(NPG),YOLD=VGR+((SCHOLD-1)*STEP)
 ;;I %TO="DW",J=%FIRST,SCH=%LASTL,$D(%MBG("UPDOWN")) D  G L0
 .S SHOLD=SH-SCH
 .S SCHOLD=SHOLD-PG(NPG),YOLD=VGR+((SCHOLD-1)*STEP)
 S %OLDTO=%TO
 I %TO="DW",J=%FIRST S %TO="" I '$G(%MODIF),%MOLD'?.P!($P(%MBG("NEW"),RZD,J)?.P&($G(^SCR(%SCRN,"G",J,"MUMPS2"))?.P)) D CLOU G LOOP
 K %L1SCBEG ;*** LEV 010495
 S %NOMOD=$$NOMOD(SH) I %NOMOD G IBUD
 I $P(%MBG("GLOB"),"\",J)?."^"1A.E,%TO="" D ^%L3MBGG S %TO="" G:$D(%SC("ER"))!$D(%SC("ST")) NAZAD S:%MOLD'=@$P(%MBG("O"),"\",J) %MODIF=$G(%MODIF)+1 D VSV
 ;I $P(%MBG("GLOB"),"\",J)?."^"1U.E,%TO="F6"!(%TO="F7"),$P(%MBG("FNC"),"\",J)'[%TO D ^%L3MBGG S %TO="" G:$D(%SC("ER"))!$D(%SC("ST")) NAZAD S:%MOLD'=@$P(%MBG("O"),"\",J) %MODIF=$G(%MODIF)+1 D VSV ;D SETM D VSV
 I $P(%MBG("GLOB"),"\",J)?."^"1A.E,(%TO="F7")!(%TO="F6"),$P(%MBG("FNC"),"\",J)'[%TO D ^%L3MBGG S (%TO,%OLDTO)="" G:$D(%SC("ER"))!$D(%SC("ST")) NAZAD S:%MOLD'=@$P(%MBG("O"),"\",J) %MODIF=$G(%MODIF)+1 D VSV ;D SETM D VSV
IBUD ;
 I $D(^SCR(%SCRN,"G",J,"MUMPS2")),^("MUMPS2")'?.P S JOLD=J D  S %S=$G(@$P(%MBG("O"),"\",J)) G:$D(%SC("ER")) NAZAD D:%S'=$G(%SOLD) VSV D SETM D:$G(%SC("TO"))="PL" PL G:$G(%SC("TO"))'="P" NAZAD D PS G NAZAD
 .N %FIRSTOLD
 .S JOLD=J,YOLD=%YY,XOLD=%XX,SHOLD=SH,SCHOLD=SCH D
 ..N JOLD,YOLD,XOLD,SHOLD,SCHOLD
 ..S JOLD=J,YOLD=%YY,XOLD=%XX,SHOLD=SH,SCHOLD=SCH,%FIRSTOLD=%FIRST N %FIRST
 ..K %SC X ^SCR(%SCRN,"G",J,"MUMPS2")
 .S J=JOLD,%YY=YOLD,%XX=XOLD,SH=SHOLD,SCH=SCHOLD S:$G(%FIRSTOLD) %FIRST=%FIRSTOLD K XOLD,YOLD,SHOLD,SCHOLD
 .Q
SET ;
NAZAD ;
 I $D(%L3MBGHIP) G POISK
 I $D(%SC("END")),J=%FIRST,'$G(%MODIF) G RSM
 ;;I $D(%OLDTO),(%OLDTO="END")&(COLG>1)!(%OLDTO="UP")!(%OLDTO="PGDW")!(%OLDTO="ENDS") S %TO=%OLDTO,%OLDTO="" G NZ
 I $D(%OLDTO),'$G(%MODIF),%OLDTO="END"!(%OLDTO="PGDW")!(%OLDTO="ENDS")!(%OLDTO="UP") S %TO=%OLDTO,%OLDTO="" D  G NZ
 .I $G(@$P(%MBG("O"),"\",J))?." ",J=%FIRST,$G(@(%REFH1_"SH)"))?.P,SH=$O(@(%REFH1_"99999)"),-1) K @(%REFH1_"SH)")
 I '$D(%SC("ST")),$G(@$P(%MBG("O"),"\",J))?." ",$P(%MBG("OU"),"\",J)?.P,$P(%MBG("NEW"),"\",J)'?.P,%OLDTO'="END" D ER G LGR
 I $D(%SC("ER")) D ER K %SC G LGR
 D SETM
 I $D(%SC("ST")) K %SC G LGR
NZ K %SC S:$G(%TO)="END"&(J>%FIRST) %TO="UP"
 I $G(%TO)="END",J=%FIRST G ZP
 I $G(%TO)="UP" G:J'>%FIRST UP S J=J-1 G:$P(%MBG("OU"),"\",J)?.P LGR G NZ
 ; -----------------------------------------    END OF INPUT COLUMN
UP ;
 I $G(%TO)="UP",$D(%MBG("UPDOWN"))&(SCH'>%FIRSTL) D ENDP G L0
 I $G(%TO)="UP" S:SCH=1 %TO="PGUP",%TO("UP")="" G:SCH=1 PGUP D  D CLOU G LOOP
UPB .Q:SCH<2  S %YY=%YY-(2*STEP),SH=SH-2,SCH=SCH-2
 .S SH=SH+1 S %NOMOD=$$NOMOD(SH) I %NOMOD=2 S %YY=%YY+STEP,SCH=SCH+1 G UPB
 .S SH=SH-1
 I $G(%TO)="DW" D CLOU G LOOP
PGUP ;
 I $G(%TO)="PGUP" D CLR G:NPG'>1 ML:'$D(%L3MBG),END S NPG=NPG-1 K SHOLD,SCHOLD,YOLD,%MBG("TO") G BEG1
 I $G(%TO)="PGDW" D CLR S %ZBL=$S('$D(%L3MBG):"ML",1:"END") G:'$D(@(%REFH1_"SH-SCH+COLS)")) ZB0 S NPG=NPG+1,PG(NPG)=SH-SCH+COLS K SHOLD,SCHOLD,YOLD,%MBG("TO") G BEG1
 I $G(%TO)="ENDS" D CLR S NPGOLD=NPG D ENDF G:NPG'=NPGOLD BEG1 G L0
INC S J=J+1 K %L1GET
 I J>COLG D CLOU G LOOP
INC1 S %NOMOD=$$NOMOD(SH) I $P(%MBG("OU"),"\",J)'?.P S RKV=$P($G(@(%REFH1_"SH)")),RZD,J) D PGR G INC
 G LGR
CLOU N JJ S %MBG("OU")=%MBGOU
 F JJ=1:1:COLG I $P(%MBG("NEW"),"\",JJ)'="Y" S $P(%MBG("NEW"),"\",JJ)=""
 I $D(%MBGSAVE),$D(@(%REFH1_"SH)"))#2 S ^mbg($P,SH)=@(%REFH1_"SH)"),^mbg($P)=""
 Q
GET F JJ=1:1:COLG S @$P(%MBG("O"),"\",JJ)=$P($G(@(%REFH1_"SH)")),RZD,JJ)
 Q
SETM ;
 N %GG,JJ S %GG=$G(@(%REFH1_"SH)"))
 I '$D(%SC("ER")),$G(%SC("ST"))'="ER" F JJ=1:1:COLG S $P(@(%REFH1_"SH)"),RZD,JJ)=$G(@$P(%MBG("O"),"\",JJ))
 I $G(%NOMOD),$G(@(%REFH1_"SH)"))'=%GG S @(%REFH1_"SH)")=%GG D PL
 Q
ZP D CLR K YOLD,SHOLD,SCHOLD S %SAY="" X %XMSGN
 S OTB="" D ZAPR G RSM:OTB="."!($G(%TO)="END"),BEG1
 ;
PL N Y1,X1,Y2,X2,%GG,XX0,%XX,%YY ; -- INPUT: SH,SCH,%YYYY
 S %GG=$G(@(%REFH1_"SH)")),I=SCH
 S Y1=VGR0,X1=%MBG("LL"),Y2=$G(%MBG("NGR"),24)
 S XX0=$G(%MBG("LR"),70),X2=XX0+1 S:XX0>79 XX0=79
 S %XX=X1,%YY=%YYYY X %POSIC W $J("",X2-X1-1)
 D PG Q
RSM ;
 I $D(%MBG("RSM")) D @%MBG("RSM")
END K %L3MBG S mbgs=$O(^mbg0($P,9999999),-1)+1 S ^mbg($P)="",MAC1="^mbg($P)",MAC2="^mbg0($P,mbgs)" D ^%S1GC1 K ^mbg($P),^mbg0($P,mbgs-5)
 K ^mbg1($P)
 Q
 ;
PS N SH,SCH,%YY,J,JJ,%OFF
 S SCH=0,SH=PG(NPG),%OFF=0
 I $D(%SC("ENDS")),'$D(%L3MBG),'$D(%SC("VIEW")) Q
 D CLEAR
 F JJ=1:1:COLG D
 .I $P(%MBG("X"),"\",JJ)["+" S %OFF=1 X %LIGHT
 S %YY=VGR2 D P
 X %XCL Q
 ;
P N I,%S,%L1DS,J,%GG,%SAY,%MBGLIGHT
 X %XCL
 F J=1:1:COLG D
 .N %SAY,%XX,%YY
 .S %XX=$P(%MBG("X"),"\",J) I %XX["+" W %LIGHT1
 .S %SAY=$P(%MBG("Z"),"\",J)_"++"_(VGR0+(%XX["+"))_","_%XX_",HH" X %XMSG
 N ZT S ZT=$ZT N $ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":PZT^%L3MBG"
 F I=1:1:COLS Q:'$D(@(%REFH1_"SH-SCH+I)"))  S %YY=%YY+STEP S %GG=$G(@(%REFH1_"SH-SCH+I)")) D PG
PZT S $ZT=ZT
 S %SAY="" I '$D(%MBG("DELAS")),'$D(%L3MBG),'$D(%SC("VIEW")) S %SAY="{}<CTRL>/E{} dxey wegnl "
 I $D(%MBG("MOVE")),'$D(%L3MBG),'$D(%SC("VIEW")) S %SAY="{}INS{} qpkd {}TAB,<CTRL>+L{} fifdl "_%SAY
 I $D(%MBG("MIUN")),'$D(%SC("VIEW")) S %SAY="{}F8{} oein/yetig "_%SAY ;;I %TYPCRT="PC" S %SAY="{}CTRL+G{} sxb "_%SAY
 I %SAY'="",'$D(%L1NMB("LINE")) S %SAY=%SAY_"++"_(Y2-1)_","_(%MBG("LR")-(%MBG("LR")-%MBG("LL")-$L($TR(%SAY,"{}",""))\2))_",HH++"_%BCG_",YF" X %XMSG
 Q
PG N RKV,J,%NOMOD S %NOMOD=0 X %XCL ;---< INPUT - %GG,I >
 I %GG[("!"_$G(RZD,"\")_"@@!"),'%ENGLISH S %XX=X2-$L(%GG)-2 S:%XX<X1 %XX=X1 X %POSIC W %CLI W $P(%GG,"!"_$G(RZD,"\")_"@@!") X %XCL Q
 D NMB(I-SCH)
 S %NOMOD=$$NOMOD1(%GG)
 F J=1:1:COLG S RKV=$P(%GG,RZD,J) D PGR
 Q
NMB(%OFS) N %XX S %XX=XX0-2 ;--- INPUT: XX0,X1,SH
 I $G(^SCR(%SCRN))="E" S %XX=X1
 I %XX-$P(%MBG("X"),"\",1)>0 X %POSIC W %CLI W $J(SH+%OFS+$G(%MBG("OFF")),2) X %XCL
 Q
PGR ;  ------------------ INPUT - RKV,%YY
 N DL,%XX Q:$G(RKV)=""  W:%TYPCRT["VT" *27,"(B" W:%NOMOD %CLI W:$D(%MBGLIGHT) %LIGHT1 ; %CLI
 S DL=$S($P(%MBG("RGS"),"\",J)="D":8,1:+$P(%MBG("D"),"\",J))
 S %XX=$P(%MBG("X"),"\",J)-DL X %POSIC
 W:$P(%MBG("INV"),"\",J)'?.P %CLI
 I $P(%MBG("X"),"\",J)["+" S %YY=%YY+1 X %POSIC S %YY=%YY-1 X %LIGHT
 I $G(RKV)="" W $J("",DL) X %XCL Q
 I $P(%MBG("RGS"),"\",J)="HH" D  X %XCL Q
 .N %X1,%Y1,%X2,%Y2,%S,%L1WH
 .S %X1=%XX,%X2=%XX+DL-1,%Y1=%YY,%Y2=%Y1+STEP-1
 .S %S=RKV S %L1WH="" D ^%L1WH K %L1WH,%S
 .Q
 I $P(%MBG("RGS"),"\",J)="EE" D  X %XCL Q
 .N %X1,%Y1,%X2,%Y2,%S,%L1WE
 .S %X1=%XX,%X2=%XX+DL-1,%Y1=%YY,%Y2=%Y1+STEP-1
 .S %S=RKV S %L1WE="" D ^%L1WE K %L1WE,%S
 .Q
 ;
 D
 .N RKV1
 .I RKV="-" W $J("",DL\2-1)_"-" Q
 .I $P(%MBG("RGS"),"\",J)="H" D  W $J($$^%L1HB(RKV1),DL) Q
 ..S RKV1=""
 ..I $L(RKV)>DL&($P(%MBG("D"),"\",J)["/") S RKV1="..."_$E(RKV,$L(RKV)-DL+4,255) Q
 ..S RKV1=RKV
 .
 .I '$P(%MBG("DR"),"\",J) W $J(RKV,DL) Q
 .W $J(RKV,DL,$P(%MBG("DR"),"\",J))
 X %XCL Q
CLEAR ;-- INPUT: X2,X1,VGR,Y2,NPG
 N %XX,%YY,I  X %XCL
 I $D(%SCNC) F I=VGR:1:Y2-2 S %XX=X1,%YY=I X %POSIC W $J("",X2-X1-1) D RBUA ;Y1 --> VGR
 I '$D(%SCNC),'$D(%SC("NOCL")) D
 .;;I %TYPCRT["VT5" W $C(27,91),VGR+1,";",X1+1,";",Y2-1,";",X2-1,"$z" Q
 .F I=VGR:1:Y2-2 S %XX=X1,%YY=I X %POSIC W %chists
 .D RBUA
 S %SAY=NPG_" sc++"_(VGR0-1)_","_(X1+8)_",HH++"_%BCG_",YF"
 X %XMSG
 I '$D(%L3MBG),'$D(%SC("VIEW")) S %SAY="<CTRL+F1> dxfr++"_(VGR0-1)_","_(X2-2)_",HH++"_%BCG_",YF" X %XMSG
 Q
NOMOD(SH) N %NOMOD S %NOMOD=$$NOMOD1($G(@(%REFH1_"SH)")))
 Q %NOMOD
NOMOD1(ST) ;
 N ST1 S ST1=$P(ST,RZD,$L(ST,RZD))
 I $E(ST1,1,2)="@@" Q $S($E(ST1,3)="!":2,1:1)
 Q 0
ZAPR ;
 D ZAPR^%L3MBG2
 Q
ER ;
 X %XMSGV("ER") K %L1GET S %SC("ER")=1 S:$D(%MOLD) %S=%MOLD S:$G(%MODIF)>0 %MODIF=%MODIF-1 Q
 I $P(%MBG("NEW"),"\",J)'="Y" S $P(%MBG("NEW"),"\",J)=""
 S $P(@(%REFH1_"SH)"),RZD,J)=$G(%MOLD) I $G(%MODIF)>0 S %MODIF=%MODIF-1
 Q
DEL Q:$G(%NOMOD)  D DEL^%L3MBG2 ;
 Q
INIT D INIT^%L3MBG2
 S %NOMOD=0
 Q
ENDF ;
 N I,JJ S JJ=0
 F I=SH-SCH+1:1 Q:'$D(@(%REFH1_"I)"))  D
 .S JJ=JJ+1 I JJ>COLS S NPG=NPG+1,PG(NPG)=I-1,JJ=1,%PS=1
 S SHOLD=I S:SHOLD>0 SHOLD=SHOLD-1 I $G(%MBG("GWUL")),SHOLD'<%MBG("GWUL") S SHOLD=%MBG("GWUL")-1
 S SCHOLD=SHOLD-PG(NPG),YOLD=VGR+((SCHOLD-1)*STEP)
 K %SH00,%SCH00,%SCH00
 Q
ENDP ;
 N I,JJ S JJ=0
 F I=SH-SCH+1:1:SH-SCH+COLS Q:'$D(@(%REFH1_"I)"))  S JJ=JJ+1
 S SHOLD=I-'$D(^(I)) S:SHOLD>0 SHOLD=SHOLD-1 S:SHOLD<0 SHOLD=0
 S SCHOLD=SHOLD-PG(NPG),YOLD=VGR+((SCHOLD-1)*STEP)
 Q
POISK D POISK^%L3MBG2 G @%LAB
RBUA W:%CVET %LIGHT1,%CV("CF") K %L1RBCL D ^%L1RBUA X %XCL
 Q
CLR X %XCL K %SH00,%SCH00,%YY00
 Q
HELP ;
 D SAVE^%L3MBGG D
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 .X "ZL %L3MBGH K ^TMPS111($J) N I F I=2:1 Q:$T(+I)=""""  S ^TMPS111($J,I)=$T(+I)" S %S2V("LEFT")=5 X %chista W %CV("YF") D ^%S2VIEW
 D REST^%L3MBGG
 Q
