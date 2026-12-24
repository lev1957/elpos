W4CLRSL ; [ 05.11.25 12:39 ] [ 
 N (JB,%ARG,BADSL)
 S GL=$$^W4GL("P1SL")
 ;
 S N=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .S OV=$P($G(@GL@(N,1)),"\")
 .S NM=$G(@GL@(N))
 .I $L(OV)'=5!'OV D
 ..S OV=$$OVSL(NM)
 .
 .N NOPAIL S NOPAIL=($$GET1^W4LEVPR(OV,"PAIL")=0)
 .
 .I OV,$G(M(OV)),M(OV)'=N D
 ..I +M(OV)=+OV,OV?5N!NOPAIL!'OV S BADSL(N)="" Q
 ..I +OV=+N,OV?5N S BADSL(M(OV))="" Q
 .
 .I '$D(BADSL(N)) S M(OV)=N
 .
 .S TEL=$P($G(@GL@(N,1)),"\",2)
 .I TEL,$G(M1(TEL)),$P(M1(TEL),"\")'=N D
 ..S SLO=$P(M1(TEL),"\",1)
 ..S OVO=$P(M1(TEL),"\",2)
 ..I SLO,OVO'?5N!(+OVO'=+SLO)!'OVO S BADSL(SLO)="" Q
 ..I OV'?5N!(+OV'=N)!'OV S BADSL(N)="" Q
 .
 .I '$D(BADSL(N)) S M1(TEL)=N_"\"_OV
 Q
 ;
 ;
OVSL(NM) 
 N N,OV,OK,NMOV S OV="",OK=""
 S NM=$$SPA^%L1FRM(NM)
 S N="" F  S N=$O(@$$^W4GL("NAME")@(N)) Q:N=""  D  Q:OK
 .S NMOV=$G(@$$^W4GL("NAME",1)) 
 .I $$SPA^%L1FRM(NMOV)=NM S OK=N 
 ;
 Q $TR($J(OK,5)," ",0)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
