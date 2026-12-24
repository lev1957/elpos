W4CRPOS() ; [ 24.06.26 13:24 ] [ 26.03.25 17:24 ] [ 07.04.24 04:55 ] 
 I '$G(%REM) S %REM=$$GETP^%W1PRM("REM")
 I '$G(%REM) Q "NOREM"
 ;;S ^AA("W4CRPOS","REM")=$G(%REM)
 N NEWDEV
 S NEWDEV=$O(@$$^W4DEV@(9999),-1)+1
 ;;S NEWDEV=$$^W4MYDVN
 I $G(@$$^W4PLUK@(NEWDEV,"LP")) Q "DEFYET"
 ;
 ;;I %REM="2.55.118.175" S NEWDEV=25
 S @$$^W4DEVI@(%REM)=NEWDEV
 S @$$^W4DEV@(NEWDEV)=%REM
 S @$$^W4DEV@(NEWDEV,"H")="AUTO\"_$H_"\"_%REM
 S @$$^W4PLUK@(NEWDEV)="AUTO"
 ;
 N I F I="BIT","HNH","HSB","MZM" D
 .S @$$^W4PLUK@(NEWDEV,I)=1
 ;
 S @$$^W4PLUK@(NEWDEV,"LP")=$G(@$$^W4PLUK@(1,"LP"))
 I $$EMV^W4PRM,'$G(@$$^W4PRM@("NOCRPOS")) S @$$^W4GL("W4POSEMV")@(NEWDEV)=(($$MAX+1)\1)_"\\1"
 Q NEWDEV
 ;
MAX() ;
 N MAX,NOM S MAX=0
 N N S N="" F  S N=$O(@$$^W4GL("W4POSEMV")@(N)) Q:N=""  D
 .S NOM=$P($G(^(N)),"\")
 .I NOM>MAX S MAX=NOM\1
 Q MAX
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
