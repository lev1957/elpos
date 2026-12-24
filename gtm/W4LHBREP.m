W4LHB ; [ 29.09.15 10:34 ] [ 24.05.10 11:58 ] [ 26.06.09 10:12 ]
 N LKH S LKH=$G(%ARG("LKH"))
 W "<div align=""center"">",!
 W "<br><br><br>",!
 W "<table border=""0"" style=""padding:10px;border:ridge;2px"" dir="""_$$^%W1DIR_""">"
  D LINE
  W "<tr>"
    W "<td colspan=""2""><table width=""100%"" ><tr>"
     W "<td>" W $$^%W1DICT("CUSTCODE")_"</td>"
     W "<td><input type=""text"" id=""custcd""  maxlength=""14"" size=""14"" value="""_LKH_""" onClick=""this.select()"">"
      W "&nbsp;<img src=""w3filter.jpg"" onClick=""Find('custcd','custcd!','LKH')"" >",!
     W "</td>"
     W "<td>"_$$^%W1DICT("NAME")_"</td>",!
     W "<td align=""right""><input type=""text"" id=""custnm"" size=""30"" value="""_$$H2U^%L1FRM($$LKH^W4L(LKH))_""">"
     W "</td>"
     ;
    W "</tr></table></td>"
  W "</tr>",!
  ;
  W "<tr>",!
    W "<td colspan=""2""><table><tr>"
     W "<td width=""22%"">" W $$^%W1DICT("ADDR")_" : </td>"
     W "<td><input type=""text"" readonly=""readonly"" id=""addr"" size=""45"" value="""_$$H2U^%L1FRM($$KTVM^W4L(LKH))_"""></td>",!
    W "</tr></table></td>",!
  W "</tr>",!
  ;
  W "<tr>",!
   W "<td COLSPAN=""2""><table border=""0"" width=""100%""><tr>",!
    W "<td width=""21%"">" W $$^%W1DICT("BALANCE")_" : </td>"
    W "<td dir=""LTR"" align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" id=""balance"" value="""_$$ITRA^W4L(LKH)_" >"
     W "<input type=""text"" size=""10"" readonly=""readonly"">",!
    W "</td>",!
    W "<td>" W $$^%W1DICT("TODATE")_" : </td>"
    W "<td id=""todate"" dir=""LTR"" align="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >" D ^%W1DAT("DAT") W "</td>",!
   W "</tr></table></td>",!
 W "</tr>",!
 ;
 W "<tr><td colspan=""2"">&nbsp;</td></tr>",!
 ;
 W "<tr><td width=""50%"" align=""center"">"
  W "<select onClick=""ChoiceOption()"">",!
   W "<option value=""0"">"_$$^%W1DICT("CHOICEOPTION")_"</option>",!
   W "<option value=""1"">"_$$^%W1DICT("NEWINVOICE")_"</option>",!
   W "<option value=""2"">"_$$^%W1DICT("SHOWINVOICES")_"</option>",!
  W "</select>",!
  W "</td>",!
  W "<td align=""center"">"
   D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
  W "</td>",!
 W "</tr>",!
 ;
 D LINE
 W "</table>",!
 W "</div>",!
 Q
 ;
TD W "<td width=""30%"">"
 Q
 ;
LINE ;
 W "<tr><td></td><td></td></tr>"
 Q
TEST(LKH) ;
 I $TR(LKH,"-","")?1N.N,$L(LKH)<4 Q "SHORT"
 I $$^W4ISCDLK($$CLR^W4CDLK(LKH)),$$DC^W4L(LKH) Q 1
 I $$^W4ISCDLK($$CLR^W4CDLK(LKH)),'$$DC^W4L(LKH) Q 0
 Q "FIND"
