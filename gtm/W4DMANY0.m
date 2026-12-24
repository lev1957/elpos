W4DMANY ; [ 15.01.13 02:58 ] [ 13.01.13 16:12 ] [ 30.04.12 19:02 ]
 K (JB,%ARG,%REM) D ^W4IN
 Q:$G(%ARG("SHOW"))=0
 D ^%W1ARG
 S %SCRN=$S($G(@$$^W4PL@("MATB")):"W4TOTMT",1:"W4TOT")
 ;
 S W4LKH=$$^W4LKH
 I W4LKH S %SCRN="W4TOTLKH"
 ;
P1 ;
 S TIPPS=$$TIPPS^W4TOT("")
 S DAT1=%ARG("MEDAT"),DAT2=%ARG("ADDAT")
 S DAT01=$$^%L1DC(DAT1,3),DAT02=$$^%L1DC(DAT2,3)
 D 100^W4TOT
 K SUMMTB
 S (SUMMSD,SUMMSL,SUMDLP,SUMAMSD,SUMAMSL,SUMADLP,SSOAD,SMSH,TIP1,HAVT,CASHD,SMP,SUMTAW,SUMATAW,STAW)=0
 ;
 F DATT=DAT01:1:DAT02 D DOT S DAT=$$^%L1DC(DATT,2) D
 .D ^W4SUM
 ;
 F DATT=DAT01:1:DAT02 D DOT S DAT=$$^%L1DC(DATT,2) D
 .S GLBL=$$GLTOT^W4LKHSUM($G(DOCH),DAT) D 1011^W4TOT
 ;
 S CASHD=$$^W4SUMV(DAT01,DAT02)
 ;
 D 102^W4TOT
 S PDN=$J(SHUM+HB-HBZ,2,2)
 ;
 D PC
 Q
 ;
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
 ;
 I $D(@$$^W4REPSCR@(%SCRN,"GTR"))#2 D
 .S @$$^W4MAIN("TMPREP")@("GTR")=@$$^W4REPSCR@(%SCRN,"GTR")
 ;
 K @$$^W4MAIN("TMPREP")@("GTD")
 ;
 I $D(@$$^W4REPSCR@(%SCRN,"GTD"))>9 D
 .M @$$^W4MAIN("TMPREP")@("GTD")=@$$^W4REPSCR@(%SCRN,"GTD")
 ;
 ;;W "<span style=""font-size:16pt"">"_$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))_"</span><br>",!
 ;;W "<hr>",!
 ;
 ;
 I $D(S4B) D ^%W1FREPB(%SCRN) G KILL
 ;
 I $G(DOCH)="Z" D
 .D KOTZ(MEDAT,NZ)
 .M @$$^W4GL("Z")@(P1DZ,NZ)=@$$^W4MAIN("TMPREP")
 .N BIG S BIG="B" I $$^W4LKH S BIG="BL"
 .S @$$^W4GL("Z")@(P1DZ,NZ)=BIG
 ;
 I $G(DOCH)'="Z",%SCRN["W4TOT" D KOTTOT(MEDAT,ADDAT)
 ;
 D ^%W1FREP(%SCRN)
 ;
KILL ;;K @$$^W4MAIN("TMPREP")
 Q
 ;
DOT ;
 W "<div style=""position:absolute;left:1px;top:1px""></div>",!
 Q
 ;
KOTZ(DAT,NZ) ;
 W "<table dir="""_$$^%W1DIR_""" style=""text-align:center;font-weight:bold"">",!
 W " <tr><td style=""font-size:14pt"">- Z -</td></tr>",!
 W " <tr><td>"_$$H2U^%L1FRM(DAT_" jix`zl mei zxibq g""ec")_"</td></tr>"
 W " <tr><td>"_$$H2U^%L1FRM(NZ_" ixeciq xtqn")_"</td></tr>",!
 W "</table>",!
 Q
 ;
KOTTOT(MEDAT,ADDAT) ;
 W "<table dir="""_$$^%W1DIR_""" width=""50%"" style=""text-align:center;font-weight:bold"">",!
 W " <tr><td>"_$$H2U^%L1FRM(MEDAT_" jix`zn ")_"</td><td>"_$$H2U^%L1FRM(ADDAT_" jix`z cr")_"</td></tr>",!
 W "</table>",!
 Q
