W4LEVDM ;----- MASKORET HODSHI                                                                                  [ 06.04.22 14:36 ] [ 02.11.14 09:59 ] [ 06.12.13 20:12 ] 
BG N (JB,%ARG,%REM)
 S YYMM=$G(%ARG("YYMM"))
 I 'YYMM Q
GET S DAT1=YYMM_"01" K NEW
 S YY=$E(YYMM,1,2)
 S MM=$E(YYMM,3,4)
 S DAT2=YYMM_$$DD(YY,MM)
 ;
 D TEMP K @TEMP
 D S4B K @S4B
 D VRM K @VRM
 D LEVDM
 ;
 S (SUMS,SUMMSC,SUMCH,SUMMH,SUMAV,SUMML,SUMHF,SUMBON,SUMMKD,SUMSHON,SUMPENS,SLR)=0
 ;
 I $D(@LEVDM@(YYMM)) D  G FRMS4B
 .N I,N K @S4B
 .S N="",I=0 F  S N=$O(@LEVDM@(YYMM,N)) Q:N=""  D
 ..S A=$G(^(N)),OVED=N
 ..;         1     2     3   4   5   6    7     8   9    10  11  12    13   14
 ..S FROM=$$STDM
 ..S TO=$$STVW
 ..I $$^W4MNTR=1 D
 ...S FROM="OVED1\SHAOT\YAMIM\ZP\MHL\SHAOT1\SHAOT2\BON\MKDM\SHON\SAH\SHUL\PRAON\PENS"
 ...S TO="OVED1\SHAOT\SHAOT1\SHAOT2\YAMIM\ZP\MHL\BON\MKDM\SHON\PENS\SAH\SHUL\PRAON"
 ..D SET^%L1FRM(A,FROM,"\",ST,TO,"\")
 ..S I=I+1,@S4B@(I)=OVED_"\"_ST
 ..D PRS^%L1FRM(ST,"OVED"_"\"_TO,"\")
 ..
 ..S SUMS=SUMS+SHAOT
 ..S SUMMSC=SUMMSC+ZP
 ..S SUMMH=SUMMH+MHL
 ..S SUMAV=SUMAV+YAMIM
 ..I '($$^W4MNTR=1) D
 ...S SUMML=SUMML+MIL
 ...S SUMHF=SUMHF+HOFESH
 ..I $$^W4MNTR=1 D
 ...S SUMML=SUMML+SHAOT1
 ...S SUMHF=SUMHF+SHAOT2
 ..S SUMBON=SUMBON+BON
 ..S SUMMKD=SUMMKD+MKDM
 ..S SUMSHON=SUMSHON+SHON
 ..S SUMPENS=SUMPENS+PENS
 ..S SLR=SLR+SAH
 ..S SUMCH=SUMCH+SHUL
 ;
 ;
 I '$D(@LEVDM@(YYMM)) D
 .S FLSLR=1
 .S MESUG="",ADSUG=999
 .S STRING1="",STRING2=99999
 .K @VRM
 .N LEVDM S LEVDM="" D GET1^W4CLKTOT
 .;
 .S SUMSHON=0,SUMMSC=0
 .;
 .I $$^W4MNTR D
 ..S SUMS=SSUM0,SUMML=SSUM1,SUMHF=SSUM2
 .
 .K @S4B S II=0 F I=1:1 Q:'$D(@TEMP@(I))  D
 ..S T=$G(^(I))
 ..N NMB S NMB=$P(T,"\") Q:'NMB
 ..
 ..I '$$^W4MNTR D
 ...S T=$P(T,"\",1,4)_"\\"_$P(T,"\",5,9)_"\\"_$P(T,"\",10)_"\"
 ...D SHON(NMB) S SUMSHON=SUMSHON+SHON
 ...S $P(T,"\",11)=SHON
 ...S $P(T,"\",5)=$P(T,"\",12)-$P(T,"\",11)+$P(T,"\",10)-$P(T,"\",9)-$P(T,"\",8)-$P(T,"\",7)-$P(T,"\",6)
 ...S $P(T,"\",15)=0
 ...I NMB,$$SROK(NMB),$$AHPENS(NMB) S $P(T,"\",15)=($P(T,"\",5)+$P(T,"\",9))*$$AHPENS(NMB)*.01
 ...S $P(T,"\",12)=$P(T,"\",12)-$P(T,"\",15)
 ...S SUMMSC=SUMMSC+$P(T,"\",5)
 ...N OK S OK=0 F J=3:1:15 S:J>9 $P(T,"\",J)=$J($P(T,"\",J),1,1) I $P(T,"\",J) S OK=1
 ...Q:'OK
 ...S II=II+1,@S4B@(II)=$P(T,"\",1,11)_"\"_$P(T,"\",15)_"\"_$P(T,"\",12)
 ..
 ..I $$^W4MNTR D
 ...N ST
 ...S ST=$P(T,"\",1,6)_"\\"_$P(T,"\",7,8)_"\"_$P(T,"\",9)
 ...S ST=ST_"\\"_$P(T,"\",10)_"\"
 ...D SHON(NMB) S SUMSHON=SUMSHON+SHON
 ...S $P(ST,"\",11)=SHON
 ...S T=ST
 ...S $P(T,"\",7)=$P(T,"\",12)-$P(T,"\",11)+$P(T,"\",10)-$P(T,"\",9)-$P(T,"\",8)
 ...S $P(T,"\",15)=0
 ...I NMB,$$SROK(NMB),$$AHPENS(NMB) S $P(T,"\",15)=$P(T,"\",9)*$$AHPENS(NMB)*.01
 ...S $P(T,"\",12)=$P(T,"\",12)-$P(T,"\",15)
 ...S SUMMSC=SUMMSC+$P(T,"\",7)
 ...N OK S OK=0 F J=3:1:15 I $P(T,"\",J) S OK=1
 ...Q:'OK
 ...S II=II+1,@S4B@(II)=$P(T,"\",1,11)_"\"_$P(T,"\",15)_"\"_$P(T,"\",12)
 ;
FRMS4B ;
 K %S4B N I
 S %S4B("TXT")=" "_MM_" ycegl zxekyn g""ec "
 S %S4B("FIX")=2,%S4B("LEFT")=4
 S %S4B("TXT1")=" <=> d`ivi, <F10> oein , <F9> dbvd , <HOME> dpini sc, <END> dl`ny sc " ;-- LEMATA
 S %S4B("VGR1")=4,%S4B("NOEXP")="",%S4B("INV")=""
 S %S4B("LINE1")=""
 S %S4B("NGR1")=20
 S %S4B("RG",2)="H"
 ;
 I '$$^W4MNTR D
 .;                      3         4            5                  6                 7                 8
 .S @S4B@(99999)="\\"_SUMS_"\"_SUMAV_"\"_$J(SUMMSC,1,1)_"\"_$J(SUMMH,1,1)_"\"_$J(SUMML,1,1)_"\"_$J(SUMHF,1,1)
 .;                                        9                  10                  11                 12                   13
 .S @S4B@(99999)=@S4B@(99999)_"\"_$J(SUMBON,1,1)_"\"_$J(SUMMKD,1,1)_"\"_$J(SUMSHON,1,1)_"\"_$J(SUMPENS,1,1)_"\"_$J(SLR,1,1)
 .;                  15         14          13          12     11        10        9         8       7      6       5        4      3              2             1
 .S %S4B("PRM")="|  oerxtl |  wiy mekq |melyzl k""dq| diqpt | zepey |(-)dncwn|  qepea  |  yteg  |mi`elin|  dlgn  |dcear xky|mini|  zery  |     caer my     |caer 'qn|"
 ;
 ;
 I $$^W4MNTR D
 .;                          3                 4                 5                 6                  7                 8
 .S @S4B@(99999)="\\"_$J(SUMS,1,1)_"\"_$J(SUMML,1,1)_"\"_$J(SUMHF,1,1)_"\"_$J(SUMAV,1,0)_"\"_$J(SUMMSC,1,1)_"\"_$J(SUMMH,1,0)
 .;                                        9                 10                  11                 12                  13
 .S @S4B@(99999)=@S4B@(99999)_"\"_$J(SUMBON,1,1)_"\"_$J(SUMMKD,1,1)_"\"_$J(SUMSHON,1,1)_"\"_$J(SUMPENS,1,1)_"\"_$J(SLR,1,1)
 .;                  15         14          13          12     11        10        9      8       7     6     5          4      3             2             1
 .S %S4B("PRM")="|  oerxtl |  wiy mekq |melyzl k""dq| diqpt | zepey |(-)dncwn|  qepea  |dlgn|dcear xky|mini|2'qep 'y|1'qep 'y|zelibx 'y|     caer my     |caer 'qn|"
 Q
 ;
 ;
SAVE(YYMM) ;
 N (JB,%ARG,%REM,YYMM)
 D LEVDM,VRM
 F I=1:1 Q:'$D(@S4B@(I))  D
 .N A S A=$G(^(I))
 .S OV=$P(A,"\") Q:'OV
 .M @LEVDM@(YYMM,OV,"S")=@VRM@(OV)
 .
 .S FROM="OV\"_$$STVW
 .S TO=$$STDM
 .D SET^%L1FRM(A,FROM,"\",ST,TO,"\")
 .S @LEVDM@(YYMM,OV)=ST
 ;
 S @LEVDM@(YYMM)=$H
 Q
 ;
 ;
PCCHECK(PRAON) ;
 N (JB,%ARG,%REM,PRAON)
 F I=1:1 Q:'$D(@S4B@(I))  S A=$G(^(I)) D
 .S OV=$P(A,"\") Q:'OV  I OV<ME!(OV>AD) Q
 .S SUM=$P(A,"\",13) Q:SUM'>0
 .S CH=$P(A,"\",14) Q:CH
 .S PENS=$P(A,"\",12)
 .D ^W4CHECK(SUM,OV,PRAON)
 .S $P(@LEVDM@(YYMM,OV),"\",11)=SUM
 .S $P(@LEVDM@(YYMM,OV),"\",12)=CH
 .S $P(@LEVDM@(YYMM,OV),"\",13)=$$^%L1DC(PRAON,".")
 .S $P(@LEVDM@(YYMM,OV),"\",14)=$P(A,"\",12)
 Q
 ;
 ;
DD(YY,MM) S MM=+MM
 I MM=1!(MM=3)!(MM=5)!(MM=7)!(MM=8)!(MM=10)!(MM=12) Q 31
 I MM=4!(MM=6)!(MM=9)!(MM=11) Q 30
 I MM=2 Q $S(YY#4:28,1:29)
 Q 0
 ;
SHON(STRING) ;
 D FILE
 S SHON=0
 F DAT=DAT1:1:DAT2 D
 .S SHON=SHON+$G(@FILE@(STRING,DAT,"SHON","TSHL"))
 Q
 ;
 ;
SROK(NMB) ;
 D GLNAME
 I '$G(NMB) Q 0
 N DT S DT=$G(@GLNAME@(NMB,5)) I 'DT Q 0
 S DT=$$^%L1DC(DT,3)
 I $H-DT<180 Q 0
 Q 1
 ;
AHPENS(NMB) ;
 D GLNAME
 I '$G(NMB) Q 0
 Q $J($G(@GLNAME@(NMB,20)),2,2)
 ;
GLNAME S GLNAME=$$^W4GNAME
 Q
 ;
FILE S FILE=$$^W4GL("FILE")
 Q
 ;
LEVDM S LEVDM=$$^W4GL("LEVDM")
 Q
 ;
VRM S VRM=$$^W4MAIN("VRM")
 Q
 ;
S4B ;
 S S4B=$$^W4MAIN("S4B")
 Q
 ;
TEMP S TEMP=$$^W4MAIN("TEMP")
 Q
 ;
STDM(STAM) ;
 N ST
 ;       1    2      3   4   5   6   7      8  9     10   11  12   13    14
 S ST="OVED1\SHAOT\YAMIM\ZP\MHL\MIL\HOFESH\BON\MKDM\SHON\SAH\SHUL\PRAON\PENS"
 I $$^W4MNTR D
 .S ST="OVED1\SHAOT\YAMIM\ZP\MHL\SHAOT1\SHAOT2\BON\MKDM\SHON\SAH\SHUL\PRAON\PENS"
 Q ST
 ;
 ;
STVW(STAM) ;
 N ST
 ;       2     3     4   5  6   7     8     9   10   11   12  13  14    15
 S ST="OVED1\SHAOT\YAMIM\ZP\MHL\MIL\HOFESH\BON\MKDM\SHON\PENS\SAH\SHUL\PRAON"
 I $$^W4MNTR D
 .S ST="OVED1\SHAOT\SHAOT1\SHAOT2\YAMIM\ZP\MHL\BON\MKDM\SHON\PENS\SAH\SHUL\PRAON"
 Q ST
 
