W3VLDDT(DAT) ; [ 18.03.13 12:17 ] [ 12.11.10 13:00 ] [ 28.09.08 06:59 ]
 N MSD S MSD=$$GET^%W1PRM("MSD") I '$G(MSD) Q 1
 N DTN,DTNDP,DT1234,DT5,DT6,DT7,I
TV S DTN=$$^%L1DC(DAT,8)
 S ER=0
 F I=1:1:7 D
 .S @("DT"_I_"=$$DP"_I_"^W3R(MSD)")
 .I @("DT"_I)="",DTN=I S ER=-I
 .I @("DT"_I)="00:00:00-00:00:00",DTN=I S ER=-I
 .I @("DT"_I)="00:00-00:00",DTN=I S ER=-I
 I ER<0 Q ER
 I $$^%L1DC(DAT,3)<$H Q -8
 S @("DTNDP=$$DP"_DTN_"^W3R(MSD)")
 N DP2 S DP2=$P(DTNDP,"-",2)
 I $$^%L1DC(DAT,3)=+$H,$P($H,",",2)>(DP2*3600+$P(DP2,":",2)*60) Q -8
 N CNT S CNT=$$COUNTRY^W3R(MSD)
 I $L(CNT),$D(^[$$^W3MAIN]HAG(CNT,$$^%L1DC(DAT,3))) Q -9
 I $D(@$$^W4GL("HAG")@($$^%L1DC(DAT,3))) Q -9
 Q 1
