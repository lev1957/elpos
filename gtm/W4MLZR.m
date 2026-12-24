W4MLZR(HZM) ; [ 07.11.08 15:54 ] [ 11.04.02 11:17 AM ] [
 N MLZ S MLZ=$P($G(@$$^W4ORD@(HZM)),"\",18)
 I $G(@$$^W4PRM@("LAST")),$G(@$$^W4PRM@("MLZ")),$G(@$$^W4GL("P1MLZ")@(HZM)) S MLZ=@$$^W4GL("P1MLZ")@(HZM)
 Q MLZ
