W4HBMSVT ; [ 03.09.24 16:13 ] [ 30.05.24 10:59 ] [ 21.05.24 11:05 ] 
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style=""font-size:"_$$^W3FSZ(18)_"""center"" >",!
  F I=1:1:5 W "<br>",!
  W $$^%W1DICT("HBMASVVTOKEN"),"<br><br>"
  W "<input type=""text"" id=""token"" style=""font-size:"_$$^W3FSZ(11)_""" size=""150"" >"
  F I=1:1:2 W "<br>",!
  W $$^%W1DICT("REFRESH"),"<br><br>"
  W "<input type=""text"" id=""refresh"" style=""font-size:"_$$^W3FSZ(11)_""" size=""150"" >"
  F I=1:1:2 W "<br>",!
  D ^W4SBMBCK
 W "</div>",!
 Q
 ;
 ;
PUT(PRM) ;
 N TOKEN,REFRESH
 S TOKEN=$P(PRM,"<>") 
 S REFRESH=$P(PRM,"<>",2)
 D SET^W4HBMSTK(TOKEN,REFRESH)
 Q 1
 
 
 
 
 
 
 
 
 
