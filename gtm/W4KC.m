W4KC(HZM,IND) ; [ 22.04.25 15:04 ] [ 
 N A S A=$G(@$$^W4ORD@(HZM,"CB","CH",IND))
 Q $$KC(A)
 ;
KC(A) I $P(A,"*",3)="KC" Q 1
 Q 0
