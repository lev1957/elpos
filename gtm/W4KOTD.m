W4KOTD ; [ 21.04.12 05:45 ] [ 22.03.12 11:13 ] [ 18.12.09 14:26 ] [
 W "<div align=""center"">",!
 W "<br />"
 ;
 W $$^%W1DICT("MSGRULE1")_"<br />",!
 W $$^%W1DICT("MSGRULE2")_"<br />",!
 ;
 W "<br />",!
 W "<table id=""TblPrm"" dir="""_$$^%W1DIR_""" width=""35%"" border=""1"" cellspacing=""0"" style="""_$$FONTFM^W3CSS_""" onMouseDown=""ifrHide('MUST')"" >",!
 ;
 F K=1:1:10 D
 .W "<tr>"
 .W " <td width=""100%"" align=""center"" >"
 .W "  <input type=""text"" id=""TXT"_K_""" size=""39"" maxlength=""39"" value="""_$$VL(K)_""">"
 .W " </td>",!
 .W "</tr>",!
 ;
 W "</table></div>",!
 ;
 Q
 ;
VL(K) ;
 N A S A=$G(@$$^W4GL("P1HOD")@("D",K))
 Q $$H2U^%L1FRM(A)
 ;
SAVE(PRM) ;
 N (%ARG,JB,PRM)
 D PUT^%W3DEB("W4KOTD-SAVE","PRM=PRM")
 K @$$^W4GL("P1HOD")@("D")
 F I=$L(PRM,";"):-1:1 Q:$TR($P(PRM,";",I)," ","")'=""
 S LAST=I
 F I=1:1:LAST D
 .S VL=$P(PRM,";",I)
 .S VL=$$CNWEB^%L1FRM(VL)
 .S VL=$$INVH^%L1FRM(VL)
 .S @$$^W4GL("P1HOD")@("D",I)=VL
 Q 1
