%L1FL ;DJM;FIRST ROUTINE LINE DISPLAY; [ 08.12.03 11:40 ] [ 21.08.03 11:18 ] [ 05/23/99  1:41 PM ]
 ;Copyright Micronetics Design Corp. @1984
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC)
 S LAN=$G(^PL("LAN")) D ^%L1C U 0 W %ENG
 X %chista
 W "First Line Display Utility"
 N $ZT S $ZT="ZG "_$ZL_":ERROR^%L1FL"
 U 0 K ^TMPS111($J) S %SH=0
 K QUIT D CALL^%RSEL I $D(%ZR)<10 W !,"No routines selected" G EXIT
 S %CC="",%PCT=0
 W !!!
RSEL1 F %I=1:1 S %CC=$O(%ZR(%CC)) Q:%CC=""  D
 .S %RR=$TR(%CC,"%","_")_".m" Q:'$P($$^%L1FLP(%RR),"^",2)  ;Q:'$$EXIST^%L1ZOS(%RR)
 .C %RR O %RR:(readonly:rewind)
 .S TXT=$TR($P(%RR,"."),"_","%") D S1
 .U %RR R TXT C %RR D S1 S TXT="" D S1
 .U $P W:'(%SH#10) "."
 S TXT="" D S1 S TXT=(%SH\2)_" Routine"_$S(%PCT=1:"",1:"s")_" processed." D S1
 S %S2V("PROG")="VIEW^%L1FL"
 S %S2V("TXT1")=" SHOW PROGRAMM - <F9> "
 S %S2V("IND")=2,%S2V("NOHB")=""
 D ^%S2VIEW
 G EXIT
RSEL2 ;
 I $F($ZS,"<NOPGM>") S $ZT="ZG "_$ZL_":RSEL2^%L1FL" S TXT="Routine: "_%CC_" not found." D S1 G RSEL1
 G ERROR
EXIT ;
 S $ZT="" K ^TMPS111($J) S ^PL("LAN")=LAN K:'$G(^PL("LAN")) ^PL("LAN")
 Q
ERROR ;
 I $F($ZS,"CTRAP") U 0 W !!,"...Aborted." D EXIT
 X ^ZT
 Q
S1 S %SH=%SH+1,^TMPS111($J,%SH)=TXT
 K TXT Q
VIEW Q:'$G(U)  N %RN S %RN=$P($P($E(^TMPS111($J,U),1,8)," "),":") G VW
TV(%RN) ;
VW N %LAB,%RN0 S %LAB=""
 S %RN0=%RN I %RN["^" S %LAB=$P(%RN,"^"),%RN0=$P(%RN,"^",2)
 S %RN=$TR(%RN0,"%","_")_".m"
 I $L(%RN) D
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%RN,%RN0,%LAB) D ^%L1C
 .S $ZT="ZG "_$ZL_":EVIEW^%L1FL"
 .O %RN:(readonly:rewind)
 .K ^S999($J) S MAC1="^TMPS111($J)",MAC2="^S999($J)" D ^%S1GC1
 .K ^TMPS111($J)
 .F I=1:1 U %RN R A Q:$ZEOF  S ^TMPS111($J,I)=A I $L(%LAB) D
 ..I $P(A," ")=$P(%LAB,"+") S %S2V("U")=I+$P(%LAB,"+",2)
 .C %RN U $P S $ZT="",%S2V("NOHB")=""
 .S %S2V("TXT1")=" "_%RN0_" . PRESS <ESC> TO EXIT "
 .D ^%S2VIEW
 .K ^TMPS111($J)
 .S MAC2="^TMPS111($J)",MAC1="^S999($J)" D ^%S1GC1
 .K ^S999($J)
EVIEW Q
 ;
ERG ;
 Q:'$G(U)  N %PR S %PR=$P($P($E(^TMPS111($J,U),1,8)," "),":") Q:'$L(%PR)
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%PR) D ^%L1C
 K ^S000($P)
 S %L1ER="",%FLI=1 X ^%ERG(2) K %L1ER
 K ^S000($P)
 Q
