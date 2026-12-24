W4TIPMZ ; [ 18.11.15 18:38 ] [ 19.05.14 18:23 ] [ 25.10.09 09:58 ]
BG N (JB,%ARG,%REM)
  D ^W4IN
  S LDZ=$$^W4FZ(P1DZ)
  S LASTZ=P1DZ_"^"_LDZ
  I '$D(@$$TIPMZ@(LASTZ)) S @$$TIPMZ@(LASTZ)=""
  W "<div align=""center"">",!
  ;
  W "<br />",!
  W "<table style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(16)_";width:100%;height:70px"" dir="""_$$^%W1DIR_""" >"
   W "<tr>",!
   W " <td width=""90%"">&nbsp;</td>",!
   W " <td "_$$INV^%W1ALIGN_" >"
     W "<input type=""button"" class=""btn"" style=""width:100%;height:100%;color:red"" value="""_$$^%W1DICT("EXIT")_""" "_$$^W4TOUCH_"=""Back()"">"
   W " </td>",!
   W "</tr>",!
  W "</table>",!
  ;
  ;;W "<br /><br  />",!
  W " <table dir="""_$$^%W1DIR_""" border=""1"" width=""30%"" cellspacing=""0"">",!
  W "  <tr>",!
  W "   <th width=""50%"">",!
  W "     "_$$^%W1DICT("DATE"),!
  W "   </th>",!
  W "   <th>",!
  W "     "_$$^%W1DICT("TIPMZ"),!
  W "   </th>",!
  W "  </tr>",!
  ;
  S IND="" F  S IND=$O(@$$TIPMZ@(IND),-1) Q:IND=""  D
  .S DT=$P(IND,"^")
  .W "<tr style=""cursor:pointer;height:50px;color:black;font-weight:bold"" "
  .W " "_$$^W4TOUCH_"=""ClickInd('"_IND_"','"_$S(IND=LASTZ:"1",1:"0")_"')"""
  .W " >",!
  .W " <td align=""center"">",!
  . W $ZD(DT,"DD.MM.YY"),!
  .W " </td>",!
  .W " <td>",!
  . W "&nbsp;",$J($$SUMTIP(IND),2,2),"&nbsp;"
  .W " </td>",!
  .W "</tr>",!
  ;
  W " </table>",!
  W "</div>",!
END Q
 ;
 ;
SUMTIP(IND) ;
 N MLZ,SUM S SUM=0
 S MLZ="" F  S MLZ=$O(@$$TIPMZ@(IND,MLZ)) Q:MLZ=""  D
 .S SUM=SUM+$G(^(MLZ))
 Q SUM
 ;
SUMDAY(DT) ;
 N SUM S SUM=0
 N IND S IND=DT_"^"
 F  S IND=$O(@$$TIPMZ@(IND)) Q:IND=""  Q:IND'[(DT_"^")  S SUM=SUM+$$SUMTIP(IND)
 Q SUM
 ;
TIPMZ(STAM) Q $$^W4GL("TIPMZ")
