W4DEV(STAM) ; [ 25.01.23 20:43 ] [ 10.08.22 11:42 ] [ 19.05.20 15:46 ] 
 Q "^[$$^W3MAIN]dev"
 ;
GET ;
 N GLOB,GLOB0 D GLOB^W4SPIDK
 K @GLOB N A,A1
 N N S N="" F  S N=$O(@$$W4DEV@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S @GLOB@(N)=A
 .S A1=$G(@$$W4DEV@(N,"H"))
 .N N1,OK S OK=0,N1="" F  S N1=$O(@$$^W4PRM@("MDP",N1)) Q:N1=""  D  Q:OK
 ..N B S B=$G(^(N1))
 ..I +$P(B,"\",3)=N S $P(A1,"\",2)=$P(B,"\") S OK=1
 .S @GLOB@(N,1)=A1
 Q
 ;
PUT ;
 N GLTMP,W4DEV0,W4DEVI0
 S GLTMP=$$^W4MAIN("TMPDEV")
 S W4DEV0="^[$$^W3MAIN]dev0"
 S W4DEVI0="^[$$^W3MAIN]devi0"
 K @W4DEV0,@W4DEVI0
 M @W4DEV0=@$$W4DEV
 M @W4DEVI0=@$$^W4DEVI
 K @$$W4DEV,@$$^W4DEVI
 ;
 N N,NM S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .S NM=$G(@GLTMP@(N)) Q:NM=""
 .S @$$W4DEV@(N)=NM
 .N DOP S DOP=$$U2H^%L1FRM($G(@GLTMP@(N,1)))
 .S @$$W4DEV@(N,"H")=DOP
 .D
 ..N N1 S N1="" F  S N1=$O(@$$^W4PRM@("MDP",N1)) Q:N1=""  D
 ...N B S B=$G(^(N1))
 ...I $P(B,"\",3)=N S $P(B,"\")=$P(DOP,"\",2) S ^(N1)=B
 .
 .S @$$^W4DEVI@(NM)=N
 ;
 K @$$^W4MAIN("TMPDEV")
 Q
 
 
 
 
 
 
