W3ASKITP ; [ 28.04.26 01:35 ] [ 27.05.21 07:23 ] [ 26.08.20 13:00 ] 
 N (JB,%ARG,%REM)
 D ^%W1HD("RCVITPROTOCOL")
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
  W "<br>"
  D BACK
  W "<br><br>",!
  ;;W "<span style=""font-size:"_$$^W3FSZ(16)_""">"
  ;; W $$^%W1DICT("RCVITPROTOCOL")
  ;;W "</span>"
  ;;W "<br><br>"
  S GL=$$^W4GL("W3ASKIT")
  W "<table width=""20%"" border=""1"" cellspacing=""0"" cellpadding=""5"" >",!
   S N="" F  S N=$O(@GL@(N),-1) Q:N=""  D
   .S RES=$G(^(N))
   .W "<tr>"
   .W " <td>"
   .  W $ZD($E(N,1,5),"DD.MM.YY")
   .  W $$NBSP^%L1FRM(3)
   .  W $$T^%L1TIME(+$E(N,6,10))
   .W " </td>"
   .
   .W " <td align=""center"" style=""font-weight:bold"" >"
   .  W $S(RES:"ERROR "_RES,1:"OK")
   .W " </td>"
  .W "</tr>",!
  ;
  W "</table>",!
  ;
  W "<br>"
  D BACK
  W "<br>"
 W "</div>",!
 Q
 ;
 ;
BACK ;
 D ^W4BCK
 Q
 
 
 
 
 
 
 
 
 
