W4AHP(ST) ; [ 10.11.08 18:16 ] [ 22.11.06 19:55 ] [ 10.03.05 13:40 ] [
 N PAR S PAR=$P(ST,"\")
 I $E(PAR)="-",PAR["%" Q 1
 Q 0
AH(ST) ;
 N PAR S PAR=$P(ST,"\")
 I $E(PAR)="-",PAR["%" Q +$E(PAR,2,25)
 Q 0
