W4ISCDLK(LKH) ; [ 17.08.25 13:31 ] [ 29.09.15 10:36 ] [
 S LKH=$G(LKH)
 I $L(LKH)<4 Q "SHORT"
 I $TR(LKH,"-.","")?1N.N Q 1
 I $TR(LKH,"-","")?1U.U1N.N Q 1
 Q 0
 
 
 
 
