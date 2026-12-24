W3KVSDK ; [ 14.02.08 10:00 ] [ 12.02.08 22:55 ] [ 11.02.08 22:26 ]
 N (JB,%ARG)
 I $G(JB)="" W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 W "<div align=""center"" >",!
 W "<table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white"" width=""50%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""14%"">"_$$^%W1DICT("ORDINALNUMBER")_"</th>"
 W "<th width=""14%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""54%"">"_$$^%W1DICT("GROUPNAME")_"</th>"
 W "<th width=""18%"">"_$$^%W1DICT("MOVE")_"</th>"
 W "</tr>",!
 N N,NN,I
 D GL
 ;
 I '$G(%ARG("SWAP")) D
 .K @GL
 .M @GL=@$$^W4GL("P1KVZSID")
 ;
 S NN="",I=0 F  S NN=$O(@GL@(NN)) Q:NN=""  D
 .S N=$G(^(NN)) Q:N=""
 .I $G(@$$^W4GL("W3SUG"))=0 Q
 .W "<tr id=""tr"_N_""""
 .I $D(@GL@(NN,"CUR")) W " style=""background-color:#eaeaea"""
 .W " >" S I=I+1
 .
 .W "<td align=""center"" style=""font-size:12pt;color:white;background-color:gray"" >&nbsp;"_I_"&nbsp;</td>"
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))_"&nbsp;</td>"
 .
 .W "<td align=""center""><table><tr><td><img src=""w3vverx.jpg"" style=""cursor:pointer"" onClick=""Vverx('"_N_"')""/></td>",!
 .W "<tr><td><img src=""w3vniz.jpg"" style=""cursor:pointer"" style=""cursor:pointer"" onClick=""Vniz('"_N_"')"" /></td></tr></table>",!
 .W "</td>",!
 .W "</tr>",!
 W "</div>",!
 Q
 ;
SAVEND(PRM) ;
 N CD
 K @$$^W4GL("P1KVZSID0")
 M @$$^W4GL("P1KVZSID0")=@$$^W4GL("P1KVZSID")
 M @$$^W4GL("P1KVZSID")=@GL
 Q
GL S GL="^[$$^W3MAIN]TMP(JB)"
 Q
SWAP(CD,DRC) ;
 D GL S NST=""
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  K @GL@(N,"CUR") I @GL@(N)=CD S NST=N Q
 Q:'NST
 N A,A0,NST0
 S A=$G(@GL@(NST))
 S NST0=$O(@GL@(NST),DRC) I NST0="" Q
 S A0=$G(@GL@(NST0))
 S @GL@(NST)=A0
 S @GL@(NST0)=A
 S @GL@(NST0,"CUR")=1
 Q
