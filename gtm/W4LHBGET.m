W4HSBGET(NOM) ; [ 23.07.09 10:56 ] [
 N KLIN,LK,LK0
 S KLIN=$$^W4GL("KLIN")_"(""H"")"
 S LK0=$G(@KLIN@(NOM)) Q:LK0=""
 K W4HSB
 I LK0["+" D  Q  ; -- AUTO
 .N LK S LK=$P(LK0,"+")
 .N STHB
 .S STHB=$G(@$$^W4GL("P1LHB")@(LK,NOM))
 .S W4HSB("TOT")=$P(STHB,"\",4)
 .S W4HSB("TODATE")=$P(STHB,"\",8)
 .S W4HSB("ISSUETIME")=$P(STHB,"\",3)
 ;
 N STHB
 S STHB=$G(@$$^W4GL("KLF")@(LK,"H",NOM))
 S W4HSB("TOT")=$J($P(STHB,"\",4),2,2)
 S W4HSB("TODATE")=$$^%L1DC($P(STHB,"\",4),1)
 S W4HSB("ISSUETIME")=$S($P(STHB,"\",5):$P(STHB,"\",5),1:W4HSB("TODATE"))
 ;
 Q
