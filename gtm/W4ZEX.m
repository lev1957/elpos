W4ZEX(GL) ; [ 29.03.18 15:08 ] [ 
 N (JB,%ARG,%REM,GL)
 D TMPREP
 K @TMPREP
 S @TMPREP@("HD")=$TR($G(@$$^W4MAIN(GL)),":",",")
 ;
 F I=1:1 Q:'$D(@$$^W4MAIN(GL)@("HD0",I))  D
 .S @TMPREP@("HD0",I)=$G(@$$^W4MAIN(GL)@("HD0",I))
 ;
 F I=1:1 Q:'$D(@$$^W4MAIN(GL)@(I))  D
 .S A=$G(^(I))
 .S @TMPREP@(I)=$TR(A,"\",",")
 ;
 D ^W4SVEX(GL)
 Q
 ;
TMPREP ;
 D TMPREP^W4SVEX
 Q
 
 
 
 
 
 
 
 
 
 
 
 
