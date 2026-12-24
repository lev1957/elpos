W4MSGAI ; [ 23.03.25 17:14 ] [ 14.07.19 12:21 ] [ 15.11.18 09:51 ] 
 N (JB,%ARG,%REM)
 N TXT,I
 S TXT=$G(%ARG("TXT"))
 D PUT^%W3DEB("W4MSGAI","TXT=TXT")
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<br>",!
 W " <span style=""color:red; font-size:"_$$^W3FSZ(16)_""" >"_$$^%W1DICT("WARNING")_"</span>"
 W " <br><br>"
 W " <table>",!
 ;
 S EQ1=0,ERR=0
 ;
 F I=1:1:$L(TXT,";") D
 .S CPL=$P(TXT,";",I)
 .S SET=$P(CPL,":")
 .S IND=$P(CPL,":",2)
 .S EQ=$P(CPL,":",3) I EQ S EQ1=1
 .S MAX=$P(CPL,":",4)
 .D PUT^%W3DEB("W4MSGAI","EQ"_I_"=EQ")
 .Q:SET=""
 .W "  <tr>",!
 . W "   <td >"
 .  W "<span style=""text-decoration:underline;font-size:"_$$^W3FSZ(16)_";font-weight:bold;color:brown"">"
 .   W $$H2U^%L1FRM($$NMSET^W3SET(SET))
 . W "</span>"
 . W "<br><span style=""color:red;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
 . I IND=0 W " "_$$^%W1DICT("ITEMSNOTCHOICED")
 . I +IND=.5 W " "_$$^%W1DICT("CHOICENOTFULL")
 . I IND=2 W " "_$$^%W1DICT("QNTOOMUCH")
 . I +IND=3 W " "_$$^%W1DICT("CHOICENOTFULL")
 . W "</span>",!
 . W "   </td>"
 .W "  </tr>",!
 .I EQ=1 D
 ..W "<tr>"
 .. W "<td>"
 ..  ;;N QNMAX S QNMAX=$$QNMAXN^W3SET(SET)
 ..  W $$^%W1DICT("CHOICEEXACTLY",MAX) S ERR=1
 .. W "</td>",!
 ..W "<tr>",!
 .I EQ=2 D  ; --- MINIMUM
 ..W "<tr>"
 .. W "<td>"
 ..  W $$^%W1DICT("CHOICEMINIMUM",MAX) S ERR=1
 .. W "</td>",!
 ..W "<tr>",!
 ;
 W " </table>",!
 W " <br><br>",!
 ;
 D
 .W "<input type=""button"" class=""btn"" style=""color:green"" value="""_$$^%W1DICT("SUBMIT")_""" "
 .W " "_$$^W4TOUCH_"=""Submit()"" "
 .W ">"
 .W "&nbsp;&nbsp;&nbsp;"
 .W "<input type=""button"" class=""btn"" style=""color:red"" value="""_$$^%W1DICT("CLOSE")_""" "
 .W " "_$$^W4TOUCH_"=""Cancel()"" "
 .W ">"
 ;;D
 .W "&nbsp;&nbsp;&nbsp;"
 .W "<input type=""button"" class=""btn"" style=""color:red"" value="""_$$^%W1DICT("CLOSE")_""" "
 .W " "_$$^W4TOUCH_"=""Cancel()"" "
 .W ">"
 W "</div>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
