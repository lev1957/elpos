W3LKPRT ; [ 05.08.23 13:00 ] [ 02.12.21 12:25 ] [ 17.01.18 15:38 ] 
 N (JB,%ARG,SRCH)
 D GL
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3LKPRT","%ARG=[%ARG & SRCH=SRCH")
 I $D(%ARG("KV")) D PUT^%W1PRM("KV",%ARG("KV"))
 ;
 W "<div align=""center"" >",!
 ;;W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("ITEMSTABLE")_"</span>",!
 D CHECKALL^W3KVPRT("")
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""13%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""33%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th width=""13%"">"_$$^%W1DICT("PRICE")_"</th>"
 W "<th width=""8%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 ;
 I '$L($G(SRCH)),$$MSG^W4MUCHIT($G(%ARG("KV"))) Q
 ;
 N N,I
 S N="",I=0 F  S N=$O(@GL@(N)) Q:N=""  D
 .I $D(@$$^W4MAIN("TMPPAR")@(N)) Q
 .;;W "N="_N_" 1  SUG="_SUG_"  %ARG(LKH)="_%ARG("LKH"),!
 .S SUG=$$SUG^W4P(N)
 .I $G(%ARG("KV")),%ARG("KV")'=SUG Q
 .;;W "N="_N_" 4",!
 .I $G(%ARG("KV"))="NO",SUG Q
 .;;W "N="_N_" 5",!
 .I $L($G(SRCH)),'$$^W1SRCH(SRCH,N) Q
 .;;W "N="_N_" 6",!
 .
 .W "<tr id=""trprt"_N_""" "
 . W $$STYLE^W4PRTVW(N)
 .W ">" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$J($$MH^W4P(N),2,2)_"&nbsp;</td>"
 .
 .N ID,PROC S ID="chprt"_N
 .S PROC="OnClickTbl('"_N_"','TblPrt','trprt','chprt')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
GL ;
 S GL=$$^W4GL("PAR")
 Q
SUG(PAR) D GL
 Q $P(@GL@(PAR),"**",5)
 ;
SUG1(PAR) D GL
 N SUG S SUG=$$SUG(PAR)
 I 'SUG Q $$^%W1DICT("NOGROUP")
 Q $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(SUG)))
 
 
 
 
 
 
 
 
 
 
