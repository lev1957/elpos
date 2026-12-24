W3CHRST ; [ 18.12.25 17:07 ] [ 21.12.17 17:20 ] [ 12.09.17 13:59 ] 
 N (JB,%ARG,%REM)
 N PAD S PAD=6 I $$^W4TABLET=2 S PAD=8
 S MSDR=$$MSDR^W4PRM Q:'MSDR
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 W "<span class=""hdchoice"">"_$$^%W1DICT("CHOICEBRANCH")_"</span>",!
 W "<br><br>"
 ;
 W "<table border=""1"" width=""40%"" class=""menu"" id=""restlist"" "
  W "cellpadding="""_$$^W4KF(PAD)_"px"" "
  W "cellspacing=""1px"" "
  W " style=""background-color:white"" "
 W ">",!
  S N="" F  S N=$O(^[$$^W3MAIN]W3MSDR(MSDR,N)) Q:N=""  D
  .I $$DLVWEB^W4DLVCSR,+N=+MSDR Q
  .S A=$G(^(N))
  .W "  <tr id=""tr"_N_""" onClick=""Click('"_N_"')"" >"
  .N BGCOLOR,COLOR S BGCOLOR="white",COLOR="green"
  .I +N=+$$CUR S BGCOLOR="white",COLOR="red"
  .W "   <td "_$$^%W1ALIGN_" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;background-color:"_BGCOLOR_";color:"_COLOR_";text-align:center;cursor:pointer"" "
  .      W ">"
  .       W $$H2U^%L1FRM($$MSDN^W3R(N))
  .W "   </td>",!
  .W "  </tr>",!
  W " </table>"
 W "<br>"
 ;;D BACK
 W "<br>"
 W "</div>",!
 Q
 ;
 ;
BACK ;
 W " <table dir="""_$$^%W1DIR_""" >",!
 W "  <tr>"
 W "   <td>"
        W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" "
        I $$^W4TABLET=2 W " padding=""7px"" "
        W $$^W4TOUCH_"=""Back()"" style=""color:red"" "
 W "   </td>"
 W "  </tr>",!
 W " </table>",!
 Q
 ;
CUR(STAM) ;
 I $$GETP^%W1PRM("MRKTO") Q $$GETP^%W1PRM("MRKTO")
 Q $$MSD^W3HZMST(JB)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
