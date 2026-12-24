W4SELDAT(TODATE,MIN,PLUS,ID,ONCHNG) ; [ 07.01.17 11:17 ] [ 06.01.17 18:15 ] [ 
 I '$G(TODATE) S TODATE=$S($$^W4LKH!'$G(P1DZ):$ZD($H,"DD.MM.YY"),1:$ZD(P1DZ,"DD.MM.YY"))
 I $G(MIN)<0 S MIN=-MIN
 I $G(MIN)="" S MIN=60
 I $G(PLUS)="" S PLUS=16
 ;
 N DT,DT0,DTLAST,DTCUR
 ;
 S DTCUR=$$^%L1DC(TODATE,3)
 S DT0=DTCUR-MIN
 S DTLAST=DTCUR+PLUS
 ;
 I MIN?5N S DT0=MIN
 I PLUS?5N S DTLAST=PLUS
 ;
 I $G(ID)="" S ID="DAT"
 N A
 S A="<select id="""_ID_""" dir="""_$$^%W1DIR_""" "
 I $L($G(ONCHNG)) S A=A_" onChange="""_ONCHNG_""" "
 S A=A_">"
 ;
 F DT=DT0:1:DTLAST D
 .S A=A_"<option "
 . S A=A_" value="""_$ZD(DT,"DD.MM.YY")_""""
 . I DT=DTCUR S A=A_"  selected=""selected"" "
 . S A=A_">"
 .  S A=A_$ZD(DT,"DD.MM.YY")_" "_$$H2U^%L1FRM($$^%L1DC(DT,9))_"'"
 .S A=A_"</option>"
 S A=A_"</select>"
 ;
 Q A
 
 
 
 
 
 
 
