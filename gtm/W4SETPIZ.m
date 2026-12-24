W4SETPIZ(STPAR) ; [ 26.04.20 14:06 ] [ 23.06.14 14:15 ] [ 14.06.14 19:08 ] [
 N SET S SET=$P($G(STPAR),";") I $E(SET)'="A" Q 0
 I SET="" Q 0
 N NM S NM=$G(@$$^W4GL("P1SETA")@($E(SET,2,6)))
 I NM["[]" Q 4
 I NM'["()",NM'[")(" Q 0
 Q 2
 
