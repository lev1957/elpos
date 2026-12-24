W4PY ; [ 03.07.23 15:38 ] [ 02.02.20 11:01 ] [ 29.06.17 11:16 ] 
SPK(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",1)
 ;
NAME(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",3)
 ;
PAYMDAT(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",2)
 ;
NH(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",4)
 ;
DAT1(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",5)
 ;
DAT2(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",6)
 ;
TOPAY(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",7)
 ;
TOTPAID(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",8)
 ;
MZ(NOM) ;
 Q $J($P($G(@$$GLPY(NOM)),"\",9),2,2)
 ;
SUGT(NOM) ;
 N SUGT
 S SUGT=$P($G(@$$GLPY(NOM)),"\",10)
 I SUGT="" S SUGT=1
 Q SUGT
 ;
COLPM(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",11)
 ;
ITRAPY(NOM) ;
 Q $$TOPAY(NOM)-$$SUMPAID(NOM)
 ;
SUMPAID(NOM) ;
 Q $$SUMTS(NOM)+$$MZ(NOM)
 ;
SUMCH(NOM) ;
 Q $J($P($G(@$$GLPY(NOM)),"\",12),2,2)
 ;
SUMCA(NOM) ;
 Q $J($P($G(@$$GLPY(NOM)),"\",13),2,2)
 ;
SUMB(NOM) ;
 Q $J($P($G(@$$GLPY(NOM)),"\",14),2,2)
 ;
SUMKEVA(NOM) ;
 Q $J($P($G(@$$GLPY(NOM)),"\",15),2,2)
 ;
NIKMAS(NOM) ;
 Q $J($P($G(@$$GLPY(NOM)),"\",16),2,2)
 ;
AHNIK(NOM) ;
 Q $J($P($G(@$$GLPY(NOM)),"\",17),2,2)
 ;
TOPNIK(NOM) ;
 Q $J($P($G(@$$GLPY(NOM)),"\",18),2,2)
 ;
SHOTEF(NOM) ;
 Q $J($P($G(@$$GLPY(NOM)),"\",19),2,2)
 ;
TZ(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",20)
 ;
BANK(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",21)
 ;
BANK1(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",22)
 ;
SNIF(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",23)
 ;
HSBB(NOM) ;
 Q $P($G(@$$GLPY(NOM)),"\",24)
 ;
SUMTS(NOM) ;
 N SSUM,I,N S SSUM=0
 D
 .S N="" F  S N=$O(@$$GLPY(NOMPY)@("C",N)) Q:N=""  D
 ..S SSUM=SSUM+$G(^(N))
 Q SSUM
 ;
ASM(NOM) ;
 Q $G(@$$GLPY(NOM)@("ASM"))
 ;
SUMNIC(NOMPY) ;
 N SSUM,I,N S SSUM=0
 D
 .S N="" F  S N=$O(@$$GLPY(NOMPY)@("C",N)) Q:N=""  D
 ..S SSUM=SSUM+$$NICUY(NOMPAY,I)
 Q SSUM
 ;
SUM(NOM,I) ;
 Q $P($G(@$$GLPY(NOM)@("C",I)),"\",1)
 ;
NICUY(NOM,I) ;
 Q $P($G(@$$GLPY(NOM)@("C",I)),"\",2)
 ;
NETTO(NOM,I) ;
 Q $P($G(@$$GLPY(NOM)@("C",I)),"\",3)
 ;
CHECK(NOM,I) ;
 Q $P($G(@$$GLPY(NOM)@("C",I)),"\",4)
 ;
DATPR(NOM,I) ;
 Q $P($G(@$$GLPY(NOM)@("C",I)),"\",5)
 ;
PAD(NOM,I) ;
 Q $P($G(@$$GLPY(NOM)@("C",I)),"\",6)
 ;
PADDAT(NOM,I) ;
 Q $P($G(@$$GLPY(NOM)@("C",I)),"\",7)
 ;
 ;
FIRST(NOM) ;
 Q $P($G(@$$GLPY(NOM)@("C",1)),"\",4)
 ;
FIRSTDAT(NOM) ;
 Q $P($G(@$$GLPY(NOM)@("C",1)),"\",5)
 ;
GLPY(NOM) ;
 Q $$^W4GL("W4TSHL")_"("""_NOM_""")"
 
 
 
 
