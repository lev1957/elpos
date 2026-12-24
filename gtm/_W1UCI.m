%W1UCI(JB) ; [ 24.03.20 08:58 ] [ 14.09.17 11:28 ] [ 02.02.11 06:57 ] 
 N MSD ;
 S MSD=$G(%ARG("MSD"))
 I 'MSD S MSD=+$G(^[$$^W3MAIN]W3LINK(+JB))
 I 'MSD S MSD=$$GETP^%W1PRM("MSD")
 I 'MSD Q $$^W3MAIN
 Q $$TV(MSD)
 ;
TV(MSD) ;
 I '$D(^[$$^W3MAIN]UCI(MSD)) Q $$^W3MAIN
 Q ^[$$^W3MAIN]UCI(MSD)
 
 
 
 
 
 
 
 
