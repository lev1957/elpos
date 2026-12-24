WMERR(ER,NMER,LKH) ; [ 30.08.15 09:07 ] [ 12.12.12 09:35 ] [ 22.06.09 18:25 ]
 I $G(ER)="" Q
 S NMER=$G(NMER)
 I '$L(NMER) S NMER=$TR($G(@$$^W4GL("WMMSG")@(ER,1)),"|","-")
 I $L(NMER),$D(LKH) D  Q
 .S NMER=NMER_" - "_LKH
 Q ER_"\"_NMER
