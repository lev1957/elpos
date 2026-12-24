W4MOTH ; [ 11.08.15 12:48 ] [
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style=""font-size:"_$$^W3FSZ(18)_";"_$$FONTFM^W3CSS_""" >",!
  W "<br><br><br>",!
  W $$^%W1DICT("SIGNITEMS4OTH")
  W "<br><br><br>",!
  D ^W4SBMBCK("")
 W "</div>",!
 Q
 ;
PUTDISC ;
 N TMPOTH S TMPOTH=$$^W4MAIN("TMPOTH")
 N N S N="" F  S N=$O(@TMPOTH@(N)) Q:N=""  I N D SETDISC(N)
 Q
 ;
SETDISC(N) ;
 N VL S VL="100"
 S $P(@$$^W3TMPORD@(JB,N),"~",6)=VL
 D GETCAUSE^W4SCASK("DISCOTH","CAUSEDISC")
 S @$$^W4TMPORD@("HNH",N)=VL_"*"_WHO_"*"_SIBA_"*"_SIBA1_"*"_$H_"**"_$$^W4MYDVN
 Q
 ;
