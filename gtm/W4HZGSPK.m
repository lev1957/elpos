W4HZGSPK ; [ 01.06.17 13:12 ] [ 06.02.11 13:50 ] [ 05.02.11 20:51 ] 
 N (JB,%ARG,%REM)
 D KILL^%W3DEB("W4HZGSPK")
 D PUT^%W3DEB("W4HZGSPK","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 S MSD=$G(%ARG("MSD"))
 I 'MSD S MSD=$$GET^%W1PRM("MSD")
 I 'MSD W " Restaurant number is not defined ! " Q
 ;
 W "<div align=""center"" >",!
 W "<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(16)_""">"_$$^%W1DICT("SUPPLLIST")_"</span>",!
 W "<br />",!
 W "<table id=""TblLkh"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""95%"">",!
 W "<tr id=""trth"" style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)
 W """ >"
 W " <th width=""5%"">"_$$^%W1DICT("ORDINALNUMBER")_"</th>"
 W " <th>"_$$^%W1DICT("SPKNUMBER")_"</th>"
 W " <th>"_$$^%W1DICT("SPKNAME")_"</th>"
 I '$$NOCOLEMAIL D
 .W " <th>"
 .W "  "_$$^%W1DICT("EMAIL")
 .W " </th>"
 I '$$NOCOLTEL1 D
 .W " <th>"
 .W "  "_$$^%W1DICT("TEL1")
 .W " </th>"
 I '$$NOCOLTEL2 D
 .W " <th>"
 .W "  "_$$^%W1DICT("TEL2")
 .W " </th>"
 I '$$NOCOLADR D
 .W " <th>"
 .W "  "_$$^%W1DICT("ADDRESS")
 .W " </th>"
 I '$$NOCOLCITY D
 .W " <th>"
 .W "  "_$$^%W1DICT("CITY")
 .W " </th>"
 W "</tr>"
 ;
 S I=0
 I $G(%ARG("SPK")),$D(@$$^W4MAIN("VRM")@(%ARG("SPK"))) D HZGSP(%ARG("SPK")) G BUT
 ;
 S SSPK1=$$SRCH($G(%ARG("SPK1")),"H")
 S SIR=$$SRCH($G(%ARG("IR")),"H")
 S SSTREET=$$SRCH($G(%ARG("STREET")),"H")
 S SCOMP=$$SRCH($G(%ARG("COMP")),"H")
 S STEL=$$SRCH($G(%ARG("TEL")),"TEL")
 S SPELE=$$SRCH($G(%ARG("PELE")),"TEL")
 S SCITY=$$SRCH($G(%ARG("CITY")),"H")
 S SHOME=$$SRCH($G(%ARG("HOME")))
 S SFLAT=$$SRCH($G(%ARG("FLAT")))
 ;
 D PUT^%W3DEB("W4HZGSPK","SSPK1=SSPK1 & SIR=SIR & STEL=STEL& SCITY=SCITY")
 ;
 S N="" F  S N=$O(@$$^W4MAIN("VRM")@(N)) Q:N=""  D
 .S SPK1=$$NAME^W4SPK(N)
 .S OK=1
 .I SSPK1'?." " D  Q:'OK
 ..I SPK1'[SSPK1 S OK=0
 .
 .S IR=$$IR^W4SPK(N)
 .I SIR'?." " D  Q:'OK
 ..I IR'=SIR S OK=0
 .
 .I $L(STEL) D  Q:'OK
 ..S TELA=$TR($$TELA^W4SPK(N),"-","")
 ..I TELA=STEL Q
 ..S TELB=$TR($$TELB^W4SPK(N),"-","")
 ..I TELB=STEL Q
 ..S PELE=$TR($$PELE^W4SPK(N),"-","")
 ..I PELE'=STEL S OK=0
 .
 .I $L(SPELE) D  Q:'OK
 ..S TELA=$TR($$TELA^W4SPK(N),"-","")
 ..I TELA=SPELE Q
 ..S TELB=$TR($$TELB^W4SPK(N),"-","")
 ..I TELB=SPELE Q
 ..S PELE=$TR($$PELE^W4SPK(N),"-","")
 ..I PELE'=SPELE S OK=0
 .
 .S CITY=$$IR^W4SPK(N)
 .I $L(SCITY) D  Q:'OK
 ..I CITY'=SCITY S OK=0
 .
 .S HOME=$$BAIT^W4SPK(N)
 .I $L(SHOME) D  Q:'OK
 ..I HOME'=SHOME S OK=0
 .
 .S FLAT=$$DIRA^W4SPK(N)
 .I $L(SFLAT) D  Q:'OK
 ..I FLAT'=SFLAT S OK=0
 .
 .D HZGSP(N)
 ;
 W "</table>",!
 W "</div>",!
 W "<br />",!
 W "<br />",!
BUT ;
 W "<div id=""divbut"" align=""center"">",!
 W "<table dir="""_$$^%W1DIR_""">",!
 W "<tr><td>"
  D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
 W "</td>"
 W "<td>"
  D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
 W "</td>"
 W "</tr>",!,"</table>",!
 W "</div>",!
 ;
 Q
HZGSP(N) ;
 S I=I+1
 W "<tr"
 D
 .W " onClick=""OpenSuppl('"_N_"')"" "
 .W " style=""cursor:pointer"" "
 W ">"
 W " <td style=""background-color:#fafad2"">"
 W "     "_I
 W " </td>"
 ;
 W " <td id=""spk"_N_""" >"
 W "     "_N
 W " </td>"
 ;
 W " <td>"
 W "   "_$$RKV($$NAME^W4SPK(N),"H")
 W " </td>"
 ;
 I '$$NOCOLEMAIL D
 .W " <td dir=""LTR"">"
 .W "   "_$$RKV($$EMAIL^W4SPK(N))
 .W " </td>"
 ;
 I '$$NOCOLTEL1 D
 .W " <td dir=""LTR"">"
 .W "   "_$$RKV($$TELB^W4SPK(N))
 .W " </td>"
 ;
 I '$$NOCOLTEL2 D
 .W " <td dir=""LTR"">"
 .W "   "_$$RKV($$PELE^W4SPK(N))
 .W " </td>"
 ;
 I '$$NOCOLADR D
 .W " <td>"
 .W "   "_$$RKV($$KTV2^W4SPK(N),"H")
 .W " </td>"
 ;
 I '$$NOCOLCITY D
 .W " <td>"
 .W "   "_$$RKV($$IR^W4SPK(N),"H")
 .W " </td>"
 ;
 W "</tr>",!
 Q
 ;
 ;
RKV(RKV,PR) ;
 I $G(RKV)="" Q "&nbsp;"
 I $G(PR)="H" Q $$H2U^%L1FRM(RKV)
 Q RKV
 ;
SRCH(SRCH,PR)
 S SRCH=$$CNWEB^%L1FRM(SRCH) I $L(SRCH) D
 .S SRCH=$$SPA^%L1FRM(SRCH)
 .I $G(PR)="TEL" S SRCH=$TR(SRCH,"-!\/_ ","")
 .I $G(PR)="H" S SRCH=$$INVH^%L1FRM(SRCH)
 Q SRCH
 ;
NOCOLCOMP(STAM) ;
 Q $G(%ARG("NOCOL1"))
 ;
NOCOLEMAIL(STAM) ;
 Q $G(%ARG("NOCOL2"))
 ;
NOCOLTEL1(STAM) ;
 Q $G(%ARG("NOCOL3"))
 ;
NOCOLTEL2(STAM) ;
 Q $G(%ARG("NOCOL4"))
 ;
NOCOLADR(STAM) ;
 Q $G(%ARG("NOCOL5"))
 ;
NOCOLCITY(STAM) ;
 Q $G(%ARG("NOCOL6"))
 ;
 ;
SELCITY ;
 W "<select id=""city"">",!
 W "<option value="""">"_$$^%W1DICT("ALLCITIES")_"</option>",!
 N N S N="" F  S N=$O(@$$^W4MAIN("VRMCITY")@(N)) Q:N=""  D
 .W "<option value="""_$$CLWEB^%L1FRM(N)_""">"_$$H2U^%L1FRM($$INVH^%L1FRM(N))_"</option>",!
 W "</select>",!
 Q
 ;
COL ;
 W "<tr><td>"_$$^%W1DICT("EMAIL")_"<td><td><input type=""checkbox"" id=""col2"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("TEL1")_"<td><td><input type=""checkbox"" id=""col3"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("TEL2")_"<td><td><input type=""checkbox"" id=""col4"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("ADDRESS")_"<td><td><input type=""checkbox"" id=""col5"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("CITY")_"<td><td><input type=""checkbox"" id=""col6"" checked=""checked"" /></td></tr>",!
 Q
 ;
KILLVRM ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMCITY")
 Q
 ;
INIT ;
 D KILLVRM
 ;
 D ^W3CSS
 ;
 K @$$^W4MAIN("VRM")
 D
 .N N,GL D GL
 .S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..M @$$^W4MAIN("VRM")@(N)=@GL@(N)
EIN Q
 ;
GL ;
 S GL=$$^W4GL("W4SPK")
 Q
 
