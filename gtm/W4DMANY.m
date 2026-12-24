W4DMANY ; [ 25.11.26 13:24 ] [ 22.11.26 12:21 ] [ 19.11.26 12:10 ] 
 K (JB,%ARG,%REM) D ^W4IN
 Q:$G(%ARG("SHOW"))=0
 N TMPSCRARG S TMPSCRARG="^[$$^W3MAIN]TMPSCR(JB,""ARG"")"
 K @TMPSCRARG
 D ^%W1ARG
 ;
 S DT2=$$^%L1DC($G(%ARG("ADDAT")),3)
 S TIPPD=$S($$^W4TIPPD(DT2):1,$$TIPNO^W4TIPPD(DT2):-1,1:0)
 I $$^W4TIPCBU(DT2) S TIPPD=1
 S %SCRN=$S($$SUPER^W3PRM!$$NOMAM^W4PRM:"W4TOTS",$$MATB^W4PRM:"W4TOTMT",TIPPD=1:"W4TOT",TIPPD=-1:"W4TOTNO",1:"W4TOTT")
 ;
 S W4LKH=$$^W4LKH
 I W4LKH S %SCRN="W4TOTLKH"
 ;
P1 ;
 S DAT1=%ARG("MEDAT"),DAT2=%ARG("ADDAT")
 S DAT01=$$^%L1DC(DAT1,3),DAT02=$$^%L1DC(DAT2,3)
 D
 .N DAT S DAT=$$^%L1DC(DAT2,2)
 .S TIPPS=$$TIPPS^W4TOT("")
 ;
 K CAOUT,GFC
 D ^W4SUMZRO
 D 100^W4TOT
 ;
 F DATT=DAT01:1:DAT02 D DOT S DAT=$$^%L1DC(DATT,2) D
 .S GLBL=$$GLTOT^W4LKHSUM($G(DOCH),DAT) D 1011^W4TOT
 ;
 ;;S ^AA("W4DMANY","GFCQ")=GFCQ
 ;
 S CASHD=$$^W4SUMV(DAT01,DAT02)
 ;
 D G2V^W4SUMZRO
 K @$$^W4MAIN("VRMSUM")
 ;
 D 102^W4TOT
 S PDN=$J(SHUM+HB-HBZ,2,2)
 S HMK=$$^W4QHMK(DAT01,DAT02)
 ;
 S %ARG("PADDING")="0"
 K %L1SCPC
 ;
 S AV="",AVR="",AVD="",AVT=""
 I SSOAD,'$$SDMSL S AV=$J(SUMMSD+SUMAMSD/SSOAD,2,2)
 I SSOAD,$$SDMSL S AV=$J(SMHIRA/SSOAD,2,2)
 ;;S %L1SCPC(67)=AV ; -- 14/2/22 --> COMMENT
 ;
 S AHMAM=$$MAMD^W4L(DT2)
 S %L1SCPC(1)=$J(SMHIRA*100/(100+AHMAM),2,2)
 S %L1SCPC(81)=$J($G(CAOUT),2,2)
 S %L1SCPC(85)=$J($G(CAOUT)+CASHD,2,2)
 I $G(@$$^W4PRM@("CAOUT0")) S %L1SCPC(85)=$J(CASHD,2,2)
 ;
 S %L1SCPC(38)=$$^W4VT($$GFC^W4VT)
 ;
 I $G(@$$^W4PRM@("BITA")) S %L1SCPC(48)="miitqk"
 I $$MSL^W4PRM D
 .S %L1SCPC(71)="dcrqna"
 .S %L1SCPC(73)="migelyna"
 .S %L1SCPC(62)=$J(BITR,2,2)
 .S %L1SCPC(63)=$J(BITD+$G(BITT),2,2)
 ;
 I $$MSL^W4PRM,$$SDMSL,$$MSLSD^W4PRM D
 .S %L1SCPC(74)="dcrqna",%L1SCPC(77)=%L1SCPC(74)
 .S %L1SCPC(76)="migelyna",%L1SCPC(79)=%L1SCPC(76)
 .S %L1SCPC(64)=SOADR
 .S %L1SCPC(66)=SOADD+$G(SOADT)
 .S AVR="",AVD="",AVT=""
 .I SOADR S AVR=$J(SUMMSD+SUMAMSD+SUMTAW+SUMATAW/SOADR,2,2)
 .I SOADD!SOADT S AVD=$J(SUMMSL+SUMAMSL+SUMDLP+SUMADLP/(SOADD+$G(SOADT)),2,2)
 .S %L1SCPC(68)=AVR
 .S %L1SCPC(69)=AVD
 ;
 I $$MSL^W4PRM,$$SDMSL,'$$MSLSD^W4PRM D
 .S AVR="",AVD="",AVT=""
 .S %L1SCPC(77)="dcrqnl rvenn"
 .S %L1SCPC(79)="gelynl rvenn"
 .I SOADR S AVR=$J(SUMMSD+SUMAMSD+SUMTAW+SUMATAW/SOADR,2,2)
 .I SMSH S AVD=$J(SUMMSL+SUMAMSL+SUMDLP+SUMADLP/SMSH,2,2)
 .S %L1SCPC(68)=AVR
 .S %L1SCPC(69)=AVD
 ;
 D PC
 Q
 ;
 ;
PC ;
 K @$$^W4MAIN("TMPREP")
PC1 D PCPRM(%SCRN)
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
 ;
 I $D(S4B) D ^%W1FREPB(%SCRN) G KILL
 ;
 I $G(DOCH)="Z" D
 .D KOTZ(MEDAT,NZ)
 .M @$$^W4GL("Z")@(P1DZ,NZ)=@$$^W4MAIN("TMPREP")
 .N BIG S BIG="B" I $$^W4LKH S BIG="BL"
 .S @$$^W4GL("Z")@(P1DZ,NZ)=BIG
 ;
 I $G(DOCH)'="Z",%SCRN["W4TOT" D
 .S @$$^W4MAIN("TMPREP")@("KOT")=$$KOTTOT(MEDAT,ADDAT)
 ;
 D ^%W1FREP(%SCRN)
 ;
 D GIFTCARDREP
KILL ;
 Q
 ;
 ;
DOT ;
 W "<div style=""position:absolute;left:1px;top:1px""></div>",!
 Q
 ;
KOTZ(DAT,NZ) ;
 N DZ S DZ=$$^%L1DC(DAT,3)
 N TIME S TIME=$G(@$$^W4GL("Z")@(DZ,NZ,"TIME"))
 W "<table dir="""_$$^%W1DIR_""" style=""text-align:center;font-weight:bold"">",!
 W " <tr><td style=""font-size:14pt"">- Z -</td></tr>",!
 W " <tr><td>"_$$H2U^%L1FRM(DAT_" jix`zl mei zxibq g""ec")_"</td></tr>"
 W " <tr><td>"_$$H2U^%L1FRM(NZ_" ixeciq xtqn")_"</td></tr>",!
 I TIME D
 .W " <tr><td style=""font-weight:normal"">"_$$H2U^%L1FRM(TIME_" ixewn g""ec zwtd onf")_"</td></tr>",!
 W "</table>",!
 Q
 ;
KOTTOT(MEDAT,ADDAT) ;
 N A,FS S FS="style=""font-size:"_$$^W3FSZ(11)_""" "
 S A="<table dir="""_$$^%W1DIR_""" width=""80%"" "
 S A=A_"style=""text-align:center"">"
 S A=A_"<tr "_$$INV^%W1ALIGN_" >"
 S A=A_"<td style=""font-size:"_$$^W3FSZ(9)_";color:grey"">"
 S A=A_$$^%W1DICT("ISSUETIME",$ZD($H,"DD.MM.YY  24:60"))_"</td></tr>"
 ;
 I $G(DOCH)="" D
 .S A=A_" <tr><td colspan=""2"" align=""center"" style=""font-size:"_$$^W3FSZ(16)_""">"
 .S A=A_$$H2U^%L1FRM("melyz irvn` itl itqk g""ec")_"</td></tr>"
 ;
 I $G(DOCH)="X" D
 .S A=A_"<tr><td style=""font-size:14pt"">- X -</td></tr>"
 ;
 I $TR(MEDAT,",.","")'=$TR(ADDAT,",.","") D
 .S A=A_" <tr><td "_FS_">"_$$H2U^%L1FRM(MEDAT_" jix`zn ")_"</td>"
 .S A=A_"<td>"_$$H2U^%L1FRM(ADDAT_" jix`z cr")_"</td></tr>"
 ;
 I $TR(MEDAT,",.","")=$TR(ADDAT,",.","") D
 .S A=A_" <tr><td "_FS_">"_$$H2U^%L1FRM(MEDAT_" jix`zl ")_"</td></tr>"
 ;
 I $G(DOCH)="X" D
 .S A=A_"<tr><td>&nbsp;</td></tr>"
 ;
 S A=A_"</table>"
 I $G(%ARG("SHOW")) S A=A_"<tr><td><hr></td></tr>"
 Q A
 ;
 ;
PCPRM(%SCRN) ;
 N %NM,%NOM
 K @$$^W4GL("TMPREPB")
 D KILL^%W1PRM("CURSORT")
 ;
 N TMPSCRARG S TMPSCRARG="^[$$^W3MAIN]TMPSCR(JB,""ARG"")"
 I $D(@TMPSCRARG)>9 D
 .N %N S %N="" F  S %N=$O(@TMPSCRARG@(%N)) Q:%N=""  D
 ..I %N'?1U.E Q
 ..S @%N=$G(@TMPSCRARG@(%N))
 ;
 S %NM="" F  S %NM=$O(@$$^W4SCR@(%SCRN,"P","NAME",%NM)) Q:%NM=""  D
 .S %NOM=$G(^(%NM))
 .N %VL,%PRM,%TYP
 .S %VL=$G(@%NM)
 .S %PRM=$G(@$$^W4SCR@(%SCRN,"P",%NOM,"CRD"))
 .S %TYP=$P(%PRM,",",3)
 .I %TYP="N" S %VL=$J(%VL,$P(%PRM,",",5),$P(%PRM,",",5))
 .S @$$^W4MAIN("TMPREP")@("P",%NOM)=%VL
 .S @$$^W4MAIN("TMPREP")@("P",%NOM,"TYP")=%TYP
 ;
 I $D(%L1SCPC) D
 .N %N S %N="" F  S %N=$O(%L1SCPC(%N)) Q:%N=""  D
 ..S @$$^W4MAIN("TMPREP")@("P",%N)=$G(%L1SCPC(%N))
 ;
 Q
 ;
INIT ;
 D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))
 D PUT^%W1PRM("CSRPRINT","W4DMANYC")
 D PUT^%W1PRM("MANYREPS",1)
 Q
 ;
SDMSL(STAM) ;
 Q $$SDMSL^W4PRM 
 ;
 ; 
GIFTCARDREP ; 
 N GLBL 
 ; 
 Q:$D(GFC("GFCA"))<10
 ; 
 W "<p style=""page-break-before:always""></p>",!
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",! 
 W $$^%W1DICT("GIFTCARDREP") 
 W "<p></p>",! 
 W "<table style=""border-top:1px solid black"" >",!
  N N1 S N1=50 F  S N1=$O(GFC("GFCA",N1)) Q:N1=""  D 
  .W "<tr>"
  . W "<td>"_$$H2U^%L1FRM($G(@$$^W4GL("W4SLK")@(N1)))_"<td>"
  . W "<td>"_$G(GFC("GFCA#",N1))_"<td>"
  . W "<td>"_$J($G(GFC("GFCA",N1)),2,2)_"<td>"
  .W "</tr>",! 
 W "</table>",! 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
