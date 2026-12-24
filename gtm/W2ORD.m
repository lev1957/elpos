W2ORD ; [ 25.04.07 10:18 ] [ 24.04.07 18:57 ] [ 23.04.07 20:45 ]
 W "<p></p><p></p>",!
 W "<form method=""post"" target=""_self"">",!
 W "<table border=""1"" dir="""_$S($$^%W1LNG="H":"RTL",1:"LTR")_""">",!
 W "<tr>",!
 W "  <td>picture</td><td>"_$$INP("NORD","",10)_"</td>",!
 W "<tr>",!
 W "  <td>"_$$INPD("DATE")_"</td>",!
 W "  <td>"_$$INP("AIRLINE")_"</td>",!
 W "  <td>"_$$INP("FLIGHTNO")_"</td>",!
 W "  <td>"_$$INPT("DEPARRTM")_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "  <td colspan=""2"">"_$$INP("SURNAME",146)_"</td>",!
 W "  <td>"_$$INP("INITIAL","",8)_"</td>",!
 W "  <td><table>",!
 W "     <tr>",!
 W "        "_$$INP1("MR",18),!
 W "        "_$$INP1("MRS",18),!
 W "     </tr>",!
 W "     <tr>",!
 W "         "_$$INP1("MISS",18),!
 W "         "_$$INP1("MSTR",18),!
 W "     </tr>",!
 W "    </table>",!
 W "  </td>",!
 W "<tr>",!
 W "  <td>"_$$INP("TIMEJOBDET")_"</td><td>"_$$INP("TIMEJOBCOMP")_"</td>",!
 W "  <td>"_$$INP("ONOFFJET")_"</td><td>"_$$INP("STANDNO")_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "   "_$$INP1("WCHR")_$$INP1("TERMTRANS"),!
 W "</tr>",!
 W "<tr>",!
 W "   "_$$INP1("WCHS")_$$INP1("UNMIN"),!
 W "</tr>",!
 W "<tr>",!
 W "   "_$$INP1("WCHC")_$$INP1("MAAS"),!
 W "</tr>",!
 W "<tr>",!
 W "   <td colspan=""4"" style=""text-align:center""><h3>"_$$^%W1DICT("LANDSIDE")_"</h3></td>",!
 W "</tr>",!
 W "<tr>",!
 W "   <td>"_$$INP("MSCP")_"</td><td>"_$$INP("UNGD","",6)_"</td><td>"_$$INP("HTLBUS")_"</td><td>"_$$INP("BUS","",11)_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "   <td>"_$$INP("TAXI","",3)_"</td><td>"_$$INP("CARHIRE")_"</td><td>"_$$INP("HEX","",9)_"</td><td>"_$$INP("LTCPBUS")_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "   <td colspan=""4"">"_$$INP("ONWARDFLIGHT")_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "   <td colspan=""4"">"_$$INP("COMMENTS",600)_"</td>",!
 W "</tr>",!
 W "<tr>",!
 W "   <td>"_$$INP("STAFFNO","",4)_"</td>",!
 W "   <td colspan=""3""><table width=""100%"">"
 W "      <tr><td width=""50%"">"_$$INP("STAFFNAME",136)_"</td><td>"_$$INP("AUTHOR",136)_"</td></tr>",!
 W "   </table></td>",!
 W "</tr>",!
 W "</table>",!
 W "<p></p>",!
 W "<input type=""submit"" value="""_$$^%W1DICT("SUBMIT")_""" />",!
 W "</form>",!
 Q
 ;
INP(NAME,WIDTH,DOP) ;
 I '$G(WIDTH) S WIDTH=64
 I '$D(DOP) S DOP=1
 Q $$^%W1DICT(NAME)_$$DOP(DOP)_"<input type=""text"" name="""_NAME_""" style=""width:"_WIDTH_"pt"" value="""_$G(@NAME)_"""/>"
 ;
INP1(NAME,WIDTH) ;
 I '$D(WIDTH) S WIDTH=48
 Q "<td>"_$$^%W1DICT(NAME)_"</td><td><input type=""text"" name="""_NAME_""" style=""width:"_WIDTH_"pt"" /></td>"
 ;
INP2(NAME,WIDTH) ;
 I '$D(WIDTH) S WIDTH=48
 Q "<td""15%"">"_$$^%W1DICT(NAME)_"</td><td width=""15%""><input type=""text"" name="""_NAME_""" style=""width:"_WIDTH_"pt"" /></td>"
 ;
INPD(NAME) ;
 N FLD S FLD=$$^%W1DICT(NAME)_"&nbsp;"
 S FLD=FLD_"<input type=""text"" name="""_NAME_"dd"" style=""width:16pt"" />&nbsp;"
 S FLD=FLD_"<input type=""text"" name="""_NAME_"mm"" style=""width:16pt"" />&nbsp;"
 S FLD=FLD_"<input type=""text"" name="""_NAME_"yy"" style=""width:16pt"" />&nbsp;"
 Q FLD
 ;
INPT(NAME) ;
 N FLD S FLD=$$^%W1DICT(NAME)_"&nbsp;"
 S FLD=FLD_"<input type=""text"" name="""_NAME_"hh"" style=""width:16pt"" />&nbsp;"
 S FLD=FLD_"<input type=""text"" name="""_NAME_"mn"" style=""width:16pt"" />&nbsp;"
 Q FLD
 ;
DOP(N) ;
 N J,SP S SP="" F J=1:1:N S SP=SP_"&nbsp;"
 Q SP
