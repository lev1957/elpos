W4ZOOMRP(FLZOOM,DAT1,DAT2) ;  [ 17.04.14 08:27 ] [ 07.12.11 19:12 ] [
 N N
 ;
 W "<br /><br />",!
 W "<table dir="""_$$^%W1DIR_"""><tr style=""font-size:"_$$^W3FSZ(12)_""">"
 W " <td>&nbsp;"_$$^%W1DICT("MEDATE")_"&nbsp;</td><td "_$$STYLEBLACK_">"_DAT1_"</td>"
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;"_$$^%W1DICT("ADDATE")_"&nbsp;</td><td "_$$STYLEBLACK_">"_DAT2_"</td>"
 W "</tr></table>",!
 ;
 D INIT^W4ZOOM
 ;
 W "<br>",!
 W "<a href="""_PATHW_FLZOOM_".zip"" >Download File for Zoom ( "_FLZOOM_".zip )</a>",!
 W "<br><br>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" cellspacing=""0"" border=""1"">",!
 W " <tr "_$$STYLEBLACK_" >",!
 W "  <th>&nbsp;"_$$^%W1DICT("KINDOFDOCUMENT")_"&nbsp;</th>",!
 W "  <th>&nbsp;"_$$^%W1DICT("TOTQN")_"&nbsp;</th>",!
 W "  <th>&nbsp;"_$$^%W1DICT("TOTSUM")_"&nbsp;</th>",!
 W " </tr>",!
 ;
 S TEMP=$$^W4MAIN("TEMP")
 S SKAM=$P($G(@TEMP),"\")
 S SSUM=$P($G(@TEMP),"\",2)
 ;
 F SH=1:1 Q:'$D(@TEMP@(SH))  D
 .S A=$G(^(SH))
 .W "<tr>"
 . F J=1:1:$L(A,"\") D
 .. W "<td>&nbsp;"_$P(A,"\",J)_"&nbsp;</td>"
 .W "</tr>",!
 ;
 W "<tr>"
 W "<td>&nbsp;</td>"
 W "<td "_$$STYLEBLACK_" >&nbsp;"_SKAM_"&nbsp;</td>"
 W "<td "_$$STYLEBLACK_" >&nbsp;"_$J(SSUM,2,2)_"&nbsp;</td>"
 W "</tr>",!
 W "</table>",!
 ;
 W "<div id=""divbut"">"
 W "<br /><br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>",!
   W "<td>&nbsp;</td>",!
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 ;
 Q
 ;
STYLEBLACK(STAM) ;
 Q " style=""color:black;font-weight:bold"""
