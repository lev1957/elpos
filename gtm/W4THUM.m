W4THUM ; [ 01.04.21 12:22 ] [ 25.12.15 14:23 ] [ 29.09.12 16:59 ] 
 N (JB,%ARG,%REM)
 I $G(JB)="" W " JB number is not defined ! " Q
 S SRCH=$G(%ARG("SRCH"))
 ;
 I $G(%ARG("CDKV"))="" S %ARG("CDKV")="ALL"
 I SRCH="" D PUT^%W1PRM("CDKV",%ARG("CDKV"))
 ;
 W "<div align=""center"" >",!
 W " <table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""70%"">",!
 W "  <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
      W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
  W " >"
 W "   <th width=""10%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "   <th width=""30%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "   <th width=""15%"">"_$$^%W1DICT("PRICE")_"</th>"
 W "   <th width=""15%"">"_$$^%W1DICT("RESTAURANT")_"</th>"
 W "   <th width=""15%"">"_$$^%W1DICT("DELIVERY")_"</th>"
 W "   <th width=""15%"">"_$$^%W1DICT("KIOSK")_"</th>"
 W "  </tr>",!
 N N,NN,I
 D GLP
 ;
 N I S I=0
 K @GLP
 S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .I SRCH?1N.N,N'=SRCH," "_$$SHEM^W4P(N)_" "'[(" "_SRCH_" ") Q
 .I SRCH'="",SRCH'?1N.N,'$$^W1SRCH(SRCH,N) Q
 .I $$SUG^W4P(N)=$G(%ARG("CDKV"))!($G(%ARG("CDKV"))="ALL") D
 ..S @GLP@(N)=$$VL($G(@$$GLTHUM@(N)))
 ;
 S NN="",I=0 F  S NN=$O(@GLP@(NN)) Q:NN=""  D
 .S N=NN Q:N=""
 .W "<tr id=""tr"_N_""""
 . W $$STYLE^W4PRTVW(N)
 .W " >" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 .
 .W "<td align=""center"">"_$J($$MH^W4P(N),2,2)_"</td>",!
 .W "<td align=""center"" >"
 . W "<input type=""checkbox"" id=""rest"_N_""" onClick=""Click('rest','1','"_N_"')"""_$$CHECKED(1,N)_" >"
 .W "</td>"
 .W "<td align=""center"">"
 . W "<input type=""checkbox"" id=""dlv"_N_""" onClick=""Click('dlv','2','"_N_"')"""_$$CHECKED(2,N)_" >"
 .W "</td>"
 .W "<td align=""center"">"
 . W "<input type=""checkbox"" id=""kiosk"_N_""" onClick=""Click('kiosk','3','"_N_"')"""_$$CHECKED(3,N)_">"
 .W "</td>",!
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
CHANGE(PRM) ;
 N GLP,CD,VL,IND D GLP
 S CD=$P(PRM,";") I CD="" Q 0
 S VL=$P(PRM,";",2)
 S IND=$P(PRM,";",3)
 S $P(@GLP@(CD),"\",IND)=VL
 Q 1
 ;
SAVEND ;
 N GLP D GLP
 N N,VL,A
 S N="" F  S N=$O(@GLP@(N)) Q:N=""  D
 .S A=$G(^(N))
 .S VL=$$VL(A)
 .I VL="1\1\1",'$D(@$$GLTHUM@(N)) Q
 .I VL=""!(VL=0),'$D(@$$GLTHUM@(N)) Q
 .S @$$GLTHUM@(N)=VL
 K @GLP
 Q
 ;
GLP S GLP=$$^W4MAIN("TMPPAR")
 Q
 ;
GLTHUM(STAM) ;
 Q $$^W4GL("P1THUM")
 ;
SRCSID(CD) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("P1PARSID")@(%ARG("CDKV"),N)) Q:N=""  I $G(^(N))=CD S OK=N Q
 Q OK
 ;
 ;
CHECKED(IND,PAR) ;
 N VLP S VLP=$$VL($G(@GLP@(PAR)))
 I $P(VLP,"\",IND) Q " checked=""checked"" "
 Q ""
 ;
VL(VLP)
 I VLP=0!(VLP="") S VLP="1\1\1"
 I VLP=1 S VLP="1\0\1"
 I VLP=2 S VLP="0\1\1"
 Q VLP
 ;
NOMSD(PRT) ;
 N A
 S A=$G(@$$GLTHUM@(PRT))
 I A=2 Q 1
 I A["\",$P(A,"\",1)=0 Q 1
 Q 0
 ;
NOMSL(PRT) ;
 N A
 S A=$G(@$$GLTHUM@(PRT))
 I A=1 Q 1
 I $P(A,"\",2)=0 Q 1
 Q 0
 ;
NOKIOSK(PRT) ;
 N A
 S A=$G(@$$GLTHUM@(PRT))
 I $P(A,"\",3)=0 Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
