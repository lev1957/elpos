W4BLNORD(ORD,VDOC,NOM) ; [ 19.12.16 16:44 ] [ 18.12.16 20:33 ] [ 
 I '$G(ORD) Q ""
 S VDOC=$G(VDOC)
 S NOM=$G(NOM)
 I VDOC="HZMH",ORD?1N.N S ORD=+ORD_VDOC
 ;
 N BELONG S BELONG=""
 ;
 I $G(ORD),$E(VDOC)'="I" D
 .N NOMDOC
 .S NOMDOC=$$NOMDOC(ORD)
 .I ORD'["HZMH" D
 ..I +NOMDOC=+NOM S BELONG=""
 ..I NOMDOC,$G(@$$^W4GL("W4DOC")@(NOMDOC,"TM")) S BELONG=^("TM")_" .n.z " Q
 ..I NOMDOC,$G(@$$^W4GL("W4DOC")@(NOMDOC,"H")) S BELONG=^("H")_" 'yg " Q
 .
 .I ORD["HZMH" D
 ..I +NOMDOC=+NOM S BELONG=""
 ..I NOMDOC,$G(@$$^W4GL("W4DOC")@(NOMDOC,"TM")) S BELONG=^("TM")_" .n.z " Q
 ..I NOMDOC,$G(@$$^W4GL("W4DOC")@(NOMDOC,"H")) S BELONG=^("H")_" 'yg " Q
 ;
 Q BELONG
 ;
 ;
NOMDOC(ORD)
 S ORD=$G(ORD)
 I ORD'["HZMH" Q $P($G(@$$^W4GL("W4ORD")@(+ORD)),"\",20)
 N NOMORD S NOMORD=$G(@$$^W4GL("W4DIR")@("HZMH",+ORD)) Q:'NOMORD ""
 Q $P($G(@$$^W4GL("W4DOC")@(NOMORD)),"\",20)
 ;
 ;
ORDV(LKH,ORD,DOC) ;
 I $G(LKH)="" Q ""
 I $G(ORD)="" Q ""
 ;
 I $G(DOC)["HZMH" D
 .I ORD'["HZMH" S ORD=+ORD_"HZMH"
 ;
 I ORD["HZMH" Q $$W4BLNORD(ORD,"HZMH")
 ;
 Q $$W4BLNORD($$^W4ORDD(LKH,ORD),"HZ")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
