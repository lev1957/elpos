W4DU2DU1 ; [ 17.08.11 11:12 ] [
 S DUMP=$$^W4GL("DUMP")
 S DUMP1=$$^W4GL("DUMP1")
 K @DUMP1
 S N="" F  S N=$O(@DUMP@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S DAT=$P(A,"|",7)
 .S TIM=$P(A,"|",6)
 .S DT=$$^%L1DC(DAT,3)
 .S TM=TIM*3600+($P(TIM,":",2)*60)
 .S TM=$TR($J(TM,5)," ",0)
 .F I=1:1 Q:'$D(@DUMP1@(DT_TM_I))
 .S @DUMP1@(DT_TM_I)=N
 Q
