K1 ; [ 19.11.26 11:53 ] [ 
 S DT2=+$H
 S TIPPD=$S($$^W4TIPPD(DT2):1,$$TIPNO^W4TIPPD(DT2):-1,1:0)
 S %SCRN=$S($$SUPER^W3PRM!$$NOMAM^W4PRM:"W4TOTS",$$MATB^W4PRM:"W4TOTMT",TIPPD=1:"W4TOT",TIPPD=-1:"W4TOTNO",1:"W4TOTT")
 W "SCRN="_%SCRN
 Q
 ;
 ;
M ;
 S GL="^SHP(""W4TOTs"")"
 ;
 K MM
 F I=1:1 Q:'$D(@GL@(I))  D
 .S ST=$G(^(I))
 .F J=1:1:99 I ST[J S MM(J)=""
 ;
 F J=1:1:99 I '$D(MM(J)) W J_","
Q









