W4PRTSND ; [ 06.10.23 08:13 ] [ 30.12.21 10:56 ] [ 02.12.21 10:47 ] 
 N (JB,%ARG,%REM)
 D KILL^%W3DEB("W4PRTSND")
 D PUT^%W3DEB("W4PRTSND","%ARG=[%ARG")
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
 W "   <th width=""20%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "   <th width=""8%"">"_$$^%W1DICT("PRICE")_"</th>"
 W "   <th width=""20%"">"_$$^%W1DICT("ITEMSGROUP")_"</th>"
 ;
 S N="" F  S N=$O(@$$GLMRK@(N)) Q:N=""  D
 .W "<th> "_N_" "_$$H2U^%L1FRM($G(^(N)))_"</th>"
 ;
 W "  </tr>",!
 N N,NN,I
 D GLP
 ;
 N I S I=0
 K @GLP
 ;
 S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .
 .I SRCH?1N.N,N'=SRCH," "_$$SHEM^W4P(N)_" "'[(" "_SRCH_" ") Q
 .I SRCH'="",SRCH'?1N.N,'$$^W1SRCH(SRCH,N) Q
 .I $$NOSHOW(N) Q
 .I $$SUG^W4P(N)=$G(%ARG("CDKV"))!($G(%ARG("CDKV"))="ALL")!($G(%ARG("CDKV"))="") D
 ..;
 ..S MRK="" F  S MRK=$O(@$$GLMRK@(MRK)) Q:MRK=""  D
 ...I $G(@$$^W4GL("W4PRTSND")@(N,MRK))=0 S @GLP@(N,MRK)=0 Q
 ...S @GLP@(N,MRK)=1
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
 .
 .W "<td align=""center"" style=""color:grey"" >"
 . W "&nbsp;"_$$H2U^%L1FRM($$SUG1^W4P(N))_"&nbsp;"
 .W "</td>"
 .
 .S MRK="" F  S MRK=$O(@$$GLMRK@(MRK)) Q:MRK=""  D
 ..W "<td align=""center"" >"
 .. W "<input type=""checkbox"" id=""p"_N_"m"_MRK_""" "
 ..  W $S($G(@GLP@(NN,MRK))'=0:"checked=""checked"" ",1:"")
 ..  W " onClick=""Change('"_N_"','"_MRK_"')"" "
 .. W "/>"
 ..W "</td>",!
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
CHANGE(PRM) ;
 N GLP,CD,MRK,VL D GLP
 S CD=$P(PRM,";") I CD="" Q 0
 S MRK=$P(PRM,";",2) I MRK="" Q 0
 S VL=$P(PRM,";",3)
 S @GLP@(CD,MRK)=VL
 Q 1
 ;
SAVEND ;
 N GLP D GLP
 N N,N1
 ;;K @$$^W4GL("W4PRTSND")
 ;;K @$$^W4GL("W4PRTSNI")
 ;
 S N="" F  S N=$O(@GLP@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GLP@(N,N1)) Q:N1=""  D
 ..N VL S VL=$G(@GLP@(N,N1)) Q:VL=""
 ..S @$$^W4GL("W4PRTSND")@(N,N1)=VL
 ..S @$$^W4GL("W4PRTSNI")@(N1,N)=VL
 ;
 K @GLP
 Q
 ;
 ;
GLP S GLP=$$^W4MAIN("TMPPAR")
 Q
 ;
SRCSID(CD) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@$$^W4GL("P1PARSID")@(%ARG("CDKV"),N)) Q:N=""  I $G(^(N))=CD S OK=N Q
 Q OK
 ;
SEL(PAR,VL) ;
 I $G(@GLP@(PAR))=VL Q " selected=""selected"" "
 Q ""
 ;
GLMRK(STAM) ;
 Q $$^W4GL("W4MRK")
 ;
NOSHOW(PAR) ;
 Q $$NOSHOW1(PAR)
 ;
NOSHOW1(PAR) ;
 I $$NL^W4PRTVW(PAR) Q 1
 I $$NOPAR^W4PRTVW(PAR) Q 1
 Q 0
 ;
NOSHOWGR(GR) ;
 I $G(@$$^W4GL("W3SUG")@(GR))=0 Q 1
 I $G(@$$^W4GL("W3SUG")@(GR))=2 Q 1
 I $$^W6,$G(@$$^W4GL("W6SUG")@(GR))=0 Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
