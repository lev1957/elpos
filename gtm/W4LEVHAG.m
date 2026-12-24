W4LEVHAG ; [ 11.10.13 17:33 ] [ 10.10.13 17:49 ] [
GET
 N GL S GL=$$^W4MAIN("TMPHAG") K @GL
 N I S I=0
 N N S N="" F  S N=$O(@$$^W4GL("LEVHAG")@(N)) Q:N=""  D
 .S @GL@(N)=$P($G(@$$^W4GL("LEVHAG")@(N)),"\",1)
 .S $P(@GL@(N,1),"\")=$P($G(@$$^W4GL("LEVHAG")@(N)),"\",2)
 Q
 ;
PUT(PRM) ;
 N (JB,%ARG,PRM,%REM)
 S DT=$$^%L1DC($P(PRM,";"),3)
 S ZMAN0=$P(PRM,";",2)
 S ZMAN=$$CNWEB^%L1FRM($P(PRM,";",3))
 S @$$^W4MAIN("TMPHAG")@(DT)=ZMAN0
 S @$$^W4MAIN("TMPHAG")@(DT,1)=ZMAN
 Q
 ;
SAVE ;
 K @$$^W4GL("LEVHAG")
 N N S N="" F  S N=$O(@$$^W4MAIN("TMPHAG")@(N)) Q:N=""  D
 .S @$$^W4GL("LEVHAG")@(N)=$G(@$$^W4MAIN("TMPHAG")@(N))_"\"_$G(@$$^W4MAIN("TMPHAG")@(N,1))
 K @$$^W4MAIN("TMPHAG")
 Q
