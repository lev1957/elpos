W4DIVBUT(PRM,CLASS) ; [ 18.12.25 17:05 ] [ 30.03.17 09:56 ] [ 29.03.17 11:14 ] 
  I $G(PRM)="" S PRM="SPB"
  ;
  W "<div dir="""_$$^%W1DIR_""" id=""divbut"" align=""center"" >",!
   W "<table>",!
   W "<tr>",!
   ;
   I PRM["S" D
   .W "  <td>"
   . D BUT("submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",$G(CLASS))
   .W "  </td>"
   .W "<td>&nbsp;</td>"
   ;
   I $G(PRM)["P" D
   .W "  <td>"
   . D BUT("print",$$^%W1DICT("PRINT"),"Print()","color:blue",$G(CLASS))
   .W "  </td>",!
   .W "<td>&nbsp;</td>"
   ;
   I PRM["B" D
   .W "  <td>"
   . D BUT("backid",$$^%W1DICT("BACK"),"Back()","color:red",$G(CLASS))
   .W "  </td>",!
  ;
  W "</tr>",!
  W "</table>",!
  W "</div>",!
 Q
 ;
 ;
BTN(CLASS) ;
 W " <table dir="""_$$^%W1DIR_""" >",!
 W "  <tr>"
 W "   <td>"
    D SBM($G(CLASS))
 W "   </td>"
 W "   <td>&nbsp;</td>",!
 W "   <td>"
    D BACK($G(CLASS))
 W "   </td>"
 W "  </tr>",!
 W " </table>",!
 Q
 ;
 ;
SBM(CLASS) ;
 W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""" "
 I $G(CLASS)'="" W " class="""_CLASS_""" "
 W $$^W4TOUCH_"=""Submit()"" style=""color:green"" />",!
 Q
 ;
BACK(CLASS) ;
 W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" "
 I $G(CLASS)'="" W " class="""_CLASS_""" "
 W $$^W4TOUCH_"=""Back()"" style=""color:red"" />",!
 Q
 ;
BUT(ID,VL,PROC,STYLE,CLASS,DOP)
 I $G(DOP)="" S DOP="wh,22"
 D ROUNDBUT^%W1JS(ID,VL,PROC,$G(STYLE),DOP)
 Q
 
 
 
 
 
 
 
 
 
