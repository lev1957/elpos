W4EMP ; [ 21.06.20 16:09 ] [ 30.10.10 08:11 ] [ 20.04.10 14:48 ] 
 N (JB,%ARG,SRCH)
 D GL
 I '$D(JB) W " JB number is not defined ! " Q
 I $G(%ARG("NOSHOW")) Q
 D PUT^%W3DEB("W4EMP","%ARG=[%ARG & SRCH=SRCH")
 I $D(%ARG("KV")) D PUT^%W1PRM("KV",%ARG("KV"))
 W "<div align=""center"" >",!
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("EMPTABLE")_"</span>",!
 W "<table id=""TblEmp"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""13%"">"_$$^%W1DICT("EMPID")_"</th>"
 W "<th width=""33%"">"_$$^%W1DICT("EMPNAME")_"</th>"
 W "<th width=""33%"">"_$$^%W1DICT("EMPGROUP")_"</th>"
 W "<th width=""8%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .N SUG S SUG=$$SUG(N)
 .I $G(%ARG("CDKV")),%ARG("CDKV")=SUG Q
 .I $G(%ARG("KV")),%ARG("KV")'=SUG Q
 .I $G(%ARG("KV"))="NO",SUG Q
 .;;W "N="_N_" 5",!
 .I $L($G(SRCH)),'$$^W1SRCH(SRCH,N,$$^W4NAME(N)) Q
 .;;W "N="_N_" 6",!
 .W "<tr id=""tremp"_N_""" "
 .I '$$GET1^W4LEVPR(N,"PAIL") W "style=""background-color:pink"" "
 .W ">" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$^W4NAME(N))_"&nbsp;</td>"
 .
 .I '$G(%ARG("SET")) W "<td align=""center"">&nbsp;"_$$SUG1(N)_"&nbsp;</td>"
 .
 .W "<td align=""center""><input type=""checkbox"" id=""chemp"_N_""" onClick=""OnClickTbl('"_N_"','TblEmp','tremp','chemp')"" /></td>"
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
GL ;
 S GL="^[$$^W3MAIN]TMPEMP($$^%W1JB)"
 Q
SUG(EMP) D GL
 Q $P($G(@GL@(EMP)),"\")
 ;
SUG1(EMP) D GL
 N SUG S SUG=$$SUG(EMP)
 I 'SUG Q $$^%W1DICT("NOGROUP")
 Q $$H2U^%L1FRM($G(@$$^W4GL("LEVKVZ")@(SUG)))
 
 
 
