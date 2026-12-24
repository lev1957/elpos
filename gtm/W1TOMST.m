W1TOMST ; [ 16.01.26 06:44 ] [ 
 N (JB)
 S ^|$$^W3MAIN|W1TOMST=""
 S DT=+$H,SEC=$P($H,",",2)
 J LAB(DT,SEC) ;
 W "<div align=""center"" >",!
  W "<br><br>",!
  W "WAIT 20 SEC ...",!
 W "</div>",!
 Q  ;
 ;
 ;
LAB(DT,SEC) ;
 S $P(^|$$^W3MAIN|W1TOMST,"\")=DT_","_SEC
 ZSY "/home/gtmuser/app/sbin/tomstop.sh"
 S $P(^|$$^W3MAIN|W1TOMST,"\",3)=$ZSY
 H 1
 ZSY "/home/gtmuser/app/sbin/tomstart.sh"
 S $P(^|$$^W3MAIN|W1TOMST,"\",4)=$ZSY
 S $P(^|$$^W3MAIN|W1TOMST,"\",2)=$H
 D ^W4RLD
 Q
 ;
RES() ; 
 N TSTOP,TSTART
 S TSTOP=$P($G(^|$$^W3MAIN|W1TOMST),"\",3)
 S TSTART=$P($G(^|$$^W3MAIN|W1TOMST),"\",4)
 ;
 I TSTOP=0,TSTART=0 Q "SUCCESS"
 Q "NOK"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
