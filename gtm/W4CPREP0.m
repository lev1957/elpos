W4CPREP ; [ 08.10.20 12:57 ] [ 17.03.17 12:58 ] [ 16.03.17 22:13 ] 
 N (JB,%ARG,%REM)
 D ^W4IN
 D ^%W1ARG I '$G(DAT1),'$G(DAT2) Q
 S D1=$$^%L1DC(DAT1,3)
 S D2=$$^%L1DC(DAT2,3)
 D FRM
 S %SCRN="W4CPREP"
 D PC1^W4DMANY
 Q
 ;
 ;
FRM ;
 K @$$^W4MAIN("VRM")
 S GL=$$^W4MAIN("TMPREP")
 K @GL
 ;
 N II S I=0
 S (SSUM,SHNC,SSAH)=0
 ;
 F DT=D1:1:D2 D
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  I $D(@$$^W4ORD@(HZ,"CPN")) D
 ..I $L($$NMB^W4HZMST(HZ))>3,VT=1 Q
 ..I $L($$NMB^W4HZMST(HZ))<4,VT=2 Q
 ..S NTB="" F  S NTB=$O(@$$^W4ORD@(HZ,"CPN",NTB)) Q:NTB=""  D
 ...S CARD=$G(^(NTB,"CARD")) Q:CARD=""
 ...S ASM=$G(^("TRID"))
 ...S SUM=$G(^("SUM"))
 ...S HNC=$G(^("DISC"))
 ...I CARD["=" S CARD=$P(CARD,"=")
 ...S ST=$ZD(DT,"DD.MM.YY")_"\"_HZ_"\"_$E(CARD,1,16)_"\"_ASM
 ...S ST=ST_"\"_$J(SUM+HNC,2,2)_"\"_$J(HNC,2,2)_"\"_$J(SUM,2,2)
 ...S SSAH=SSAH+SUM
 ...S SHNC=SHNC+HNC
 ...S SSUM=SSUM+SUM+HNC
 ...S I=I+1,@GL@("G",I)=ST
 ;
 Q
 ;
TR ;
 N A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N HZ S HZ=$P(A,"\",2)
 W " style=""cursor:pointer"" onClick=""ShowOrd('"_HZ_"')"" "
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
