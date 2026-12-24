W4EMPL ; [ 06.04.22 14:37 ] [ 30.10.10 08:12 ] [ 19.04.10 20:14 ] 
 N (JB,%ARG,SRCH)
 D GL
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W4EMPL","%ARG=[%ARG & SRCH=SRCH")
 W "<div align=""center"" >",!
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("ITEMSTABLE")_"</span>",!
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""13%"">"_$$^%W1DICT("EMPLCODE")_"</th>"
 W "<th width=""33%"">"_$$^%W1DICT("EMPLNAME")_"</th>"
 W "<th width=""8%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .I $L($G(SRCH)),'$$^W1SRCH(SRCH,N) Q
 .W "<tr id=""trempl"_N_""" >" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$^W4NAME(N))_"&nbsp;</td>"
 .
 .W "<td align=""center""><input type=""checkbox"" id=""chprt"_N_""" onClick=""OnClickTbl('"_N_"','TblPrt','trprt','chprt')"" /></td>"
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
GL ;
 S GL=$$^W4GNAME
 Q
 ;
 
