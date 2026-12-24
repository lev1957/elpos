W4MLKOT(HD,PRT) ; [ 16.07.14 18:00 ] [ 13.04.14 14:42 ] [
 S PRT=$G(PRT)
 W "<table dir="""_$$^%W1DIR_""" width=""98%"" >",!
  W "<tr>",!
   W "  <td width=""24%"">",!
    W "&nbsp;"
   W "  </td>",!
   W "  <td style=""text-align:center; font-weight:bold"">",!
    S PRT1="" I $G(PRT) S PRT1=$$MLNAME^W4MLPRT(PRT)
    W $$^%W1DICT(HD,PRT1_" "_PRT)
   W "  </td>",!
   W "  <td width=""12%"" "_$$INV^%W1ALIGN_" >",!
    D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:green","wh,22")
   W "  </td>",!
   W "  <td width=""12%"" "_$$INV^%W1ALIGN_" >",!
    D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
   W "  </td>",!
  W "</tr>",!
 W "</table>",!
 Q
