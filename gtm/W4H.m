W4H(DT,HZM) ; [ 07.02.24 12:17 ] [ 04.05.22 17:27 ] [ 25.07.11 09:27 ] 
 N MSD
 ;
 N MSP S MSP=$G(@$$^W4GL("P1H")@(DT))+1
 I $G(@$$^W4PRM@("MSPYOM"))>1 S MSP=MSP-.1#@$$^W4PRM@("MSPYOM")+.1
 ;;L +@$$^W4GL("P1H")@(DT):1
 ;;L +@$$^W4GL("P1HI")@(HZM):1
 ;;L +@$$^W4GL("P1H0")@(DT,HZM):1
 ;;L +@$$^W4GL("P1HI0")@(HZM):1
 ;
 S @$$^W4GL("P1H")@(DT)=MSP
 S @$$^W4GL("P1H")@(DT,HZM)=MSP
 S @$$^W4GL("P1HI")@(HZM,DT)=MSP
 S @$$^W4GL("P1H0")@(DT,HZM)=@$$^W4GL("P1H")@(DT,HZM)
 S @$$^W4GL("P1HI0")@(HZM,DT)=@$$^W4GL("P1HI")@(HZM,DT)
 ;
 D ^%S2GLSV($$^W4GL("P1H")_"("_DT_","_HZM_")",$$^W4FGIB)
 D ^%S2GLSV($$^W4GL("P1HI")_"("_HZM_","_DT_")",$$^W4FGIB)
 ;
 L  Q
 
 
 
 
