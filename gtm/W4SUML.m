W4SUML(DT1,DT2,DOCH) ; [ 13.04.12 15:05 ] [
 N DT
 F DT=D1:1:D2 D SUM(DT,$G(DOCH))
 Q
 ;
SUM(DT,DOCH) ;
 N GLT,DAT
 D GLT K @GLT
 S DAT=$ZD(DT,"YYMMDD")
 N DOC,I,V,CA,VT,BITQ,BITS,HNHP,DISCA,DISCNIS
 S DOC="" F  S DOC=$O(@$$^W4GL("W4DIRD")@(DT,DOC)) Q:DOC=""  D
 .I $D(SGIRATJOM),$G(^(DOC))["^" K @GLT Q
 .I $D(@$$^W4GL("W4DOC")@(DOC,"HMK")) D
 ..I $$MZDOC(DOC) D
 ...S @GLT@("F")=$G(@GLT@("F"))+$$MZDOC(DOC)
 ...S @GLT@("F#")=$G(@GLT@("F#"))+1
 ..I $$CHDOC(DOC) D
 ...S @GLT@("GO")=$G(@GLT@("GO"))+$$CHDOC(DOC)
 ...S @GLT@("GO#")=$G(@GLT@("GO#"))+$O(@$$^W4GL("W4DOC")@(DOC,"HMK","CB",999),-1)
 ..S V=$$CADOC(DOC)
 ..S VT=$P(V,"*"),CA=$P(V,"*",2)
 ..I CA D
 ...S @GLT@(VT)=$G(@GLT@(VT))+CA
 ...S @GLT@(VT_"#")=$G(@GLT@(VT_"#"))+1
 ..
 ..S (BITQ,BITS,HNHP)=0
 ..F I=1:1 Q:'$D(@$$^W4GL("W4DOC")@(DOC,I))  D
 ...N A,QN,SUM S A=$G(^(I))
 ...S QN=$P(A,"\",3),SUM=$P(A,"\",7)
 ...I QN<0 S BITQ=BITQ+QN,BITS=BITS+SUM
 ...S HNHP=HNHP+$$DISC^W4DOC(DOC,I)
 ..
 ..S @GLT@("BIT")=$G(@GLT@("BIT"))+BITS
 ..S @GLT@("BIT#")=$G(@GLT@("BIT#"))+BITQ
 ..
 ..D TOT^W4DOC(DOC)
 ..I DISCNIS+DISCA D
 ...S @GLT@("MIN")=$G(@GLT@("MIN"))+DISCNIS+DISCA+HNHP
 ...S @GLT@("MIN#")=$G(@GLT@("MIN#"))+1
 ;
 D GLBL^W4SUM($G(DOCH),DAT)
 ;
 N IND S IND="" F  S IND=$O(@GLT@(IND)) Q:IND=""  D
 .S @GLBL@(IND,1)=$G(@GLBL@(IND,1))+$G(@GLT@(IND))
 ;
 I $G(DOCH)="Z" D
 .N LAST S LAST=$O(@$$^W4GL("W4DIRD")@(DT,999999),-1)
 .I LAST,$G(^(LAST))'["^" S ^(LAST)=$G(^(LAST))_",^"
 ;
 K @GLT
 Q
 ;
 ;
GLT ;
 S GLT=$$^W4MAIN("TMPDAY")
 Q
 ;
MZDOC(NOM) ;
 Q $P($G(@$$^W4GL("W4DOC")@(NOM,"HMK","CB")),"\",2)
 ;
CHDOC(NOM) ;
 Q $P($G(@$$^W4GL("W4DOC")@(NOM,"HMK","CB")),"\",6)
 ;
CADOC(NOM) ;
 N CBV S CBV=$G(@$$^W4GL("W4DOC")@(NOM,"HMK","CBV"))
 Q $E($P(CBV,"*",1),2,6)_"*"_$P(CBV,"*",7)
