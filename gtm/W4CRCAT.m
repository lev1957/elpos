W4CRCAT(JB) ; [ 06.08.25 17:10 ] [ 10.08.21 12:04 ] [ 12.11.19 16:42 ] 
 N (JB)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 ;;I '$$SUPER^W3PRM S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D CRPAR(N)
 ;;I $$SUPER^W3PRM D
 D
 .S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 ..N SUG S SUG=$$SUG^W4P(N) I SUG,'$$^W4VWGR(SUG) Q
 ..I $G(@$$^W4GL("PARSUG")@(SUG))?." " Q
 ..D CRPAR(N)
 ;
 S N="" F  S N=$O(@$$^W4PARCAT@(N)) Q:N=""  D
 .I $E(N,1,2)="<>" Q
 .I $D(^(N))<10 K ^(N)
 ;
 S @$$^W4PARCAT=1
 Q
 ;
CRPAR(N) ;
 I $$NOPAR^W4PRTVW(N) Q
 I $G(@$$^W4PRM@("CRCAT")) S @$$^W4PARCAT@(SUG,N)="" Q
 ;
 I $$P1HZTF^W4PARUS(N,$G(NMB)) D
 .S SUG=+$$SUG^W4P(N) Q:SUG=""
 .Q:'$D(@$$^W4PARCAT@(SUG))
 .S @$$^W4PARCAT@(SUG,N)=""
 Q
 
 
 
 
 
 
 
 
 
 
 
