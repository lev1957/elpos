W4GR ; [ 05.08.23 18:43 ] [ 10.08.21 12:37 ] [ 08.01.19 11:04 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 I $G(%ARG("SHOW"))=0 Q
 ;
 D GL
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 D SORTSUG^W4SPIDK(GL)
 W "<br><br>",!
 ;
 W "<table id=""TblGr"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
  W "<th>"_$$^%W1DICT("GROUPCODE")_"</th>"
  W "<th>"_$$^%W1DICT("GROUPNAME")_"</th>"
  W "<th>"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 ;
 N N,I,TMP S TMP=$$^W4MAIN("TMPGR")
 S GLOBT=$$CRGLOBT^W4SPIDK(GL)
 S N="",N0="",I=0 F  S N0=$O(@GLOBT@(N0)) Q:N0=""  D
 .S N=N0 I '$$^W4VWGR(N) Q
 .I $G(%ARG("SORT"))>1 S N=$G(@GLOBT@(N0)) Q:N=""
 .I $D(@TMP@(N)) Q
 .W "<tr id=""trgr"_N_""" "
 . W $$STYLE^W4FASTGR(N)
 .W ">" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))_"&nbsp;</td>"
 .
 .N ID,PROC S ID="chgr"_N
 .S PROC="OnClickTbl('"_N_"','TblGr','trgr','chgr')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 ;
 K @$$^W4MAIN("VRMT")
 Q
 ;
GL ;
 S GL=$$^W4GL("PARSUG")
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
