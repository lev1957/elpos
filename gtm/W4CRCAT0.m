W4CRCAT(JB) ; [ 12.11.19 12:00 ] [ 05.11.19 13:53 ] [ 09.11.17 18:36 ] 
 N (JB)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I '$$SUPER^W3PRM S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D CRPAR(N)
 I $$SUPER^W3PRM D
 .S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 ..N SUG S SUG=$$SUG^W4P(N) I SUG,$G(@$$^W4GL("W3SUG")@(SUG))=0 Q
 ..D CRPAR(N)
 S @$$^W4PARCAT=1
 ;
 S N="" F  S N=$O(@$$^W4PARCAT@(N)) Q:N=""  D
 .I $E(N,1,2)="<>" Q
 .I $D(^(N))<10 K ^(N)
 Q
 ;
CRPAR(N) ;
 I $$NOPAR^W4PRTVW(N) Q
 I $$P1HZTF^W4PARUS(N,$G(NMB)) D
 .S SUG=+$$SUG^W4P(N) Q:SUG=""
 .Q:'$D(@$$^W4PARCAT@(SUG))
 .S @$$^W4MAIN("PARCAT")@(SUG,N)=""
 Q
 
 
 
 
 
 
