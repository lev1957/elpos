W4RSTGVW ; [ 05.12.25 06:07 ] [ 04.12.25 03:40 ] [ 18.07.25 11:08 ] 
 N (JB,%ARG,%REM) ;
 D ^%L1TS
 D ^%W1ARG
 ;
 S VRM=$$^W4MAIN("VRM")
 S IND=$S($G(%ARG("IN")):"IN",1:"OU")
 ;
 I $G(%ARG("WIN"))="IFR" D READ^W4RSTGPR("DEP","deps")
 ;
 S FL=$G(@VRM@(DT,SUG,IND))
 ;;S ^AA("FL")=FL
 ;
 W "<div dir=""LTR"" style=""background-color:white"">",!
 W "<span style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"">",!
  W $ZD(DT,"DD.MM.YY")
  S SM=80 I $$1024^W4WDSCR S SM=55
  W $$NBSP^%L1FRM(SM) D ^W4BCK
  W "<br>"_FL
 W "</span>",!
 W "<br><br>",!
 ;
 F I=1:1 Q:'$D(@VRM@(DT,SUG,IND,I))  D
 .S A=$G(^(I))
 .S A=$$W2U(A)
 .W A,"<br>",!
 ;
 W $$NBSP^%L1FRM(SM) D ^W4BCK
 W "</div>",!
 Q
 ;
W2U(TX) ; 
 N I,ST,SMB,SMB1 S ST=""
 F I=1:1:$L(TX) D
 .S SMB=$A(TX,I)  
 .S SMB1=$C(SMB)
 .I SMB>223,SMB<251 D
 ..S SMB1="&#"_(SMB+1392-128)_";"
 .S ST=ST_SMB1
 Q ST 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
