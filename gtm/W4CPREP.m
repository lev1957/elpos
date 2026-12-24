W4CPREP ; [ 11.10.20 11:40 ] [ 09.10.20 08:54 ] [ 08.10.20 12:57 ] 
 N (JB,%ARG,%REM)
 D ^W4IN
 D ^%W1ARG I '$G(DAT1),'$G(DAT2) Q
 S D1=$$^%L1DC(DAT1,3)
 S D2=$$^%L1DC(DAT2,3)
 S GLS4B=$$^W4MAIN("S4B")
 D FRM
 S %SCRN="W4CPREP"
 S S4B=""
 D PC^W4DMANY
 Q
 ;
 ;
FRM ;
 K @$$^W4MAIN("VRM")
 S GL=$$^W4MAIN("TMPREP")
 K @GL
  ;
 N DT,HZ,I,II,IND,A,SUM,ST,TBLKH
 S I=0
 S (SUMHZ,SSUM,SHNHM,SHNHTB,SSUMCR)=0
 ;
 S CPLKH=$$^W4CPLKH
 ;
 F DT=D1:1:D2 D
 .S (DHZ,DSUM,DHNHM,DHNHTB,DSUMCR)=0
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  D
 ..I $$HZM^W4MSL(HZ),VT=1 Q
 ..I $$HZM^W4MSD(HZ),VT=2 Q
 ..S INDCP=0
 ..S IND="" F  S IND=$O(@$$^W4ORD@(HZ,"CB","ASR",IND)) Q:IND=""  D
 ...S A=$G(^(IND))
 ...I $P(A,"*")'=CPLKH,$P(A,"*",6)'=CPLKH Q
 ...S SUM=$P(A,"*",4),INDCP=INDCP+1
 ...D
 ....I $D(@$$^W4ORD@(HZ,"CPN")),$$CPCARD(HZ,INDCP) Q
 ....S ST=$ZD(DT,"DD.MM.YY")_"\"_HZ_"\\\"_$J(SUM,2,2)_"\\"_$J(SUM,2,2)
 ...S SSUM=SSUM+SUM
 ...S DSUM=DSUM+SUM
 ...S I=I+1,@GLS4B@(I)=ST
 .
 .S ST=$ZD(DT,"DD.MM.YY")_"\\\\"_$J(DSUM+DHNHM,2,2)_"\"_$J(DHNHM,2,2)_"\"_$J(DSUM,2,2)
 .S I=I+1,@GLS4B@(I)=ST,@GLS4B@(I,"B")=""
 ;
 S SUM4B=$$BG^W4MAIN("S4B")_"99999)"
 S @SUM4B="\\\\"_$J(SSUM+SHNHM,2,2)_"\"_$J(SHNHM,2,2)_"\"_$J(SSUM,2,2)
 Q
 ;
 ;
CPCARD(HZ,NOMCP) ;
 N OK,NCP,K S OK=0,K=0
 S NCP="" F  S NCP=$O(@$$^W4ORD@(HZ,"CPN",NCP)) Q:NCP=""  S K=K+1 I K=NOMCP S OK=1 Q
 I 'NCP Q 0
 I 'OK Q 0
 I '$D(@$$^W4ORD@(HZ,"CPN",NCP)) Q 0
 ;
 N CARD,ASM,SUM,HNC,ST
 S CARD=$G(^(NCP,"CARD")) Q:CARD=""
 S ASM=$G(^("TRID"))
 S SUM=$G(^("SUM"))
 S HNC=$G(^("DISC"))
 I CARD["=" S CARD=$P(CARD,"=")
 ;
 S ST=$ZD(DT,"DD.MM.YY")_"\"_HZ_"\"_$E(CARD,1,16)_"\"_ASM
 S ST=ST_"\"_$J(SUM+HNC,2,2)_"\"_$J(HNC,2,2)_"\"_$J(SUM,2,2)
 ;
 S SSAH=SSAH+SUM
 S SHNC=SHNC+HNC
 S SSUM=SSUM+SUM+HNC
 ;
 S DSAH=DSAH+SUM
 S DHNC=DHNC+HNC
 S DSUM=DSUM+SUM+HNC
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
