W4TBMNL ; [ 04.07.23 10:35 ] [ 30.05.23 04:53 ] [ 25.05.23 09:09 ] 
 N (JB,%ARG,%REM)
 S JB=+$G(JB)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(JB)="" W " JB number is not defined ! " Q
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
 ;
 W " </tr>",!
 N N,NN,I
 D GLTMP
 K @GLTMP
 ;
 S GLTB=$$^W4GL("W4TBMNL")
 ;
 M @GLTMP=@GLTB
 ;
 S I=0
 S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .S I=I+1
 .N PRM S PRM=I_";"_N_";"_$P(A,"\")_";"_$P(A,"\",2)
 .W "<tr >" W $$LINE(PRM) W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVEND(PRM) ;
 N I,GLTMP,CD,TEL,MAIL
 D GLTMP
 ;
 S GLNM="W4TBMNL"
 K @$$^W4GL(GLNM)
 ;
 F I=1:1:$L(PRM,";") D
 .N VL S VL=$P(PRM,";",I) 
 .S CD=$P(VL,"~") Q:'CD
 .I CD'?5N S CD=$$DOP^%L1FRM(CD,5)
 .S TEL=$P(VL,"~",2)
 .S MAIL=$P(VL,"~",3)
 .S @$$^W4GL(GLNM)@(CD)=TEL_"\"_MAIL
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
 N MGCD,TEL,MAIL,SH
 S SH=$P(PRM,";",1)
 S MGCD=$P(PRM,";",2)
 S TEL=$P(PRM,";",3)
 S MAIL=$P(PRM,";",4)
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
  .S ST=ST_" <input type=""text"" value="""_TEL_""" size=""11"" />"
  .S ST=ST_"</td>"
  .
  .S ST=ST_"<td align=""center"" >"
  .S ST=ST_" <input type=""text"" value="""_MAIL_""" onChange=""VldMail(this)"" size=""40""/>"
  .S ST=ST_"</td>"
  ;
 Q ST
 ;
 ;
GETVL(PRM)
 D PUT^%W3DEB("W4TBMNL-SETNAME","PRM=PRM")
 N MGCD,I,VL,BC
 S MGCD=$P(PRM,";")
 I MGCD="" Q "CODENOTEXIST"
 S TEL=$P($G(@$$^W4GL("W4TBMNL")@(MGCD)),"\",1)
 S EMAIL=$P($G(@$$^W4GL("W4TBMNL")@(MGCD)),"\",2)
 ;
 N NAME1 S NAME1=$$^W4NAME(MGCD)
 Q $$DOP^%L1FRM(MGCD,5)_"~"_$$CLWEB^%L1FRM($$H2U^%L1FRM(NAME1))_"~"_TEL_"~"_EMAIL
 ;
 ;
VVCD(VL) ;
 N I,IDCD,IDNM
 N FIND S FIND="Find(this)"
 N A
 S A="<div style=""display:flex"">"
 S A=A_"<button onClick=""DelRow(this)"">X</button>&nbsp;"
 S A=A_"<input type=""text"" size=""12"" maxlength=""12"" "
 S A=A_"onChange="""_FIND_""" "
 S A=A_"onFocus='this.select()' "
 S A=A_"value="""_$G(VL)_""">&nbsp;"
 S A=A_"<img src=""w3filter.jpg"" style=""width:22px;height:22px"" onClick=""Find(this)"" />&nbsp;"
 S A=A_"<button onClick=""NewLine(this)"">+</button></div>"
 Q A
 ;
 ;
HD() ; 
 Q "MGRDEPTABLE" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
