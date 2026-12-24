WMPREP ; [ 15.10.15 14:05 ] [ 24.08.15 03:06 ] [ 05.08.14 17:30 ]
 N (JB,%ARG,%REM)
 D FRM
 S %SCRN="WMPREP"
 S S4B=""
 D PC^W4DMANY
 Q
 ;
FRM ;
 N (JB,%ARG,%REM) D ^W4IN
 D ^W4IN
 D ^%W1ARG I '$G(DAT1),'$G(DAT2) Q
 S D1=$$^%L1DC(DAT1,3)
 S D2=$$^%L1DC(DAT2,3)
 S GLS4B=$$^W4MAIN("S4B")
 ;
 N II S I=0
 S (SSUM,SSUM0,SHNH,SHNHMPP)=0
 F DT=D1:1:D2 D
 .S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  I $D(@$$^W4ORD@(HZ,"MP")) D
 ..S NMP="" F  S NMP=$O(@$$^W4ORD@(HZ,"MP","PAY",NMP)) Q:NMP=""  D
 ...S CARD=$G(@$$^W4HZMP(HZ,NMP,"CARD"))
 ...S ASM=$G(@$$^W4HZMP(HZ,NMP,"ASM"))
 ...S SUM=$G(@$$^W4HZMP(HZ,NMP,"SHUL"))
 ...S HNH=$G(@$$^W4HZMP(HZ,NMP,"HNH"))
 ...S HNHMPP=$G(@$$^W4HZMP(HZ,NMP,"HNHMPP"))
 ...S COMP=$G(@$$^W4HZMP(HZ,NMP,"COP"))
 ...S LKH=$G(@$$^W4HZMP(HZ,NMP,"LKH"))
 ...S LKH1=$G(@$$^W4HZMP(HZ,NMP,"LKH1"))
 ...S CRED=$G(@$$^W4HZMP(HZ,NMP,"CRED"))
 ...I VT=1,CRED Q
 ...I VT=2,'CRED Q
 ...S CRED1="libx" I CRED S CRED1="dtwd"
 ...I CARD["=" S CARD=$P(CARD,"=")
 ...S ST=$ZD(DT,"DD.MM.YY")_"\"_HZ_"\"_LKH_"\"_LKH1_"\"_CARD_"\"_ASM
 ...S ST=ST_"\"_$J(SUM+HNH+HNHMPP,2,2)_"\"_$J(HNH,2,2)_"\"_$J(HNHMPP,2,2)_"\"_$J(SUM,2,2)_"\"_CRED1
 ...S SSUM0=SSUM0+SUM+HNH+HNHMPP
 ...S SSUM=SSUM+SUM
 ...S SHNH=SHNH+HNH
 ...S SHNHMPP=SHNHMPP+HNHMPP
 ...S I=I+1,@GLS4B@(I)=ST
 ;
 S SQN=I
 ;
 S SUM4B=$$BG^W4MAIN("S4B")_"99999)"
 S @SUM4B="\\\\\"_SQN_"\"_$J(SSUM0,2,2)_"\"_$J(SHNH,2,2)_"\"_$J(SHNHMPP,2,2)
 S @SUM4B=@SUM4B_"\"_$J(SSUM,2,2)
 Q
 ;
HZGPC ;
 D
 .N (JB,SGR) D ^W4IN
 .D ^%L1TS
 .S HZ=$P(^S4B($P,%ST),"\",2) Q:'HZ
 .S ASM=$P(^S4B($P,%ST),"\",4) Q:'ASM
 .K @$$^W4MAIN("TMPS111")
 .S OK=0
 .S N="" F  S N=$O(@$$^W4ORD@(HZ,"MP","PAY",N)) Q:N=""  I $G(@$$^W4HZMP(HZ,N,"ASM"))=ASM D
 ..F I=1:1 Q:'$D(@$$^W4ORD@(HZ,"MP","PAY",N,"PC",I))  D
 ...S ST=$G(^(I))
 ...S ST=$TR(ST,TSS,TS0)
 ...S ST=$TR(ST,$C(27,8,10,33,40),"")
 ...S ST=$$CLST^%L1FRM(ST)
 ...S SH=$O(@$$^W4MAIN("TMPS111")@(999999),-1)+1
 ...S @$$^W4MAIN("TMPS111")@(SH)=ST
 Q
 ;
TMPREP(STAM) ;
 Q $$^W4MAIN("TMPREP")
