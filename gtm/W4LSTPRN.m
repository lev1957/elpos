W4LSTPRN ; [ 31.03.14 14:25 ] [
 N (JB,%ARG,%REM)
 N TMP S TMP=$$^W4MAIN("TMP")
 K @TMP S I=0
 S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D
 .S I=I+1
