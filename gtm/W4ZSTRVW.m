W4ZSTRVW ; [ 03.10.23 18:19 ] [ 21.09.23 18:41 ] [ 27.07.23 18:19 ] 
 N (JB,%ARG,%REM) ;
 D ^%W1ARG
 ;
 S VRM=$$^W4MAIN("VRM")
 S IND=$S($G(%ARG("IN")):"IN",1:"OU")
 ;
 S FL=$G(@VRM@(DT,NZ,SUG,IND))
 ;;S ^AA("FL")=FL
 ;
 W "<div dir=""LTR"" style=""background-color:white"">",!
 W "<span style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"">",!
  W $ZD(DT,"DD.MM.YY")_" Z="_NZ,! 
  S SM=80 I $$1024^W4WDSCR S SM=55
  W $$NBSP^%L1FRM(SM) D ^W4BCK
  W "<br>"_FL
 W "</span>",!
 W "<br><br>",!
 ;
 F I=1:1 Q:'$D(@VRM@(DT,NZ,SUG,IND,I))  D
 .S A=$G(^(I))
 .W A,"<br>",!
 W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
