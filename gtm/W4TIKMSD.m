W4TIKMSD ; [ 26.01.23 15:55 ] [ 16.01.20 08:53 ] [ 
 S JB=14461
 K ^W4LINKI,^W4LINKR
 ;
 S HZ="" F  S HZ=$O(@$$^W4GL("W4LINK")@(HZ)) Q:HZ=""  D
 .I '$D(@$$^W4ORD@(HZ)) K @$$^W4GL("W4LINK")@(HZ)
 ;
 S HZ="" F  S HZ=$O(@$$^W4GL("W4LINKO")@(HZ)) Q:HZ=""  D
 .I '$D(@$$^W4ORD@(HZ)) K @$$^W4GL("W4LINKO")@(HZ)
 ;
 S HZ="" F  S HZ=$O(@$$^W4ORD@(HZ)) Q:HZ=""  D
 .S MSD=$$MSDHZM^W4HZMST(HZ) Q:'MSD
 .I '$$HZM^W4MSL(HZ) Q
 .S $P(@$$^W4GL("W4LINK")@(HZ),"~")=MSD
 .S $P(@$$^W4GL("W4LINKO")@(HZ),"~")=MSD
 .S DT=$$^%L1DC($P($$DATCB^W4HZMST(HZ)," "),3) Q:'DT
 .S CODE=$$NMB^W4HZMST(HZ) Q:CODE=""
 .S @$$^W4GL("W4LINKI")@(CODE,MSD,HZ)=DT
 .S @$$^W4GL("W4LINKR")@(MSD,HZ)=DT
 ;
 S LINKD=$$^W4GL("W4LINKD")
 S LINKDR=$$^W4GL("W4LINKDR")
 ;
 S DT="" F  S DT=$O(@LINKD@(DT)) Q:DT=""  D
 .S HZ="" F  S HZ=$O(@LINKD@(DT,HZ)) Q:HZ=""  D
 ..I '$D(@$$^W4ORD@(HZ)) K @LINKD@(DT,HZ) Q
 ..S $P(@LINKD@(HZ),"~")=$$MSDHZM^W4HZMST(HZ)
 ;
 S DT="" F  S DT=$O(@LINKDR@(DT)) Q:DT=""  D
 .S HZ="" F  S HZ=$O(@LINKDR@(DT,HZ)) Q:HZ=""  D
 ..I '$D(@$$^W4ORD@(HZ)) K @LINKDR@(DT,HZ) Q
 ..S $P(@LINKDR@(HZ),"~")=$$MSDHZM^W4HZMST(HZ)
 ;
 Q
 
 
 
 
 
 
 
 
 
 
 
 
