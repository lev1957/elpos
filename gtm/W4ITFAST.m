W4ITFAST(GLNM) ; [ 29.05.24 17:57 ] [ 10.08.23 14:37 ] [ 05.08.23 20:54 ] 
 N (JB,%ARG,%REM,GLNM) S P1DZ=$$^W4DZ
 S JB=+$G(JB)
 D KILL^%W3DEB(GLNM)
 D PUT^%W3DEB(GLNM,"%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 ;
 W "<div id=""maindiv"" align=""center"" >",!
 ;
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" "
 W " style=""background-color:white;color:black"" width=""80%"" "
 W ">",!
 W " <tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W " ;color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "  <th width=""5%"">"_$$^%W1DICT("NPP")_"</th>"
 W "  <th width=""16%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "  <th width=""25%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 ;
 W "  <th width=""25%"">"_$$^%W1DICT("ITEMSGROUP")_"</th>"
 W "  <th width=""12%"">"_$$^%W1DICT("PRICE")_"</th>"
 ;
 I GLNM="W4SPECIT" D
 .W "  <th width=""37%"">"_$$^%W1DICT("COMMENT")_"</th>"
 ;
 I GLNM="W4BCODE" D
 .W "  <th width=""18%"">"_$$^%W1DICT("BCODE")_"</th>"
 ;
 W " </tr>",!
 N N,NN,I
 D GLTMP
 K @GLTMP
 ;
 N I,N,N1,GLTMP1
 S GLTMP1=$$^W4MAIN("TMPFAST1") K @GLTMP1
 ;
 S N="" F I=1:1 S N=$O(@$$^W4GL(GLNM)@(N)) Q:N=""  D
 .N IND S IND=$G(^(N)) I 'IND!(IND?2N1"."2N1"."2N) S IND=I
 .I $D(@GLTMP1@(IND)) S IND=9999+IND
 .S @GLTMP1@(IND)=N
 ;
 S N1="" S N1=$O(@GLTMP1@(N1)) G:N1="" END D
 .S N=$G(^(N1)) Q:'N
 .S I=1
 .S @GLTMP@(N)=N1
 .S @GLTMP@(N,"I")=I
 .W "<tr id=""trid"_1_""""
 . I '$$^W4PRTVW(N) W "style=""background-color:pink"" "
 .W ">" W $$LINE(GLNM_";1;"_N) W "</tr>",!
 ;
 F  S N1=$O(@GLTMP1@(N1)) Q:N1=""  D
 .S N=$G(^(N1)) Q:'N
 .S I=I+1
 .S @GLTMP@(N)=N1
 .S @GLTMP@(N,"I")=I
 .W "<tr id=""trid"_I_""" "
 .W ">" W $$LINE(GLNM_";"_I_";"_N) W "</tr>",!
 ;
 K @GLTMP1
END ;
 W "</table>",!
 W "</div>",!
 ;
 I $$KBVRT^W4PRM D ^W4KBABCL
 Q
 ;
 ;
SAVEND(GLNM) ;
 N N,PARHR,NOK,GLTMP
 D GLTMP
 ;
 K @$$^W4GL(GLNM)
 ;
 N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .N IND S IND=$G(^(N,"I"))
 .I $D(@GLTMP@(N,"DEL")) Q
 .
 .I GLNM="W4BCODE" D  Q
 ..N BC S BC=$G(@GLTMP@(N,"NM")) Q:BC=""
 ..S @$$^W4GL(GLNM)@(N)=BC
 ..S @$$^W4GL("W4BCODEI")@(BC)=N
 .
 .I GLNM="W4SPECIT" D  Q
 ..S @$$^W4GL(GLNM)@(N)=$G(@GLTMP@(N,"NM"))
 .
 .S @$$^W4GL(GLNM)@(N)=IND ; $ZD($H,"DD.MM.YY")
 ;
 K @GLTMP
 ;
 Q 0
 ;
 ;
GLTMP S GLTMP=$$^W4MAIN("TMPFAST")
 Q
 ;
 ;
LINE(PRM) ;
 N GLNM,I,PAR,DOP
 S GLNM=$P(PRM,";")
 S I=$P(PRM,";",2)
 S PAR=$P(PRM,";",3)
 S DOP=$P(PRM,";",4)
 N GLTMP D GLTMP
 N ST
 S ST=""
 S ST=ST_" <td align=""center"" >"
  ;
 S ST=$$ST^W4PLMIN(I,"","NewLine")
 ;;S ST=ST_"  <span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" "
 ;;S ST=ST_"   onClick=""NewLine('"_I_"')""> + "
 ;; S ST=ST_"  </span><br />"
 ;; S ST=ST_"  <span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""""
 ;; S ST=ST_"   onClick=""DeleteRow('"_I_"')"" > - </span>"
 ;; S ST=ST_" </td>"
  ;
  S ST=ST_" <td style=""text-align:center"" >"
   S ST=ST_$$VVPRT(I_";"_PAR)
  S ST=ST_"  </td>"
  ;
  N PARNAME S PARNAME=$$SHEM^W4P(PAR)
  S ST=ST_"  <td "_$$^%W1ALIGN_" id=""itemnm"_I_""" >"
   S ST=ST_"&nbsp;&nbsp;"_$$H2U^%L1FRM(PARNAME)
  S ST=ST_"  </td>"
  ;
  N GR,GRNAME S GR=$$SUG^W4P(PAR),GRNAME=""
  I GR S GRNAME=$G(@$$^W4GL("PARSUG")@(GR))
  ;
  D
  .S ST=ST_"  <td "_$$^%W1ALIGN_" id=""gr"_I_""" >"
  . S ST=ST_"&nbsp;&nbsp;"_GR_"&nbsp;&nbsp;"_$$H2U^%L1FRM(GRNAME)
  .S ST=ST_"  </td>"
  .;
  .S ST=ST_"  <td "_$$^%W1ALIGN_" id=""prc"_I_""" >"
  . S ST=ST_"&nbsp;&nbsp;"_$$MH^W4P(PAR)
  .S ST=ST_"  </td>"
  ;
  I GLNM="W4BCODE" D
  .S ST=ST_"  <td "_$$^%W1ALIGN_" >"
  . S ST=ST_"&nbsp;&nbsp;"
  . N A S A="<input type=""text"" size=""13"" maxlength=""13"" "
  . S A=A_"id=""bcode_"_I_""" "
  . S A=A_"onChange=""ChangeDop(this)"" "
  . I $G(PAR) D
  . .N NM S NM=$G(@$$^W4GL("W4BCODE")@(PAR))
  . .S @GLTMP@(PAR,"NM")=NM
  . .S A=A_"value="""_NM_""" "
  . S A=A_">"
  .S ST=ST_A_"  </td>"
  ;
  I GLNM="W4SPECIT" D
  .S ST=ST_"  <td "_$$^%W1ALIGN_" >"
  . S ST=ST_"&nbsp;&nbsp;"
  . N A S A="<input type=""text"" size=""30"" maxlength=""30"" "
  . S A=A_"id=""bcode_"_I_""" "
  . S A=A_"onChange=""ChangeDop(this)"" "
  . I $G(PAR) D 
  . .N NM S NM=$G(@$$^W4GL("W4SPECIT")@(PAR))
  . .S @GLTMP@(PAR,"NM")=NM
  . .S A=A_"value="""_$$H2U^%L1FRM(NM)_""" "
  . S A=A_">"
  .S ST=ST_A_"  </td>"
 Q ST
 ;
 ;
SETPRT(PRM)
 D PUT^%W3DEB("W4ITFAST-SETPRT","PRM=PRM")
 N PAR,I,VL,BC
 S PAR=$P(PRM,";")
 I PAR="" Q "CODENOTEXIST"
 S I=$P(PRM,";",2)
 S VL=$P(PRM,";",3)
 ;
 N GLTMP D GLTMP
 ;
 I $G(@GLTMP@(PAR,"I")),^("I")'=I Q "SAMECODE"
 I '$D(@$$^W4GL("PAR")@(PAR)) Q "CODENOTEXIST"
 ;
 N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  D
 .I $G(^(N,"I"))=I,N'=PAR K @GLTMP@(N)
 ;
 S @GLTMP@(PAR)=VL
 S @GLTMP@(PAR,"I")=I
 ;
 N PAR1 S PAR1=$$SHEM^W4P(PAR)
 N GR,GR1 S GR1="",GR=$$SUG^W4P(PAR)
 I GR S GR1=$G(@$$^W4GL("PARSUG")@(GR))
 Q "OK~"_$$CLWEB^%L1FRM($$H2U^%L1FRM(PAR1))_"~"_$$CLWEB^%L1FRM($$H2U^%L1FRM(GR1))_"~"_$$MH^W4P(PAR)
 ;
 ;
SETDOP(PRM)
 D PUT^%W3DEB("W4ITFAST-SETDOP","PRM=PRM")
 N PAR,I,VL,BC
 S PAR=$P(PRM,"~")
 I PAR="" Q "CODENOTEXIST"
 S VL=$P(PRM,"~",2)
 N GLTMP D GLTMP
 S @GLTMP@(PAR,"NM")=$$INVH^%L1FRM(VL)
 Q 1
 ;
 ;
DELROW(PAR) ;
 Q:$G(PAR)=""
 N GLTMP D GLTMP
 I '$D(@GLTMP@(PAR,"DEL")) S @GLTMP@(PAR,"DEL")=1 Q
 K @GLTMP@(PAR,"DEL")
 Q
 ;
VVPRT(PRM) ;
 N I,VL,IDCD,IDNM
 S I=$P(PRM,";")
 S VL=$P(PRM,";",2)
 S IDCD="itemcd"_I
 S IDNM="itemnm"_I
 S PROC="SetPar(\'"_I_"\',\'"_IDCD_"\',\'"_IDNM_"\')"
 N FIND S FIND="Find('"_I_"','"_IDCD_"','"_IDNM_"','"_PROC_"')"
 N A
 S A="<div style='display:inline-flex'><input type=""text"" size=""14"" maxlength=""14"" "
 S A=A_"id=""itemcd"_I_""" "
 S A=A_"onChange="""_FIND_""" "
 S A=A_"onFocus='this.select()' "
 S A=A_"value="""_$G(VL)_""">&nbsp;"
 S A=A_"<img id=""filter"" src=""w3filter.jpg"" width="""_$$^W4KF(24)_"px"" "
 S A=A_" onClick="""_FIND_"""></div>"
 Q A
 ;
HD(GLNM) ; 
 I GLNM="W4ITFAST" Q "ITFASTTABLE"
 I GLNM="W4ITDGSH" Q "ITDGSHTABLE"
 I GLNM="W4BCODE" Q "BCODETABLE"
 I GLNM="W4SPECIT" Q "SPECDLVITEMSTABLE"
 Q "" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
