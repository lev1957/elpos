WMCHPRM; ; [ 16.10.20 12:50 ] [ 09.02.15 14:34 ] [ 05.02.15 16:32 ] 
FLIN()
 Q $$DIR_"mychkin"_$$^W4MYDVN
 ;
FLOUT()
 Q $$DIR_"mychkout"_$$^W4MYDVN
 ;
RESTID()
 Q $G(@$$^W4PRM@("MYCH","MSD"))
 ;
VENDID()
 Q 25
 ;
DIR(STAM) ;
 Q $ZDIR_"1/tmp/"
 
