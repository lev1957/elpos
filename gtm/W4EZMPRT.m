W4EZMPRT ; [ 03.01.16 08:04 ] [ 12.08.14 16:00 ] [ 11.08.14 16:19 ]
 N (JB,%ARG,SRCH)
 Q:$G(%ARG("NOSHOW"))
 I '$D(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W4EZMPRT","%ARG=[%ARG & SRCH=SRCH")
 I $D(%ARG("KV")) D PUT^%W1PRM("KV",%ARG("KV"))
 D TMPEZM
 W "<div align=""center"" >",!
 W "<span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$^%W1DICT("ITEMSTABLE")_"</span>",!
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""100%"" style=""background-color:white;color:black"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""15%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""60%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th width=""15%"">"_$$^%W1DICT("PRICE")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 N N,I
 ;
 N MAIN S MAIN=$$MAIN I MAIN="" W "</table></div>",!
 ;
 D PUT^%W3DEB("W4EZMPRT","MAIN=MAIN")
 Q:MAIN=""
 ;
 N MPR
 N N1 S N1="" F  S N1=$O(@TMPEZM@(MAIN,N1)) Q:N1=""  D
 .N A S A=$G(^(N1))
 .N CD S CD=$P(A,"\") Q:CD=""
 .S MPR(CD)=""
 ;
 S N="",I=0 F  S N=$O(@$$GLMLPAR@(N)) Q:N=""  D
 .N SUG S SUG=$$MLSUGP^W4MLPRT(N)
 .I $G(%ARG("KV")),%ARG("KV")'=SUG Q
 .I $L($G(SRCH)),'$$^W1SRCH(SRCH,N,"","ML") Q
 .I $D(MPR(N)) Q
 .I '$$PRKUP^W4EZMIDK,N=MAIN Q
 .
 .W "<tr id=""trprt"_N_""" >" S I=I+1
 .
 .W "<td id=""cd"_N_""" "
 . W " style=""cursor:pointer"" onClick=""ShowItemCard('"_N_"')"" "
 .W " >&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$MLNAME^W4MLPRT(N))_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$J($$MHAL^W4MLPRT(N),2,2)_"&nbsp;</td>"
 .
 .W "<td align=""center"">"
 . W " <input type=""checkbox"" id=""chprt"_N_""" "
 . W "  onClick=""OnClickTbl('"_N_"','TblPrt','trprt','chprt')"" />"
 .W "</td>"
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
TMPEZM ;
 D TMPEZM^W4EZMIDK
 Q
 ;
MAIN(STAM) ;
 I $L($G(%ARG("MAIN"))) Q $$CODP^W4EZMIDK($G(%ARG("MAIN")))
 I $L($$GETP^%W1PRM("MAIN")) Q $$CODP^W4EZMIDK($$GETP^%W1PRM("MAIN"))
 Q ""
 ;
GLMLPAR(STAM) ;
 Q $$^W4GL("MLPAR")
 
