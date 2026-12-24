W3DAY(DAT) ; [ 21.03.25 12:59 ] [ 25.04.09 06:53 ] [ 04.12.07 15:10 ] [
 I '$G(DAT) Q ""
 I $D(%W1DAT("NODAY")) Q ""
 N DAY S DAY=$$^%L1DC(DAT,8)
 I DAY<1!(DAY>7) Q " "
 Q $$^%W1DICT("DAY"_DAY)
 
