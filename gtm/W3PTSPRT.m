W3PTSPRT ; [ 05.08.23 06:57 ] [ 14.07.16 12:33 ] [ 12.07.16 07:30 ] 
 N (JB,%ARG,SRCH)
 Q:$G(%ARG("NOSHOW"))
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3PTSPRT","%ARG=[%ARG & SRCH=SRCH")
 I $D(%ARG("KV")) D PUT^%W1PRM("KV",%ARG("KV"))
 D GL
 W "<div align=""center"" >",!
 D CHECKALL^W3KVPRT("")
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""10%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""33%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th width=""13%"">"_$$^%W1DICT("PRICE")_"</th>"
 W "<th width=""33%"">"_$$^%W1DICT("ITEMSGROUP")_"</th>"
 W "<th width=""8%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 N N,I
 N MAIN S MAIN=$$MAIN
 D PUT^%W3DEB("W3PTSPRT","MAIN=MAIN")
 ;
 S N="",I=0 F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .N SUG S SUG=$$SUG^W4P(N)
 .I SUG,$G(@$$^W4GL("PARSUG")@(N))=0 Q
 .I $G(%ARG("KV")),%ARG("KV")'=SUG Q
 .I $L($G(SRCH)),'$$^W1SRCH(SRCH,N) Q
 .I MAIN,N=MAIN Q
 .N OK S OK=1
 .
 .I MAIN D
 ..N N1 S N1="" F  S N1=$O(@GL@(MAIN,N1)) Q:N1=""  D:N=$P($G(^(N1)),";")  Q:'OK
 ...N PRM S PRM=$G(%ARG("CDMV2PR")) S OK=0 Q:PRM=""
 ...N J F J=2:1:$L(PRM,";") S CD=$P(PRM,";",J) D
 ....I CD,CD=N S OK=1
 .
 .Q:'OK
 .S OK=1
 .I $D(%ARG("CDMV2AD")) D
 ..N PRM S PRM=%ARG("CDMV2AD")
 ..N J F J=1:1:$L(PRM,";") S CD=$P(PRM,";",J) D
 ...I CD,CD=N S OK=0
 .Q:'OK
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
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SUG1^W4P(N))_"&nbsp;</td>"
 .
 .N ID,PROC
 .S ID="chprt"_N
 .S PROC="OnClickTbl('"_N_"','TblPrt','trprt','chprt')"
 .D ^W4TDCHBX(ID,PROC)
 .
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
GL ;
 S GL="^[$$^W3MAIN]TMPADD(JB)"
 Q
MAIN(STAM) ;
 I $G(%ARG("MAIN"))'="" Q %ARG("MAIN")
 Q $$GET^%W1PRM("MAIN")
 
 
 
