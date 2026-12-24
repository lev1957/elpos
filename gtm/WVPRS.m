WVPRS(STR,PRM,PR) ; [ 15.08.11 18:46 ] [ 06.08.09 10:06 ] [ 05.08.09 12:02 ]
 I $E(STR)'="&" S STR="&"_STR
 I PRM'["=" S PRM=PRM_"="
 I PRM'["&" S PRM="&"_PRM
 N VL S VL=$P(STR,PRM,2)
 S VL=$P(VL,"&")
 I $G(PR) Q VL
 S VL=$$FUNC^%UCASE(VL)
 I '$D(TSS) D ^%L1TS
 Q $TR(VL,TSS,TS0)
 ;
DEL(STR,PRM) ;
 S PRM=$TR(PRM,"&=","")
 S VL="&"_PRM_"="_$$WVPRS(STR,PRM)
 Q $P(STR,VL,1)_$P(STR,VL,2)
