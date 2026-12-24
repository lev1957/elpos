W4CONFL ;  [ 28.05.13 11:56 ] [
 N (JB,%ARG,%REM)
 N TXT,I
 S TXT=$G(%ARG("TXT"))
 D PUT^%W3DEB("W4CONFL","TXT=TXT")
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W " <table>",!
 ;
 S EQ1=0
 F I=1:1:$L(TXT,"^") D
 .S CHAST=$P(TXT,"^",I)
 .S CD=$P(CHAST,"|"),PRM=$P(CHAST,"|",2)
 .W "  <tr><td>&nbsp;</td></tr>",!
 .W "  <tr>",!
 . W "   <td style=""color:black;font-size:"_$$^W3FSZ(14)_";font-weight:bold"">"
 .  W CD_" "_$$H2U^%L1FRM($$SHEM^W4P(CD))
 .        W "<br>",!
 .        W "<span style=""font-size:"_$$^W3FSZ(12)_";color:red;font-weight:bold;text-decoration:underline"">"
 .          W $$^%W1DICT("CONFLICTWITHITEMS"),!
 .        W "</span>",!
 . W "   </td>"
 .W "</tr>",!
 .F J=1:1:$L(PRM,"~") D
 ..S PARSET=$P(PRM,"~",J)
 ..S PAR=$P(PARSET,";")
 ..S NSET=$P(PARSET,";",2)
 ..Q:NSET=""
 ..W "  <tr>",!
 .. W "   <td style=""color:brown;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
 ..  W "&nbsp;&nbsp;"_PAR_" "_$$H2U^%L1FRM($$SHEM^W4P(PAR))
 .. W "<br><span style=""color:green;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
 ..  W "&nbsp;&nbsp;&nbsp;&nbsp;"_$$^%W1DICT("SET",NSET)_" : "_$$H2U^%L1FRM($$NMSET^W3SET(NSET))
 .. W "</span>",!
 .. W "   </td>"
 ..W "  </tr>",!
 ;
 W " </table>",!
 W " <br><br>",!
 ;
 W "<input type=""button"" class=""btn"" style=""color:red"" value="""_$$^%W1DICT("CLOSE")_""" "
 W " "_$$^W4TOUCH_"=""Back()"" "
 W ">"
 W "</div>",!
 Q
