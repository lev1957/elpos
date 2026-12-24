W3ORDTO ; [ 16.09.17 11:41 ] [ 
 N (JB,%ARG)
 S GLTO="^[$$^W3MAIN]W3ORDTO"
 S GLORD="^[$$^W3MAIN]W3ORD"
 S GLOLD="^[$$^W3MAIN]W3ORDOLD"
 ;
 S N="" F  S N=$O(@GLTO@(N)) Q:N=""  D
 .K @GLOLD@(N)
 .M @GLOLD@(N)=@GLORD@(N)
 .S @GLOLD@(N,"ARX")=$H
 .K @GLORD@(N)
 .M @GLORD@(N)=@GLTO@(N)
 .K @GLTO@(N)
 Q
 
