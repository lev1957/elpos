W4SETCHP(HZM) ; [ 14.07.23 06:52 ] [ 13.07.23 09:40 ] [ 17.02.21 18:01 ] 
 N (JB,%ARG,%REM,HZM)
 S N="" F  S N=$O(@$$^W4ORD@(HZM,N)) Q:N=""  I N D
 .S A=$G(^(N))
 .S CD=$P(A,"\") Q:'CD  Q:'$$^W4EZAT(CD)
 . ;
 .S N1="" F  S N1=$O(@$$^W4ORD@(HZM,N,N1)) Q:N1=""  I N1 D
 ..S B=$G(^(N1))
 ..S C=$P(B,"\",4)
 ..I C'["I",C'["V",C'["X" D
 ...S CHP=$$DEFCHP(CD,N1) I 'CHP Q
 ...S $P(@$$^W4ORD@(HZM,N,N1),"\",4)=$$GETI^W4DEFMN(CHP)
 Q
 ;
 ;
DEFCHP(CD,CDT) ;
 N (JB,CD,CDT)
 S HZM=$$GETP^%W1PRM("HZM")
 S CHP=""
 S P1SETA=$$GLSET($G(HZM))
 I $G(CD)=""!($G(CDT)="") Q ""
 N REF S REF=$$REF^W4EZAT(CD) I REF="" Q ""
 S SET="" F  S SET=$O(@REF@(SET)) Q:SET=""  D  Q:CHP
 .S NS=$E(SET,2,10)
 .I $D(@P1SETA@(NS,CDT)) S CHP=+$G(@REF@(SET))
 Q CHP
 ;
 ;
GLSET(HZM) ;
 Q $$^W4GLSET($G(HZM))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
