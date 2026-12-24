W4SHOWGR(KV) ; [ 06.10.14 09:43 ] [
 N (JB,%ARG,%REM,KV) ;
 D CLOSE^W4FIND
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>",!
 ;
 W "<span style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"">",!
  W KV_" "_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(KV)))
 W "</span>",!
 W "<br><br>",!
 ;
 W "<table dir="""_$$^%W1DIR_""">",!
  S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  I $$SUG^W4P(N)=KV D
  .W "<tr>"
  .  W "<td>"_N_"</td>"
  .  W "<td>"_$$H2U^%L1FRM($$SHEM^W4P(N))_"</td>"
  .  W "<td>"_$$MH^W4P(N)_"</td>"
  .W "</tr>",!
 W "</table>",!
 W "<br>"
 W "</div>",!
 Q
