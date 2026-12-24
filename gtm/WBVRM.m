WBVRM(STAM) ; [ 17.06.15 12:00 ] [
 Q $$^W4MAIN("VRMWB")
 ;
CARD(SH) ;
 I $G(SH)="" Q ""
 Q $$SPA^%L1FRM($P($G(@$$WBVRM@(SH)),"\"))
 ;
NAME(SH) ;
 I $G(SH)="" Q ""
 Q $$SPA^%L1FRM($P($G(@$$WBVRM@(SH)),"\",2))
 ;
CUSTID(SH) ;
 I $G(SH)="" Q ""
 Q $$SPA^%L1FRM($P($G(@$$WBVRM@(SH)),"\",3))
 ;
PAIL(SH) ;
 I $G(SH)="" Q ""
 Q $$SPA^%L1FRM($P($G(@$$WBVRM@(SH)),"\",4))
 ;
TOKEF(SH) ;
 I $G(SH)="" Q ""
 Q $$SPA^%L1FRM($P($G(@$$WBVRM@(SH)),"\",5))
