W3SETVW(SET) ; [ 08.10.14 14:53 ] [
 ; --- %ARG("SETKIND")=1 - SET PRITIM TO B/L ; =2 - TO REPORT
 ; --- %ARG("SETKIND")=3 - SET PRITIM TO SALE
 N (JB,%ARG,SET)
 I '$G(JB) W " JB number is not defined ! " Q
 D PUT^%W3DEB("W3SETIDK","%ARG=[%ARG")
 ;
 D GL
 S SETKIND=$$SETKIND
 ;
 D PUT^%W1PRM("SET",SET)
 I $G(%ARG("SETKIND")) D PUT^%W1PRM("SETKIND",%ARG("SETKIND"))
 ;
 K @GL
 M @GL=@$$GLSET@(SET)
 ;
 W "<div align=""center"" >",!
 W "<table dir="""_$$^%W1DIR_""" width=""90%"">",!
 W " <tr style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_";text-align:center"" >"
  W " <td colspan=""3"">"
  I SETKIND=1 D
  .W $$^%W1DICT("SETITEMSTABLE")
  I SETKIND=2 D
  .W $$^%W1DICT("SETREPORTTABLE")
  I SETKIND=3 D
  .W $$^%W1DICT("SETITEMSTOSALE")
  ;
  W "&nbsp;&nbsp;&nbsp;"
  W "<input type=""button"" value="""_$$^%W1DICT("CLOSE")_""" "
  W " style=""color:red"" onClick=""Close()"" >"
  W "</td>",!
 W "</tr>",!
 ;
 W " <tr>"
 W "  <td>"_$$^%W1DICT("SETNAME")_"&nbsp;:"
  W "  <span style=""font-weight:bold""> "_$$SETNAME_"</span>"
 W "  </td>"
 ;
 I SETKIND=1 D
 .W "  <td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("SETMAX")_"</td>"
 .W "  <td dir=""LTR"" style=""font-weight:bold;width:10%"" >"
 .W $$QNMAX
 .W "  </td>",!
 ;
 W " </tr>",!
 ;
 W "</table>",!
 ;
 ;
 W "<table id=""TblSet"" dir="""_$$^%W1DIR_""" border=""1"" "
  W " cellspacing=""0"" width=""100%"" "
  W " style=""background-color:white;color:black"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""12%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 I SETKIND=1 D
 .W "<th width=""12%"">"_$$^%W1DICT("ADDPRICE")_"</th>"
 .W "<th width=""12%"">"_$$^%W1DICT("QNDEF")_"</th>"
 I SETKIND=2!(SETKIND=3) D
 .W "<th width=""12%"">"_$$^%W1DICT("PRICE")_"</th>"
 ;
 W "</tr>",!
 ;
 N N,I
 D CRGL1
 ;
 S NP="",I=0 F  S NP=$O(@GL1@(NP)) Q:NP=""  D
 .S N=$G(^(NP)) Q:N=""
 .S I=I+1
 .W "<tr id=""trset"_N_""" "
 .W ">"
 .
 .W "<td id=""cd"_N_""" "
 .W ">&nbsp;"_N_"&nbsp;</td>",!
 .
 .W " <td align=""center"">&nbsp;"
 . W " <span id=""name"_N_""">"_$$H2U^%L1FRM($$SHEM^W4P(N))_"</span>"
 .W " &nbsp;</td>",!
 .
 .W "<td align=""center"" dir=""LTR"">"
 . I $$SETKIND=1 D
 .. W $J($$MHSET(SET,N),2,2)
 . I $$SETKIND=2!($$SETKIND=3) D
 .. W $J($$MH^W4P(N),2,2)
 .W "</td>",!
 .
 .I SETKIND=1 D
 ..W "<td align=""center"" dir=""LTR"" >"
 ..W $$QNSET(SET,N)
 ..W "</td>",!
 .
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
GL S GL="^[$$^W3MAIN]TMPVW($$^%W1JB)"
 Q
GL1 S GL1="^[$$^W3MAIN]TMPVW1($$^%W1JB)"
 Q
GL2 S GL2="^[$$^W3MAIN]TMPVW2($$^%W1JB)"
 Q
 ;
NMSET(NN) Q $P($G(@$$GLSET@(NN)),"\")
 ;
QNMAX(STAM) D GL Q $P($G(@GL),"\",2)
 ;
SETNAME(STAM) D GL Q $$H2U^%L1FRM($P($G(@GL),"\"))
 ;
MHSET(SET,PAR) ;
 N A S A=""
 I $$SETKIND=1 S A=$G(@$$^W4GL("MHSET")@(SET,PAR))
 I $$SETKIND=2!($$SETKIND=3) S A=$J($$MH^W4P(PAR),2,2)
 I A="" Q "&nbsp;"
 Q A
 ;
QNSET(SET,PAR) ;
 N A S A=$G(@$$^W4GL("QNSET")@(SET,PAR))
 I 'A Q "&nbsp;"
 Q A
 ;
 ;
CRGL1 ;
 D GL,GL1,GL2
 K @GL1,@GL2
 N N,NP,I S I=1,NP=0
 ;
 I $$SETKIND=2!($$SETKIND=3) D  Q
 .S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..S NP=NP+1,@GL1@(NP)=N
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S NP=+$G(^(N))
CC .I $D(@GL2@(NP)) S NP=NP+1 G CC
 .S @GL2@(NP)=N
 ;
 S I=0
 S N="" F  S N=$O(@GL2@(N)) Q:N=""  D
 .N CD S CD=$G(^(N)) Q:N=""
 .S I=I+1,@GL1@(I)=CD S @GL@(CD)=I
 ;
 K @GL2
 Q
 ;
 ;
GETTMPAI ;
 S TMPAI=$$^W4MAIN("TMPAI") K @TMPAI
 N N S N="" F  S N=$O(@$$^W4GL("P1EZA")@(N)) Q:N=""  I $D(@$$^W4GL("P1EZA")@(N,"A"_SET)) S @TMPAI@(N)=""
 S N="" F  S N=$O(@$$^W4GL("P1EZT")@(N)) Q:N=""  I $D(@$$^W4GL("P1EZT")@(N,"A"_SET)) S @TMPAI@(N)=""
 Q
 ;
GLSET(STAM) ;
 N SETKIND
 S SETKIND=$$SETKIND
 I SETKIND=1 Q $$^W4GL("P1SETA")
 I SETKIND=3 Q $$^W4GL("P1SETM")
 Q $$^W4GL("P1SET")
 ;
SETKIND(STAM) ;
 I $G(%ARG("SETKIND")) Q %ARG("SETKIND")
 I $$GET^%W1PRM("SETKIND") Q $$GET^%W1PRM("SETKIND")
 Q 1
 ;
INIT ;-- IF FIRST
 K MSD D ^%W1ARG
 D CLR
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 Q
 ;
CLR ;
 D KILL^%W1PRM("SET")
 D GL,GL1,GL2
 K @GL,@GL1,@GL2
 D KILL^%W1PRM("NEWSET")
 Q
 ;
