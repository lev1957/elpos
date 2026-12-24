W4CHPRN ; [ 18.12.25 17:05 ] [ 06.09.22 19:41 ] [ 10.08.22 16:01 ] 
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 I '$$DELCHKPRN D
 .W "<span class=""hdchoice"">"_$$^%W1DICT("PRINTWHERE")_"</span>",!
 ;
 I $$DELCHKPRN D
 .W "<span class=""hdchoice"">"_$$^%W1DICT("NOCHECKPRINTERS")_"</span>",!
 ;
 W "<br>"
 W " <table>"
 N PAD S PAD=6 I $$^W4TABLET=2 S PAD=8
 W "<td><table class=""menu"" id=""tbmenu"" cellpadding="""_$$^W4KF(PAD)_"px"" >",!
  ;
  I '$G(%ARG("HSB")) D
  . S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  D
  .. S A=$G(^(N))
  .. D SHOWPRN(N,A)
  ;
  I $G(%ARG("HSB")) D
  . N TMP S TMP=$$^W4MAIN("TMPPRN") K @TMP
  . N N S N="" F  S N=$O(@$$^W4PLUK@(N)) Q:N=""  D
  .. N A S A=$G(^(N)) I $G(^(N))?.P Q
  .. I '$$LP^W4PLUK(N) Q
  .. I A'["dcnr" Q
  .. S @TMP@(N)=$G(@$$^W4PLUK@(N))
  .
  . S N="" F  S N=$O(@TMP@(N)) Q:N=""  D
  .. S A="\\\"_$G(^(N))
  .. D SHOWPRN(N,A)
  W " </table>"
  W "</td>",!
  ;
  W "<td width=""35%"" >"
   D SBMBCK
  W "</td>",!
 W "</tr></table>",!
 W "<br>"
 W "</div>",!
 ;
 D KILL^%W1PRM("SIMUL")
 Q
 ;
 ;
NAMEPRN(A) Q $P(A,"\",4)
 ;
 ;
SBMBCK ;
 W " <table dir="""_$$^%W1DIR_""" >",!
 W "  <tr>"
 W "   <td>"
        W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" "
        I $$^W4TABLET=2 W " padding=""7px"" "
        W $$^W4TOUCH_"=""Submit('1')"" style=""color:green"" "
 W "   </td>"
 W " </tr>",!
 W "<tr><td>&nbsp;</td></tr>",!
 W " <tr>",!
 W "   <td>"
        W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" "
        I $$^W4TABLET=2 W " padding=""7px"" "
        W $$^W4TOUCH_"=""Back()"" style=""color:red"" "
 W "   </td>"
 W "  </tr>",!
 W " </table>",!
 Q
 ;
 ;
DELCHK(PRM) ;
 N PRN K @$$^W4GL("W4NOCHKP")@($$^W4DZ)
 N I F I=1:1:$L(PRM,"&") D
 .S PRN=$P(PRM,"&",I) Q:PRN=""
 .S @$$^W4GL("W4NOCHKP")@($$^W4DZ,PRN)=""
 Q
 ;
DELCHKPRN(STAM) ;
 Q +$G(%ARG("DELCHKPRN"))
 ;
NOCHKPRN(N) ;
 I $$DELCHKPRN,$D(@$$^W4GL("W4NOCHKP")@($$^W4DZ,N)) Q 1
 Q 0
 ;
CHECKED(N) ; 
 I $$NOCHKPRN(N) Q 1
 I $G(%ARG("FIRE")),$$FIRE^W4MDP(N) Q 1
 I $G(%ARG("HSB")),N=$$^W4MYDVN Q 1
 Q 0 
 ;
 ;
SHOWPRN(N,A) ; 
 I $$NAMEPRN(A)["wacn" Q
 W "  <tr id=""tr"_N_""" >"
 W "   <td "_$$^%W1ALIGN_" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" >"
       W "<label for=""chk"_N_""" id=""lbnm"_N_""" " 
       W " style=""cursor:pointer"
        I $$^W4TABLET=2 W ";width:80px;height:80px"
       W """ "
       W ">"
        W $$H2U^%L1FRM($$NAMEPRN(A))
       W "</label>",!
 W "   </td>",!
 
 W "   <td align=""center"">"
 W "    <input type=""checkbox"" name=""chk"" id=""chk"_N_""" "
 I $$CHECKED(N) D
 . W " checked=""checked"" "
 
 ;;W "     onClick=""ClickSmallChk('chk"_N_"','lb"_N_"','lbnm"_N_"','chk',false)"" >"
 W "     onClick=""ClickPrn('chk"_N_"','lb"_N_"')"" >"
 
 W "    <label for=""chk"_N_""" id=""lb"_N_""" name=""lb"" "
 ;;W "     class=""bgbtn"" "
 W "     style=""cursor:pointer"
  I $$^W4TABLET=2 W ";width:80px;height:80px"
 W """> "
  D
   N IMGV S IMGV="w4bonrnd.png"
   I $$CHECKED(N) S IMGV="w4bonrndfull.png"
   W "<img src="""_IMGV_""" >"
  .;;I $$CHECKED(N) W $$SHOWV^W3CSM Q
  .;;W $$SHOWO^W3CSM
 W "    </label>",!
 W "   </td>"
 W "  </tr>",!
Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
