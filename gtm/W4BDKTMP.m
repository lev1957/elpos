W4BDKTMP ; [ 25.07.22 06:27 ] [ 21.07.22 21:15 ] [ 01.07.22 19:56 ] 
 N (JB,%ARG,%REM)
 S TMPORD=$$^W4TMPORD
 S TMPORD2=$$^W4MAIN("TMPORD2")
 K @TMPORD2
 ;
 S FIRST=$O(@TMPORD@(""))
 S LAST=$O(@TMPORD@(99999),-1)
 ;
 I FIRST'=1 D SEDER Q
 ;
 S OK=1
 F I=1:1:LAST D  Q:'OK
 .I '($D(@TMPORD@(I))#2) S OK=0 
 ;
 I 'OK D SEDER
 Q
 ;
 ;
SEDER ;
 S K=0
 M @$$^W4MAIN("TMPBDKER")=@TMPORD
 ; 
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N?."-"1N.E D
 .N A S A=$G(^(N)) Q:A=""  Q:$E(A,1,3)="~~~"
 .S K=K+1
 .M @TMPORD2@(K)=@TMPORD@(N)
 .D ^W4SRVTO(TMPORD,N,TMPORD2,K)
 ;
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N?1U.E D
 .I '$D(@TMPORD2@(N)) M @TMPORD2@(N)=@TMPORD@(N)
 ;
 S @TMPORD2=$G(@TMPORD)
 K @TMPORD M @TMPORD=@TMPORD2
 K @TMPORD2
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
