W4STOP ;  [ 16.04.09 14:19 ] [ 09.04.09 14:49 ] [
 K @$$^W4GL("FLAG"),@$$^W4GL("zms"),@$$^W4GL("STLOOP")
 K @$$^W4GL("flag"),@$$^W4GL("flagio")
 D KMSF
 D ^W4STOP1
 K @$$^W4GL("P1INIT")@(+$H)
 M @$$^W4GL("FILE1")=@$$^W4GL("FILE")
 Q
KMSF ;
 N (JB,%REM,%ARG)
 D ^W4KILM
 S N="" F  S N=$O(@$$^W4MAIN("TMPS111")@(N)) Q:N=""  D
 .S MSF=$G(@$$^W4MAIN("TMPS111")@(N,"MSF")) Q:'MSF
 .S PID=$G(@$$^W4MAIN("TMPS111")@(N,"PID")) Q:'PID
 .ZSY "kill "_PID
 .D ^W4HTOFF(MSF) H 3
 .ZSY "kill "_PID
 Q
