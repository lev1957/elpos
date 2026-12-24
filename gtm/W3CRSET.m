W3CRSET ; [ 11.01.21 16:08 ] [ 30.10.08 17:48 ] [ 18.06.08 09:09 ] [
 I $D(@$$^W4GL("MHSET"))<10!($D(@$$^W4GL("QNSET"))<10) D
 .D CRMQSET("P1EZT")
 .D CRMQSET("P1EZA")
 Q
CRMQSET(TREE) ;
 N N,N1,N2,NSET
 S N="" F  S N=$O(@$$^W4GL(TREE)@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@$$^W4GL(TREE)@(N,N1)) Q:N1=""  D
 ..I $E(N1)'="A" Q
 ..S NSET=$E(N1,2,7) Q:NSET=""  ;;Q:SET'=NSET
 ..S N2="" F  S N2=$O(@$$^W4GL("P1SETA")@(NSET,N2)) Q:N2=""  D
 ...I '$D(@$$^W4GL("QNSET")@(NSET,N2)),$D(@$$^W4GL("QNDEF")@(N,N2)) S @$$^W4GL("QNSET")@(NSET,N2)=@$$^W4GL("QNDEF")@(N,N2)
 ...I '$D(@$$^W4GL("MHSET")@(NSET,N2)),$D(@$$^W4GL("MHT")@(N,N2)) S @$$^W4GL("MHSET")@(NSET,N2)=@$$^W4GL("MHT")@(N,N2)
 Q
 
