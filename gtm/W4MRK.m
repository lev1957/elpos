W4MRK ; [ 10.02.18 16:30 ] [ 07.02.18 12:29 ] [ 11.10.13 17:33 ] 
GET
 N GLOB,GLOB0 D GLOB^W4SPIDK
 N GLMRK D GLMRK
 N I S I=0
 ;
 N N S N="" F  S N=$O(@GLMRK@(N)) Q:N=""  D
 .S @GLOB@(N)=$G(@GLMRK@(N))
 .S $P(@GLOB@(N,1),"\",1)=$G(@GLMRK@(N,"MAIN"))
 .S $P(@GLOB@(N,1),"\",2)=$G(@GLMRK@(N,"IT"))
 .S $P(@GLOB@(N,1),"\",3)=$G(@GLMRK@(N,"GEO"))
 .S $P(@GLOB@(N,1),"\",4)=$G(@GLMRK@(N,"LKH"))
 Q
 ;
 ;
SAVE ;
 N (JB,%ARG,PRM,%REM)
 D GLOB^W4SPIDK
 N GLMRK D GLMRK K @GLMRK
 N I S I=0
 N N S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S @GLMRK@(N)=$G(@GLOB@(N))
 .S @GLMRK@(N,"MAIN")=$P($G(@GLOB@(N,1)),"\")
 .S @GLMRK@(N,"IT")=$P($G(@GLOB@(N,1)),"\",2)
 .S @GLMRK@(N,"GEO")=$P($G(@GLOB@(N,1)),"\",3)
 .S @GLMRK@(N,"LKH")=$P($G(@GLOB@(N,1)),"\",4)
 Q
 ;
 ;
GL ;
 S GL=$$^W4MAIN("TMP")
 Q
 ;
GLMRK ;
 S GLMRK=$$^W4GL("W4MRK")
 Q
 
 
 
 
 
