W4CRTRM ; [ 06.10.24 11:52 ] [ 27.12.14 13:59 ] [
 N (JB,%ARG,%REM)
 W "<br><br>",!
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<table>",!
 W "<tr>"
 W " <td>"
  D BUT("SHOWREADY2TRANSMIT","ShowMovements()")
 W " </td>",!
 ;
 W " <td>"
  D BUT("SEND","Send()","GREEN")
 W " </td>",!
 ;
 W " <td>"
  D BUT("BACK","Back()","RED")
 W " </td>",!
 ;
 W "</tr>",!
 W "</table>",!
 F I=1:1:3 W "<p>&nbsp;</p>",!
 W "<p id=""wait"" dir=""LTR"" align=""center"" style=""display:none;font-size:"_$$^W3FSZ(16)_""">WAIT ...</p>",!
 W "</div>",!
 Q
 ;
 ;
BUT(NM,PROC,COLOR) ;
 W "<input type=""button"" value="""_$$^%W1DICT(NM)_""" "
 W " class=""btn"" "
 I $G(COLOR)'="" W "style=""color:"_COLOR_""" "
 W " onClick="""_PROC_""" "
 W ">",!
 Q
 ;
INIT ;
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GETP^%W1PRM("MSD")
 Q
 
 
 
 
 
