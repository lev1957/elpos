%L1INDTC(STAM) ; [ 15.10.06 14:34 ] [ 12.10.06 11:54 ] [ 09.10.06 19:21 ]
 ;Q $$TV^%L1DEFWS
 I $D(@$$^W4DEVI@($P)) Q +@$$^W4DEVI@($P)
 Q 0
IND(PORT) ;
 Q PORT
P(STAM) ;
 N POS S POS=$$TV^%L1DEFWS
 I POS?.P,$D(devi($P)) Q @$$^W4DEVI@($P)
 I POS="" Q ""
 I $G(^devi3(POS))="",$D(@$$^W4DEVI@($P)) Q @$$^W4DEVI@($P)
 Q +$G(^devi3(POS))
