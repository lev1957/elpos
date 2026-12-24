W4TOTLKH ; [ 15.01.11 20:31 ] [ 29.05.10 20:54 ] [ 23.05.10 18:13 ]
 K (JB,%ARG,%REM) D ^W4IN
 Q:$G(%ARG("SHOW"))=0
 S %SCRN="W4TOTLKH"
P1 ;
 S DAT1=%ARG("MEDAT"),DAT2=%ARG("ADDAT")
 S DAT01=$$^%L1DC(DAT1,3),DAT02=$$^%L1DC(DAT2,3)
 D 100^W4TOT
 S (CASHD,SMP)=0
 ;
 F DATT=DAT01:1:DAT02 D DOT S DAT=$$^%L1DC(DATT,2) D ^W4LKHSUM(DAT)
 ;
 F DATT=DAT01:1:DAT02 D DOT S DAT=$$^%L1DC(DATT,2) D 101^W4TOT
 ;
 S CASHD=$$^W4SUMV(DAT01,DAT02)
 ;
 D 102^W4TOT
 ;
 D PC
 Q
 ;
PC ;
 K @$$^W4MAIN("TMPREP")
PC1 N %NM,%NOM
 S %NM="" F  S %NM=$O(@$$^W4SCR@(%SCRN,"P","NAME",%NM)) Q:%NM=""  D
 .S %NOM=$G(^(%NM))
 .N %VL,%PRM,%TYP
 .S %VL=$G(@%NM)
 .S %PRM=$G(@$$^W4SCR@(%SCRN,"P",%NOM,"CRD"))
 .S %TYP=$P(%PRM,",",3)
 .I %TYP="N" S %VL=$J(%VL,$P(%PRM,",",4),$P(%PRM,",",5))
 .S @$$^W4MAIN("TMPREP")@("P",%NOM)=%VL
 .S @$$^W4MAIN("TMPREP")@("P",%NOM,"TYP")=%TYP
 ;
 I $D(%L1SCPC) D
 .N %N S %N="" F  S %N=$O(%L1SCPC(%N)) Q:%N=""  D
 ..S @$$^W4MAIN("TMPREP")@("P",%N)=$G(%L1SCPC(%N))
 ;
PC2 K @$$^W4MAIN("TMPREP")@("GTR")
 I $D(@$$^W4REPSCR@(%SCRN,"GTR"))#2 D
 .S @$$^W4MAIN("TMPREP")@("GTR")=@$$^W4REPSCR@(%SCRN,"GTR")
 K @$$^W4MAIN("TMPREP")@("GTD")
 I $D(@$$^W4REPSCR@(%SCRN,"GTD"))>9 D
 .M @$$^W4MAIN("TMPREP")@("GTD")=@$$^W4REPSCR@(%SCRN,"GTD")
 ;
 D ^%W1FREP(%SCRN)
 ;
KILL ;;K @$$^W4MAIN("TMPREP")
 Q
 ;
DOT ;
 W "<div style=""position:absolute;left:1px;top:1px""></div>",!
 Q
