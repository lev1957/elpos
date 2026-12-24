W4HZMC ; [ 29.03.10 14:34 ] [ 06.02.10 21:14 ] [ 16.01.10 19:26 ]
 W "<div align=""center"">",!
 W "<br><br><br>",!
 D ROUNDBUT^%W1JS("newdoc",$$^%W1DICT("NEWDOCUMENT"),"NewDocument()","color:green","wh,22")
 W "&nbsp;"
 D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 ;
 W "<br /><br />",!
 D LIST
 W "</div>",!
 Q
 ;
LIST ;
 W "<span style=""color:black;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("PRICEOFFERLIST")_"</span>"
 W "<table id=""listinvoices"" border=""1""  width=""80%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "  <tr>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("DOCNUMBER")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("DATE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("DESCRIPTION")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNAME")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TEL1")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TEL2")
 W "   </th>",!
 W "  </tr>",!
 ;
 D GL^W4HZMHC
 S N="" F  S N=$O(@GL@(N),-1) Q:N=""  D
 .W "<tr style=""cursor:pointer"
 .I $G(%ARG("CURLINE")),N=%ARG("CURLINE") D
 ..W ";background-color:yellow;color:black"
 .W """ onClick=""ShowDoc('"_N_"')"">"
 .W " <td>"_N_"</td>"
 .W " <td>"_$$RKV($$DAT^W4HZMHC(N))_"</td>"
 .W " <td>"_$$RKV($$DESCR^W4HZMHC(N))_"</td>"
 .W " <td>"_$$RKV($$LKHNAME^W4HZMHC(N))_"</td>"
 .W " <td>"_$$RKV($$TEL1^W4HZMHC(N))_"</td>"
 .W " <td>"_$$RKV($$TEL2^W4HZMHC(N))_"</td>"
 .W "</tr>",!
 W "</table>",!
 Q
RKV(TXT) ;
 I TXT="" Q "&nbsp;"
 Q TXT
