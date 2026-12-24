W3CTY ; [ 23.12.25 05:23 ] [ 30.10.10 08:01 ] [ 22.09.10 13:51 ] 
 N (JB,%ARG)
 D GL D GETCITY
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3CTY","%ARG=[%ARG")
 ;
 W "<div align=""center"" >",!
 ;
 ;;W "W1JB="_$$^%W1JB_" %ARG(MSD)="_$G(%ARG("MSD")),!
 W "<table id=""TblCty"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
  W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
  W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
  W " >"
   W "<th width=""80%"">"_$$^%W1DICT("CITYNAME")_"</th>"
   W "<th >"_$$^%W1DICT("SIGN")_"</th>"
  W "</tr>",!
 ;
 N N,I,A
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .S A=$G(^(N))
 .W "<tr id=""trcty"_N_""" >" S I=I+1
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM(A)_"&nbsp;</td>"
 .
 .W "<td align=""center""><input type=""checkbox"" id=""chcty"_N_""" onClick=""OnClickTbl('"_N_"','TblCty','trcty','chcty')"" /></td>"
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
GL ;
 S GL=$$^W4MAIN("TMPCTY")
 Q
 ;
GETCITY ;
 N I,N,COUNTRY,CTY
 D GL K @GL S I=0
 D TMPNO
 S COUNTRY=$$COUNTRY^W3R(%ARG("MSD")) Q:COUNTRY=""
 S N="" F  S N=$O(^[$$^W3MAIN]P1STREET(COUNTRY,N)) Q:N=""  D
 .S CTY=$$INVH^%L1FRM(N)
 .I $D(@$$^W4MAIN("TMPNO")@(N)) Q
 .Q:CTY["%"
 .S I=I+1
 .S @GL@(I)=CTY
 Q
 ;
TMPNO ;
 N N,NM,NMI K @$$^W4MAIN("TMPNO")
 S N="" F  S N=$O(@$$^W4MAIN("TMPIR")@(N)) Q:N=""  D
 .S NM=$P(^(N),"\") Q:NM=""
 .S NMI=$$INVH^%L1FRM(NM)
 .S @$$^W4MAIN("TMPNO")@(NMI)=""
 Q
 
 
 
 
