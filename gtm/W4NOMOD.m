W4NOMOD(HZM) ; [ 27.09.17 11:23 ] [ 24.02.17 19:51 ] [ 22.02.17 23:03 ] 
 N (JB,%ARG,%REM,HZM)
 F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  D
 .S A=$G(^(I))
 .I A'["\@@" D
 ..S $P(^(I),"\",10)="@@@+"
 ..;;I '$$NOLELO^W4PRM D  ; -- 27/09/17 --> COMMENT
 ...S $P(^(I),"\",8)="[dqtcd `ll] "_$P(@$$^W4ORD@(HZM,I),"\",8)
 .
 .S N1="" F  S N1=$O(@$$^W4ORD@(HZM,I,N1)) Q:N1=""  I N1 S A=$G(^(N1)) D
 ..I A'["\@@" S $P(^(N1),"\",10)="@@@+"
 ..S N2="" F  S N2=$O(@$$^W4ORD@(HZM,I,N1,N2)) Q:N2=""  I N2 S A=$G(^(N2)) D
 ...I A'["\@@" S $P(^(N2),"\",10)="@@@+"
 Q
 
 
 
 
 
 
