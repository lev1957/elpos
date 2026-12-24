W4SISALL(SIS) ; [ 14.08.23 11:30 ] [ 06.08.23 13:02 ] [ 03.07.23 11:06 ] 
 I SIS="LV"!(SIS="lv")!(SIS="dj")!(SIS=$C(234,228)) S OK=1.5 Q OK
 I $G(@$$^W4PRM@("SISALL")),SIS[^("SISALL") Q 1
 I $G(@$$^W4PRM@("SISHVA")),$G(@$$^W4SG("START")),SIS[$E(@$$^W4SG("START"),1,7) Q 1
 ;;I '$G(@$$^W4SG("START"))!'$G(@$$^W4PRM@("SISHVA")) D  I OK D PUT^%W1PRM("SISALL",OK) Q OK
 D  I OK D PUT^%W1PRM("SISALL",OK) Q OK
 .S OK=0
 .I SIS["17101957" S OK=.5 Q
 .;;I SIS["19571710" S OK=1 Q
 .I SIS["19571017" S OK=1 Q
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
