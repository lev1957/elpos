W4MNYSUM(MEDAT,ADDAT) ; [ 28.03.26 15:37 ] [ 05.11.25 04:48 ] [ 03.11.25 12:51 ] 
 K (JB,%ARG,%REM,MEDAT,ADDAT) D ^W4IN
 I '$G(JB) S JB=$$^%W1SsID("W4MNYSUM")
 N TMPSCRARG S TMPSCRARG="^[$$^W3MAIN]TMPSCR(JB,""ARG"")"
 K @TMPSCRARG
 D ^%W1ARG
 ;
 S DT2=$$^%L1DC(ADDAT,3)
 S TIPPD=$S($$^W4TIPPD(DT2):1,$$TIPNO^W4TIPPD(DT2):-1,1:0)
 I $$^W4TIPCBU(DT2) S TIPPD=1
 ;
 S W4LKH=$$^W4LKH
 ;
P1 ;
 S DAT1=MEDAT,DAT2=ADDAT
 S DAT01=$$^%L1DC(DAT1,3),DAT02=$$^%L1DC(DAT2,3)
 D
 .N DAT S DAT=$$^%L1DC(DAT2,2)
 .S TIPPS=$$TIPPS^W4TOT("")
 ;
 K CAOUT
 D ^W4SUMZRO
 D 100^W4TOT
 ;
 F DATT=DAT01:1:DAT02 S DAT=$$^%L1DC(DATT,2) D
 .W DAT,!
 .S GLBL=$$GLTOT^W4LKHSUM($G(DOCH),DAT) D 1011^W4TOT
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
