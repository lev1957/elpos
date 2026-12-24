W4SPKMHP ; [ 18.09.14 06:09 ] [ 15.09.14 20:29 ] [ 05.08.14 09:29 ]
 N (JB,%ARG,SRCH)
 ; ----------- LEFT WINDOW - ITEMS TABLE ----
 D GLPAR
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W4SPKMHP","%ARG=[%ARG & SRCH=SRCH")
 I $D(%ARG("KV")) D PUT^%W1PRM("KV",%ARG("KV"))
 ;
 W "<div align=""center"" >",!
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("ITEMSTABLE")_"</span>",!
 ;
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W " <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
  W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "  <th width=""13%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "  <th width=""33%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "  <th width=""13%"">"_$$^%W1DICT("PRICE")_"</th>"
 W "  <th width=""8%"">"_$$^%W1DICT("SIGN")_"</th>"
 W " </tr>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GLPAR@(N)) Q:N=""  D
 .I $$NOSHOW(N) Q
 .I $D(@$$^W4MAIN("TMPPAR")@(N)) Q
 .S SUG=$$SUGP(N)
 .I $G(%ARG("KV")),%ARG("KV")'=SUG Q
 .I $G(%ARG("KV"))="NO",SUG Q
 .;;W "N="_N_" 5",!
 .I $L($G(SRCH)),'$$^W1SRCH(SRCH,N,"","ML") Q
 .;;W "N="_N_" 6",!
 .W "<tr id=""trprt"_N_""" >" S I=I+1
 .
 .W "<td id=""cd"_N_""" "
 .W " style=""cursor:pointer"" onClick=""ShowItemCard('"_N_"','ifr',parent,'&BACK=1')"" "
 .W ">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEMPAR(N))_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$J($$MHAL(N),2,2)_"&nbsp;</td>"
 .
 .W "<td align=""center""><input type=""checkbox"" id=""chprt"_N_""" onClick=""OnClickTbl('"_N_"','TblPrt','trprt','chprt')"" /></td>"
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
GLPAR ;
 S GLPAR=$$^W4GL("MLPAR")
 Q
 ;
SUGP(PAR) ;
 Q $$MLSUGP^W4MLPRT(PAR)
 ;
SUG1(PAR) D GLPAR
 N SUG S SUG=$$SUGP(PAR)
 I 'SUG Q $$^%W1DICT("NOGROUP")
 Q $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(SUG)))
 ;
NOSHOW(PAR) ;
 Q 0
 ;
SHEMPAR(PAR) ;
 Q $$MLNAME^W4MLPRT(PAR)
 ;
MHAL(PAR) ;
 Q $$MHAL^W4MLPRT(PAR)
