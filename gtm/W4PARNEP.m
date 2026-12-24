W4PARNEP(IND) ; [ 31.08.16 14:13 ] [ 
 N (JB,%ARG,IND)
 S GLPROT=$$^W4GL("P1PRNEW")
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  S DAT=$$^%L1DC($P(IND,"-"),1)
  S TIME=$$T^%L1TIME($P(IND,"-",2))
  S KOT=$$^%W1DICT("MOVINGCODESPROTOCOL",DAT_"<>"_TIME)
  W "<span style=""color:blue;font-size:"_$$^W3FSZ(18)_""">"
   W KOT
  W "</span>",!
  W "<br>"
  ;
  S N="" F  S N=$O(@GLPROT@(IND,"PROT",N)) Q:N=""  I N D
  .S A=$G(^(N))
  .W A,!
  W "<br>",!
  D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W "</div>",!
 Q
 
 
 
 
 
 
