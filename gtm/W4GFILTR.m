W4GFILTR ; [ 30.06.13 15:24 ] [ 29.06.13 17:51 ] [
 N (JB,%ARG,%REM)
 D MMRKZ^W4MRKG("")
 W "<div dir=""RTL"">",!
 I '$G(%ARG("NOMRK")) D
 .W "<table>"
 . W "<tr>"
 .  S K=0
 .  S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .  .S K=K+1
 .  .W "<td>"_N_" "_$$H2U^%L1FRM(MMRKZ(N))_" "
 .  . S CHECKED=$$CHECKED(K)
 .  . W "<input type=""checkbox"" name=""mrkz"" "_CHECKED_" >"
 .  .W "</td>",!
 .  ;
 . W "</tr>",!
 .W "</table>"
 ;
 I '$G(%ARG("RKZ")) D
 .W "<table>"
 . W "<tr>"
 .  F I=1:1:7 D
 .  .W "<td>"
 .  . W $$^%W1DICT("DAY")_" "_$$^%W1DICT("DAY"_I)
 .  . W "<input type=""checkbox"" name=""days"" "_$$CHECKED1(I)_" >"
 .  .W "</td>"
 .  ;
 . W "</tr>",!
 .W "</table>",!
 ;
 W "<table>",!
  W "<tr>",!
   I '$G(%ARG("NOSIK")) D SIK
   D RIKUZ
   D SHOW
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
CHECKED(K) ;
 I $G(%ARG("MRKZ"))="" Q "checked=""checked"" "
 I ("-"_$G(%ARG("MRKZ"))_"-")[("-"_K_"-") Q "checked=""checked"" "
 Q ""
 ;
CHECKED1(I) ;
 I $G(%ARG("DAYS"))="" Q " checked=""checked"" "
 I $G(%ARG("DAYS"))[I Q " checked=""checked"" "
 Q ""
 ;
CHECKED2(STAM) ;
 I $G(%ARG("RKZ")) Q " checked=""checked"" "
 Q ""
 ;
CHECKED3(STAM) ;
 I $G(%ARG("SIK")) Q " checked=""checked"" "
 Q ""
 ;
SIK ;
   W "<td>"
      W $$^%W1DICT("TOTALSONLY")
      W "<input type=""checkbox"" id=""sik"" "_$$CHECKED3_" >"
   W "</td>",!
 Q
RIKUZ ;
   W "<td>"
      W $$^%W1DICT("CONCPERDATE")
      W "<input type=""checkbox"" id=""rkz"" "_$$CHECKED2_" >"
   W "</td>",!
 Q
SHOW ;
   W "<td>"
      D ROUNDBUT^%W1JS("SHOW",$$^%W1DICT("SHOW"),"ShowGFltr()","color:green","wh,22,,,11")
   W "</td>",!
 Q
