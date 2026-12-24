W4SHOWTB ; [ 09.10.14 10:46 ] [ 06.10.14 09:43 ] [
 N (JB,%ARG,%REM,KV) ;
 D CLOSE^W4FIND
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>",!
 ;
 I $G(KV) D
 .W "<span style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"">",!
 . W KV_" "_$$H2U^%L1FRM($G(@$$^W4GL("SUGS")@(KV)))
 .W "</span>",!
 .W "<br><br>",!
 ;
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
  S N="" F  S N=$O(@$$^W4GL("LKH")@(N)) Q:N=""  Q:N>999  D
 .I $G(KV),$$SUGL^W4L(N)'=KV Q
  .W "<tr>"
  .  W "<td>"_N_"</td>"
  .  S NMTB=$G(@$$^W4GL("LKH")@(N))
  .  I NMTB?1N.N S NMTB=NMTB_" ogley"
  .  W "<td>"_$$H2U^%L1FRM(NMTB)_"</td>"
  .  W "<td> [ "_$$H2U^%L1FRM($$SUGL1^W4L(N))_" ] </td>"
  .W "</tr>",!
 W "</table>",!
 W "<br>"
 W "</div>",!
 Q
