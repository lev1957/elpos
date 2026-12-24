WLMGETVL(RKV,STANS) ; [ 17.06.26 11:01 ] [ 28.09.25 06:18 ] [ 24.09.25 06:12 ] 
 N (JB,%ARG,%REM,RKV,STANS)
 I $G(STANS)="" Q ""
 S DLM=$$DLM,OTB=""
 S RKV=$$SPA^%L1FRM(RKV)
 S OTB="",OK=0
 ;
 F I=1:1:$L(STANS,DLM) D  Q:OK
 .N COUPL,VL
 .S COUPL=$P(STANS,DLM,I)
 .S NM=$$SPA^%L1FRM($P(COUPLE,"="))
 .S VL=$P(COUPL,"=",2)
 .S VL=$$CLR(VL)
 .I NM=RKV S OTB=$$SPA^%L1FRM(VL),OK=1
 Q OTB
 ;
CLR(VL) ;
 S VL=$$SPA^%L1FRM(VL)
 I VL[$C(9) S VL=$P(VL,$C(9))
 I VL[$C(10) S VL=$P(VL,$C(10))
 I VL[$C(13) S VL=$P(VL,$C(13))
 S VL=$$RPL^%L1FRM(VL,"%20"," ")
 Q VL
 ;
 ;
ALL(%STANS) ;
 N (%STANS,WLMGET)
 N %DLM,%I
 S %DLM=$$DLM
 ;;S ^AA("WLMGETVL","ALL","STANS")=$G(%STANS)
 K WLMGET
 ;
 F %I=1:1:$L(%STANS,%DLM) D
 .N %COUPL,%VL
 .S %COUPL=$P(%STANS,%DLM,%I)
 .S %NM=$$SPA^%L1FRM($P(%COUPL,"=")) Q:%NM'?1U.E
 .S %VL=$P(%COUPL,"=",2)
 .S %VL=$$CLR(%VL)
 .S WLMGET(%NM)=%VL
 ;
 Q
 ;
DLM()
 Q "<>"
 
 
 
 
 
 
 
 
