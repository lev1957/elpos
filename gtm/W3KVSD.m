W3KVSD ; [ 10.08.21 11:59 ] [ 30.10.10 08:03 ] [ 28.03.08 20:17 ] 
 N (JB,%ARG)
 I $G(JB)="" W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 W "<div align=""center"" >",!
 W "<table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""50%"">",!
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
 K @GL
 M @GL=@$$^W4GL("P1KVZSID")
 ;
 S NN="",I=0 F  S NN=$O(@GL@(NN)) Q:NN=""  D
 .S N=$G(^(NN)) Q:N=""
 .I '$$^W4VWGR(N) Q
 .W "<tr id=""tr"_N_""""
 .I $D(@GL@(NN,"CUR")) W " style=""background-color:#eaeaea"""
 .W " >" S I=I+1
 .
 .W "<td align=""center"" style=""font-size:"_$$^W3FSZ(12)_";color:white;background-color:gray"" >&nbsp;"_I_"&nbsp;</td>"
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))_"&nbsp;</td>"
 .
 .W "<td align=""center""><img src=""w3vverx.jpg"" style=""cursor:pointer"" onClick=""Vverx("_I_")""/>",!
 .W "<img src=""w3vniz.jpg"" style=""cursor:pointer"" style=""cursor:pointer"" onClick=""Vniz("_I_")"" />",!
 .W "</td>",!
 .W "</tr>",!
 W "</div>",!
 Q
 ;
SAVEND(PRM) ;
 D GL
 N CD
 K @$$^W4GL("P1KVZSID0")
 M @$$^W4GL("P1KVZSID0")=@$$^W4GL("P1KVZSID")
 M @$$^W4GL("P1KVZSID")=@GL
 Q
GL S GL="^[$$^W3MAIN]TMP(JB)"
 Q
 
