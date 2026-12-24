%L1TABL ; [ 15.03.19 12:39 ] [ 04.03.14 20:36 ] [ 07.02.14 18:26 ] 
 K  K ^TEMP0($P) D ^%L1C
 N %ECHO,$ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":^%ET"
TV S %SCRN="TABL" S %SC("A")=""
 D ^%L1SC
 D IS2^%L1GET I 'YES G END
 S ^TEMP0($P,"RZD")=RZD
 S T=$T(GLOB+1) F I=2:1:$L(T,";")-1 I $P(T,";",I)?1U.E S $P(^TEMP0($P),"\",I-1)=$G(@$P(T,";",I))
 K ^TABLs(GLOB) S PRT=$P
 S MAC1="^TEMP0(PRT)",MAC2="^TABLs(GLOB)" D ^%S1GC1
END K ^TEMP0($P)
 Q
 ;
ER S %SAY=" d ` i b y "
 W *7 X %XMSGV Q
 ;
I N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,GLOB,%SCSFIN,STRING) D ^%L1C
 S TB=^TABLs(GLOB) S NSNAME=$P(TB,"\"),FILE(1)=$P(TB,"\",3),FILE(2)=$P(TB,"\",5),FILE("Z")=$P(TB,"\",2)
 S RZD=^TABLs(GLOB,"RZD"),FILE="^"_GLOB K %MBS
 S %MBS("PAR",1)=" ;"_$P(TB,"\",4)_";7,50;"_$P(TB,"\",5)_";H;"
 F I=1:1 Q:'$D(^TABLs(GLOB,I))  S TB=^(I) I TB'?.P D
 .S DL=$P(TB,"\",2),SG=$P(TB,"\",3)
 .S DL=$TR(DL,".",",")
 .S %MBS("PAR",I+1)=" ;"_$P(TB,"\")_";"_(7+I)_",50;"_DL_";"
 .S %MBS("PAR",I+1)=%MBS("PAR",I+1)_$S(SG="N":"E",1:SG)_";"
 .S %MBS("PAR",I+1)=%MBS("PAR",I+1)_$S($D(^TABLs(GLOB,I,"S")):^("S"),SG="N":"1234567890-.+",SG="B":"kl10",1:"")
 ;
 S %L1SCS="",%SCSFIN=0 F  D I^%L1SCS Q:%SCSFIN
 K %L1SCS
E3 S %GET="<99> - "_NSNAME_" qitcdl" D N^%L1GET Q:%S'=99
 K %MBP S %MBP("D",1)=FILE(1) S %MBP("RZD")=RZD
 S %MBP("Z",1)="oezp cew"
 S %GET="3 - zqtcn , 0 - jqn++23,70,H#3++1,E,I" D N^%L1GET Q:$G(%TO)="END"!(%S="")  S %UNIT=%S
 D I^%L1SCSP U 0 S %GET="<ENTER> ugl" D N^%L1GET
 Q
 ;
GLOB Q:'($D(^TABLs(GLOB))#2)
 ;SHTBL;ZKEY;LKEY;NAME;LNAME;;SUGK;SUGN;VLD;
 K ^TEMP0($P) S MAC1="^TABLs(GLOB)",MAC2="^TEMP0($P)" D ^%S1GC1
 S T=$T(GLOB+1)
 F I=2:1:$L(T,";")-1 I $P(T,";",I)?1U.E S @$P(T,";",I)=$P(^TEMP0($P),"\",I-1)
 S RZD=^TEMP0($P,"RZD")
 D VA^%L1SC
 D VG^%L1SC
 Q
 ;
TYP1 ;
 I %S'="E",%S'="H",%S'="N",%S'="D",%S'="T",%S'="B",%S'="CB",%S'="CF",%S'="DY" S %SC("ST")=1
 Q
 
 
 
 
