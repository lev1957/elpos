W4BIDMSG(HZM,PELE,DEL) ; [ 15.12.24 12:26 ] [ 
 N (JB,%ARG,HZM,PELE,DEL)
 I '$G(HZM) Q
 S PELE=$$SPA^%L1FRM(PELE)
 S PELE=$TR(PELE,"-","")
 I '$G(PELE) Q
 I $L(PELE)<10 Q
 I +$E(PELE)="0" S PELE="+972"_$E(PELE,2,255)
 ;
 D ^%L1TS
 S DT=$$^W4DZ
 S TXT=$S($G(DEL):"dlhea",1:"dxye`")_" "_$G(HZM)_" dpnfd"
 ;
 S TXT=$$H2U^%L1FRM(TXT)
 S HD="Quotation "_HZM_" has been "_$S($G(DEL):"canceled",1:"approved")
 ;
 S FL="whappbid"_DT_"_"_JB_"_"_$P($H,",",2)_"_"_HZM_"_"_$S($G(DEL):"0",1:"1")
 O FL:(NEWVERSION:WRITE) 
 U FL
  W "<html>",!
   W "<br><br><br><br><br>",!
   W "<p style=""text-align:center;font-size:60px;font-weight:bold"">",!
    W TXT
   W "</p>",!
  W "</html>",!
 C FL
 ;
 D PROCFILE^W4EMAIL(FL,"",3)
 ;
 D SNDWHATSAPP^W4PCHBP(HD,FILE1,PELE)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
