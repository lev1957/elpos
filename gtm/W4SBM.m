W4SBM ; [ 28.09.25 08:04 ] [ 11.08.20 06:27 ] [ 15.12.17 11:49 ] 
  N (JB,%ARG)
  D ^W4BTN("SUBMIT","Submit('"_$G(%ARG("W4SBM"))_"')","GREEN")
 Q
 ;
SBMBCK(FSZ,WD,PRINT) ;
 N STYLE S STYLE=" style="""
 I $G(FSZ) S STYLE=STYLE_"font-size:"_$$^W3FSZ(FSZ)_";"
 I $G(WD) S STYLE=STYLE_"width:"_WD_";"
 S STYLE=STYLE_""""
 W " <table dir="""_$$^%W1DIR_""" "_STYLE_">",!
 W "  <tr>"
 W "   <td>"
      D W4SBM
 W "   </td>"
 ;
 W "<td width=""7%"">&nbsp;</td>"
 ;
 W "   <td>"
      D ^W4BCK
 W "   </td>"
 W "  </tr>",!
 W " </table>",!
 Q
 
 
 
 
 
 
 
 
 
