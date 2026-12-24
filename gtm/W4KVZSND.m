W4KVZSND ; [ 05.06.19 09:59 ] [ 01.05.18 18:11 ] [ 30.03.18 16:55 ] 
 N (JB,%ARG,%REM)
 D KILL^%W3DEB("W4KVZSND")
 D PUT^%W3DEB("W4KVZSND","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 S SRCH=$G(%ARG("SRCH"))
 ;
 I $G(%ARG("CDKV"))="" S %ARG("CDKV")="ALL"
 I SRCH="" D PUT^%W1PRM("CDKV",%ARG("CDKV"))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 D SORTSUG^W4SPIDK
 W "<br><br>",!
 ;
 W " <table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""70%"">",!
 W "  <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
      W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
  W " >"
 W "   <th width=""10%"">"_$$^%W1DICT("GROUPCODE")_"</th>"
 W "   <th width=""25%"">"_$$^%W1DICT("GROUPNAME")_"</th>"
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
 S N="" F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
 .I $$NOSHOWGR(N) Q
 .;
 .S MRK="" F  S MRK=$O(@$$GLMRK@(MRK)) Q:MRK=""  D
 ..I $G(@$$^W4GL("W4KVZSND")@(N,MRK))=0 S @GLP@(N,MRK)=0 Q
 ..S @GLP@(N,MRK)=1
 ;
 ;
 S GLOBT=$$CRGLOBT^W4SPIDK($$^W4GL("PARSUG"))
 ;
 S N0="",I=0 F  S N0=$O(@GLOBT@(N0)) Q:N0=""  D
 .S N=N0
 .I $G(%ARG("SORT"))>1 S N=$G(@GLOBT@(N0)) Q:N=""
 .I $$NOSHOWGR(N) Q
 .W "<tr id=""tr"_N_""""
 .W " >" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))_"&nbsp;</td>"
 .
 .S MRK="" F  S MRK=$O(@$$GLMRK@(MRK)) Q:MRK=""  D
 ..W "<td align=""center"" >"
 .. W "<input type=""checkbox"" id=""g"_N_"m"_MRK_""" "
 ..  W $S($G(@GLP@(N,MRK))'=0:"checked=""checked"" ",1:"")
 ..  W " onClick=""Change('"_N_"','"_MRK_"')"" "
 .. W "/>"
 ..W "</td>",!
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 ;
 ;;K @$$^W4MAIN("VRMT")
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
 K @$$^W4GL("W4KVZSND")
 K @$$^W4GL("W4KVZSNI")
 ;
 S N="" F  S N=$O(@GLP@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GLP@(N,N1)) Q:N1=""  D
 ..I $G(@GLP@(N,N1))=0 D
 ...S @$$^W4GL("W4KVZSND")@(N,N1)=0
 ...S @$$^W4GL("W4KVZSNI")@(N1,N)=0
 ;
 K @GLP
 Q
 ;
 ;
GLP S GLP=$$^W4MAIN("TMPKVZ")
 Q
 ;
GLMRK(STAM) ;
 Q $$^W4GL("W4MRK")
 ;
NOSHOWGR(GR) ;
 I $G(@$$^W4GL("W3SUG")@(GR))=0 Q 1
 I $G(@$$^W4GL("W3SUG")@(GR))=2 Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
