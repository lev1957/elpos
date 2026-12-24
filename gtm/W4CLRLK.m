W4CLRLK(LK) ; [ 02.03.17 13:51 ] [ 20.01.17 13:30 ] [ 
 S LK=$G(LK)
 S LK=$P(LK,"+")
 S LK=$P(LK,"^")
 S LK=$P(LK,"W")
 S LK=$P(LK,"M")
 Q LK
 
