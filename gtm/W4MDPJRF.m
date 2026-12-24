W4MDPJRF(NMB) ;--> PRINT FOR JYRAF    [ 24.11.08 15:07 ] [ 10.11.08 17:53 ] [ 30.04.07 16:38 ]
 N N
 Q:$E($G(@$$^W4SG("START")),1,7)'="2520337"&($E($G(@$$^W4SG("START")),1,7)'="2521184")  ;; Olive
 I $$SUGL1^W4L(NMB)["xa" D  Q
 .S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  I $P(^(N),"\",4)["xa" D  Q
 ..N SUG S PRINT=$P(^(N),"\",3)
 ..S SUG=$P(^(N),"\",1)
 ..I SUG K %MDP S %MDP("SUG")=SUG D TV^W4MDP(SUG)
 ;
 I $$TAW^W4DLPK(NMB) D  Q
 .S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  I $P(^(N),"\",4)["xw'v" D  Q
 ..N SUG S PRINT=$P(^(N),"\",3)
 ..S SUG=$P(^(N),"\",1)
 ..I SUG K %MDP S %MDP("SUG")=SUG D TV^W4MDP(SUG)
 Q
