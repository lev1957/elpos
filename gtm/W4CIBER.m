W4CIBER(DAT1,DAT2) ; [ 08.12.23 09:56 ] [ 
 N (JB,DAT1,DAT2)
 ;
 S JB=1
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 S GL=$$^W4GL("WCGP")
 S GLER=$$^W4GL("W4CIBER") K @GLER
 ;
 S K=0
 F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"DD.MM.YY")
 .N GPJB S GPJB="" F  S GPJB=$O(@GL@(DT,GPJB)) Q:GPJB=""  D
 ..S NP="" F  S NP=$O(@GL@(DT,GPJB,NP)) Q:NP=""  D
 ...S IND="" F  S IND=$O(@GL@(DT,GPJB,NP,IND)) Q:IND=""  D
 ....S A=$G(^(IND))
 ....
 ....I IND="SND" D
 .....S PREF=$E(A,1,3)
 .....
 .....I PREF="CRD"!(PREF="CMP") D
 ......S CARD=$P($P(A,"~",2),"#")
 ......S SUM=$P(A,"#",4)
 ......S CMP=$P(A,"#",6) 
 .....
 .....I PREF="KPD" D
 ......S CARD=$P($P(A,"~",2),"#")
 ......S SUM=$P(A,"#",4)
 ......S CMP=$P(A,"#",7) 
 ....
 ....I IND="RCV" D
 .....S RES=$G(^(IND,1))
 .....I RES=16!(RES=20) D
 ......S K=K+1
 ......S @GLER@(DT,K)=DAT_"*"_$G(CARD)_"*"_$G(CMP)_"*"_$G(SUM)_"*"_RES
 
 
 
 
 
 
 
 
 
 
 
 
