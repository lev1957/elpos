W4Z2HZ(DAT,HZ0,STEP) ; [ 07.02.24 14:59 ] [ 
 N (JB,%ARG,DAT,HZ0,STEP)
 S P1DZOLD=$$^W4DZ
 S DT=$$^%L1DC(DAT,3)
 S @$$^W4GL("P1DZ")=DT
 ;
 S DAT1=$ZD(DT,"YYMMDD")
 S DAT=$ZD(DT,"DD.MM.YY")
 S GLZ=$$^W4GL("Z1")
 ; 
 K STIP
 S NZ="" F  S NZ=$O(@GLZ@(DAT1,NZ)) Q:NZ=""  D
 .S VT="" F  S VT=$O(@GLZ@(DAT1,NZ,VT)) Q:VT=""  D
 ..S OV="" F  S OV=$O(@GLZ@(DAT1,NZ,VT,1,OV)) Q:OV=""  D
 ...S STIP(OV)=$G(@GLZ@(DAT1,NZ,"T",1,OV))
 ;
 K SSD
 S NZ="" F  S NZ=$O(@GLZ@(DAT1,NZ)) Q:NZ=""  D
 .S VT="" F  S VT=$O(@GLZ@(DAT1,NZ,VT)) Q:VT=""  D
 ..S OV="" F  S OV=$O(@GLZ@(DAT1,NZ,VT,1,OV)) Q:OV=""  D
 ...S SSD(OV)=$G(@GLZ@(DAT1,NZ,"SD",1,OV))
 ;
 S SH=0
 S NZ="" F  S NZ=$O(@GLZ@(DAT1,NZ)) Q:NZ=""  D
 .S VT="" F  S VT=$O(@GLZ@(DAT1,NZ,VT)) Q:VT=""  D
 ..S OV="" F  S OV=$O(@GLZ@(DAT1,NZ,VT,1,OV)) Q:OV=""  D
 ...S VL=$G(^(OV))
 ...S SD=$G(@GLZ@(DAT1,NZ,"SD",1,OV))
 ...S TIP=$G(@GLZ@(DAT1,NZ,"T",1,OV))
 ...I VT="F"!(VT="G")!(VT="V1")!(VT="V2")!(VT="V3")!(VT="V4")!(VT="V5")!(VT="V6") D
 ....I OV?5N D
 .....S HD="1~~~"_DAT_"  12:00~" 
 .....S $P(HD,"~",11)=VL
 .....S $P(HD,"~",12)=VL
 .....S CODTS=$S(VT="F":1,$E(VT)="G":2,$E(VT)="V":3,1:4)
 .....S $P(HD,"~",21)=CODTS   
 .....S $P(HD,"~",18)=OV
 .....I $D(SSD(OV)) S SD=SSD(OV) S $P(HD,"~",24)=SD K SSD(OV)
 .....S @$$^W4TMPORD=HD
 .....S VT1=$S(VT="F":"CASH",$E(VT)="G":"CHECK",VT="V1":"ISRACARD",VT="V2":"VIZA",VT="V3":"DINERS",VT="V4":"AM.EXP",VT="V6":"LEUMI",1:"")
 .....S @$$^W4TMPORD@(1)="0~0~"_VT1_" "_DAT_"~"_VL_"~1~"
 .....S SH=SH+1
 .....S HZMS=HZ0+(STEP*SH)
 .....;;K ^P1HZ(HZMS) ; ***
 .....W $$^W4NEWHZ(JB,HZMS,1),!
 .....D ^W4H(DT,HZMS)
 .....S STPAY=HZMS
 .....S $P(STPAY,"\",CODTS+1)=VL
 .....S @$$^W4ORD@(HZMS,"CB")=STPAY
 .....
 .....I CODTS=1 D
 ......S @$$^W4ORD@(HZMS,"CB","MZ")=VL
 .....I CODTS=2 D
 ......S @$$^W4ORD@(HZMS,"CB","CH")=VL
 .....I CODTS=3 D
 ......S IND=$O(@$$^W4ORD@(HZMS,"CB","V",999),-1)+1
 ......S @$$^W4ORD@(HZMS,"CB","V",IND)="$"_VT_"*****"_VL_"*"_VL
 ......I $D(STIP(OV)) D
 .......S TIP=STIP(OV)
 .......S $P(@$$^W4ORD@(HZMS,"CB","V",IND),"*",27)=TIP K STIP(OV)
 .......S $P(@$$^W4ORD@(HZMS,"CB"),"\",10)=TIP
 .....S @$$^W4GL("P1HB")@(HZMS)=HZMS_"\"_DT_"\\\"_VL
 .....S @$$^W4GL("P1HBI")@(DT,HZMS)=HZMS
 K @$$^W4GL("P1DZ")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
