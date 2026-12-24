W4MNLNET ; [ 05.07.23 15:39 ] [ 04.07.23 10:35 ] [ 30.05.23 04:53 ] 
 N (JB,%ARG,%REM)
 S JB=+$G(JB)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(JB)="" W " JB number is not defined ! " Q
 S MSDR=$G(%ARG("MSDR"))
 ;
 W "<div id=""maindiv"" align=""center"" >",!
 ;
 W "<table id=""Tbl"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" "
 W " style=""background-color:white;color:black"" width=""80%"" "
 W ">",!
 W " <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W " ;color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "  <th width=""20%"">"_$$^%W1DICT("MANAGERCODE")_"</th>"
 W "  <th width=""20%"">"_$$^%W1DICT("MANAGERNAME")_"</th>"
 ;
 W "  <th width=""10%"">"_$$^%W1DICT("TEL")_"</th>"
 W "  <th width=""50%"">"_$$^%W1DICT("EMAIL")_"</th>"
 W "  <th width=""10%"">"_$$^%W1DICT("PASSWORD")_"</th>"
 W "  <th width=""10%"">"_$$^%W1DICT("BRANCH")_"</th>"
 ;
 W " </tr>",!
 N N,NN,I
 D GLTMP
 K @GLTMP
 ;
 S GLTB=$$GL
 ;
 M @GLTMP=@GLTB
 ;
 S I=0
 I $D(@GLTMP)<10 D
 .N PRM S PRM=1_";"_$G(%ARG("MSDR"))_";"
 .W "<tr >" W $$LINE(PRM) W "</tr>",!
 .
 S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .S I=I+1
 .N PRM S PRM=I_";"_$G(%ARG("MSDR"))_";"_N_";"_$P(A,"\")_";"_$P(A,"\",2)_";"_$P(A,"\",3)_";"_$P(A,"\",4)
 .W "<tr >" W $$LINE(PRM) W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVEND(PRM) ;
 N I,GLTMP,CD,TEL,MAIL,PSW,SNIF,MSDR
 D GLTMP
 ;
 S MSDR=$P(PRM,";")
 M @$$GLGIB=@$$GL
 K @$$GL
 ;
 F I=2:1:$L(PRM,";") D
 .N VL S VL=$P(PRM,";",I) 
 .S CD=$P(VL,"~") Q:'CD
 .I CD'?5N S CD=$$DOP^%L1FRM(CD,5)
 .S TEL=$P(VL,"~",2)
 .S MAIL=$P(VL,"~",3)
 .S PSW=$P(VL,"~",4)
 .S SNIF=$P(VL,"~",5)
 .S @$$GL@(CD)=TEL_"\"_MAIL_"\"_PSW_"\"_SNIF
 ;
 K @GLTMP
 Q 0
 ;
 ;
GLTMP S GLTMP=$$^W4MAIN("TMP")
 Q
 ;
 ;
LINE(PRM) ;
 N MGCD,TEL,MAIL,SH,PSW,SNIF,MSDR
 S SH=$P(PRM,";",1)
 S MSDR=$P(PRM,";",2)
 S MGCD=$P(PRM,";",3)
 S TEL=$P(PRM,";",4)
 S MAIL=$P(PRM,";",5)
 S PSW=$P(PRM,";",6)
 S SNIF=$P(PRM,";",7)
 ;
 N ST
 S ST=""
  ;
  S ST=ST_" <td style=""text-align:center"" >"
   S ST=ST_$$VVCD(MGCD)
  S ST=ST_"  </td>"
  ;
  N MGNM S MGNM=$$^W4NAME(MGCD)
  S ST=ST_"  <td "_$$^%W1ALIGN_" >"
   S ST=ST_"&nbsp;&nbsp;"_$$H2U^%L1FRM(MGNM)
  S ST=ST_"  </td>"
  ;
  D
  .S ST=ST_"<td align=""center"" >"
  .S ST=ST_" <input type=""text"" "_$$CHN_" value="""_TEL_""" size=""11"" />"
  .S ST=ST_"</td>"
  .
  .S ST=ST_"<td align=""center"" >"
  .S ST=ST_" <input type=""text"" "_$$CHN_" value="""_MAIL_""" onChange=""VldMail(this)"" size=""40""/>"
  .S ST=ST_"</td>"
  .
  .S ST=ST_"<td align=""center"" >"
  .S ST=ST_" <input type=""text"" "_$$CHN_" value="""_PSW_"""  size=""8""/>"
  .S ST=ST_"</td>"
  .
  .S ST=ST_"<td align=""center"" >"
  .S ST=ST_" <select "_$$CHN_">"_$$OPTIONS(SNIF,MSDR)_"</select>"
  .S ST=ST_"</td>"
  ;
 Q ST
 ;
 ;
GETVL(PRM)
 N MGCD,MSDR,I,VL,BC
 S MGCD=$P(PRM,";")
 S MSDR=$P(PRM,";",2)
 I MGCD="" Q "CODENOTEXIST"
 N GL S GL=$$GL
 N A S A=$G(@GL@(MGCD))
 S TEL=$P(A,"\",1)
 S EMAIL=$P(A,"\",2)
 S PSW=$P(A,"\",3)
 S SNIF=$P(A,"\",4)
 ;
 N NAME1 S NAME1=$$^W4NAME(MGCD)
 Q $$DOP^%L1FRM(MGCD,5)_"~"_$$CLWEB^%L1FRM($$H2U^%L1FRM(NAME1))_"~"_TEL_"~"_EMAIL_"~"_PSW_"~"_SNIF
 ;
 ;
GL()
 Q "^|$$^W3MAIN|W4MNLNET(MSDR)"
 ;
GLGIB()
 Q "^|$$^W3MAIN|W4MNLNET0(MSDR)"
 ;
VVCD(VL) ;
 N I,IDCD,IDNM
 N FIND S FIND="Find(this)"
 N A
 S A="<div style=""display:flex"">"
 S A=A_"<button onClick=""DelRow(this)"">X</button>&nbsp;"
 S A=A_"<input type=""text"" size=""12"" maxlength=""12"" "
 S A=A_"onChange=""Chn();"_FIND_""" "
 S A=A_"onFocus='this.select()' "
 S A=A_"value="""_$G(VL)_""">&nbsp;"
 S A=A_"<img src=""w3filter.jpg"" style=""width:22px;height:22px"" onClick=""Find(this)"" />&nbsp;"
 S A=A_"<button onClick=""NewLine(this)"">+</button></div>"
 Q A
 ;
 ;
HD() ; 
 Q "MNLNETTABLE" 
 ;
OPTIONS(SNIF,MSDR) ; 
 I $G(MSDR)="" W ""
 N ST1 S ST1=""
 N GLMSDR S GLMSDR="^|$$^W3MAIN|W3MSDR"
 S ST1="<option value=""0"">-- "_$$^%W1DICT("CHOICEBRANCH")_" --</option>"
 N N S N="" F  S N=$O(@GLMSDR@(N)) Q:N=""  D 
 .S ST1=ST1_"<option value="""_N_""" "
 .I $G(SNIF),N=SNIF S ST1=ST1_" selected=""selected"" "
 .S ST1=ST1_">"_N_" "_$$H2U^%L1FRM($$MSD^W3R(N))_"</option>"
 Q ST1
 ;
CHN() ; 
 Q "onChange=""Chn()"" "
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
