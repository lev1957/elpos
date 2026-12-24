W4CHNCNF ; [ 29.03.17 05:52 ] [ 15.03.15 07:36 ] [ 09.03.15 13:26 ] [
 N (JB,%ARG,%REM)
 D W4PRMMDP
 D DIV^W4TAG
 ;
 W "<span style=""font-size:"_$$^W3FSZ(18)_""" >",!
  W $$^%W1DICT("CHOICECONFIGURATION")
 W "</span>",!
 W "<br><br>",!
 ;
 D TBL^W4TAG(2,20,"TblConf","","font-size:"_$$^W3FSZ(18),"border=""1"" ")
 ;
 S CONF="" F  S CONF=$O(@W4PRMMDP@(CONF)) Q:CONF=""  D
  .W "<tr style=""height:80px"">"
  . S BGCOLOR="lightgrey",COLOR="black"
  . I CONF=$G(@W4PRMMDP) S BGCOLOR="red",COLOR="white"
  . W "<td id=""tdconf"_CONF_""" "
  .  W " style=""background-color:"_BGCOLOR_";color:"_COLOR_""" "
  .  W " "_$$^W4TOUCH_"=""ClickConf('"_CONF_"',this)"">"
  .   W $$^%W1DICT("CONF",CONF)
  . W "</td>"
  .W "</tr>",!
 W "</table>",!
 ;
 W "<br><br>",!
 ;
 D BTN^W4DIVBUT("")
 Q
 ;
SBM(CONF) ;
 D W4PRMMDP
 N N,VL S N="" F  S N=$O(@W4PRMMDP@(CONF,N)) Q:N=""  D
 .S VL=$G(^(N))
 .S $P(@$$^W4PRM@("MDP",N),"\",3)=VL
 ;
 S @W4PRMMDP=CONF
 Q
 ;
W4PRMMDP ;
 S W4PRMMDP=$$^W4GL("W4PRMMDP")
 Q
 
