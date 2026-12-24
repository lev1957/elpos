W4PRNSHV(JB,TIME) ; [ 11.06.25 01:51 ] [ 
 N (JB,TIME)
 ;
 S %ARG("PRINTPORT")=$G(@$$^W4PRM@("MDP2SHV"))
 I %ARG("PRINTPORT")<3 Q
 ;
 F  D  Q:$G(@$$^W4GL("W4PRNSHV")@(TIME))
 .I $$DIF^%L1TIME($H,TIME,1)>600 D PRINT(TIME) Q
 .H 5
 Q
 ;
 ;
PRINT(TIME) ;
 N (JB,%ARG,TIME)
 D ^W4REPEMV(+$H-1,+$H)
 ;
 S DTL=$O(@$$^W4GL("DUMP1")@(99999999999),-1) Q:'DTL
 S ASM=$G(@$$^W4GL("DUMP1")@(DTL))
 Q:'ASM
 S DT=$E(DTL,1,5)
 S PRM=ASM_";"_DT 
 S RES=$$^W4DUMP(PRM)
 ;
 S @$$^W4GL("W4PRNSHV")@(TIME)=$H_"\"_RES_"\"_ASM_"\"_DT_"\"_DTL
 Q
 
 
 
 
 
 
 
 
 
 
 
 
