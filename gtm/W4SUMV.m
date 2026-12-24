W4SUMV(DT1,DT2) ; [ 14.04.12 05:02 ] [ 19.08.11 12:23 ] [ 28.04.09 15:34 ] [
 N (JB,%ARG,%REM,DT1,DT2)
 S OK=1,SUM=0
 S N="" F  S N=$O(@$$^W4GL("DUMP")@(N)) Q:N=""  D
 .S A=$G(^(N)) Q:A=""
 .S TM=$P(A,"|",6),DT=$$^%L1DC($P(A,"|",7),3)
 .I TM<12 S DT=DT-1
 .I DT'<DT1,DT'>DT2 S SUM=SUM+A
 Q SUM
