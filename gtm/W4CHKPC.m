W4CHKPC ; [ 28.03.21 11:31 ] [ 
CYC ;
 I $$^%L1FLAG($$^W4flag_"(""CHKPC"")") Q
 I $D(@$$^W4STLOOP@("PC")) K @$$^W4flag@("CHKPC") Q  ; -- LEHAFSIK
 S DT=$$^W4DZ
 S HZM="" F  S HZM=$O(@$$^W4REF@(DT,HZM)) Q:HZM=""  D
 .S DAT=$$DATCB^W4HZMST(HZM)
 .S TIM=$P(DAT,"  ",2)
 .S TIM=TIM*3600+($P(TIM,":",2)*60)
 .I $P($H,",",2)-TIM<600 Q
 .I '$$^W4HZMH(HZM),'$D(@$$^W4ORD@(HZM,"PCAFTPAY")) D
 ..I '$$^W4HZAFTP(HZM) Q
 ..I $$GETP^%W1PRM("BGJ")=HZM Q
 ..D ^W4HZM(HZM,HZW)
 ..S @$$^W4GL("W4CHKPC")@(HZM)=$ZD($H,"DD.MM.YY 24:60")
 ;
 H 20 G CYC
 Q
 
 
 
 
 
 
