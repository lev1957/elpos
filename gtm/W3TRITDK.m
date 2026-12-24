W3TRITDK ; [ 30.10.10 08:11 ] [ 20.10.10 13:13 ] [ 27.09.10 10:48 ]
 N (JB,%ARG)
 D KILL^%W3DEB("W3TRITDK")
 D PUT^%W3DEB("W3TRITDK","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 I '$D(%ARG("CDKV")) W " Group number is not defined ! " Q
 I '$G(%ARG("CDKV")) Q
 ;
 D PUT^%W1PRM("CDKV",%ARG("CDKV"))
 ;
 W "<div align=""center"" >",!
  W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black"" width=""70%"">",!
   W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
    W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
   W " >"
    W "<th width=""10%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
    W "<th width=""50%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
    W "<th width=""15%"">"_$$^%W1DICT("CUSTOMITEMCODE")_"</th>"
   W "</tr>",!
   ;
   N N,NN,I
   D GL
   ;
   N I S I=0
   K @GL
   S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
   .I $$SUG^W3P(N)=%ARG("CDKV") D
   ..S @GL@(N)=N
   ;
   S NN="",I=0 F  S NN=$O(@GL@(NN)) Q:NN=""  D
   .S N=$G(^(NN)) Q:N=""
   .W "<tr id=""tr"_N_""""
   .W " >" S I=I+1
   .
   . W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
   .
   . W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W3P(N))_"&nbsp;</td>"
   .
   . W "<td>",!
   . W "<input type=""text"" id=""custit"_N_""" value="""_$$VL(N)_""" maxlength=""8"" size=""8"" />",!
   .W "</td>",!
   .
   .W "</tr>",!
  ;
  W "</table>",!
 W "</div>",!
 Q
 ;
SAVE(PRM)
 N CD
 D PUT^%W3DEB("W3TRIDK-SAVE","PRM=PRM")
 S CD=$P(PRM,";")
 S CDC=$P(PRM,";",2)
 I CDC="" K @$$^W4GL("W3TRIT")@(CD) Q
 S @$$^W4GL("W3TRIT")@(CD)=CDC
 Q
 ;
SAVEND(PRM) ;
 N CD D GL
 K @GL
 Q
 ;
GL S GL=$$^W4MAIN("TMP")
 Q
 ;
VL(PAR) ;
 Q $G(@$$^W4GL("W3TRIT")@(PAR))
